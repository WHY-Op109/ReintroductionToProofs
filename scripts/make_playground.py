#!/usr/bin/env python3
"""Generate `Playground/`: the levels of the game as plain Lean files to solve in VS Code.

Each level `Game/Levels/<World>/<Level>.lean` becomes `Playground/<World>/<Level>.lean`:

* the game texts (title, introduction, conclusion) become comments,
* the `Statement` becomes a `theorem` (if it has a name) or an `example`, whose proof is `sorry`,
* the hints of the level's sample proof are listed in a comment below the exercise,
* the inventory commands (`NewTactic`, `TheoremDoc`, ...) are left out,
* everything else (imports, `open`, `namespace`, `def`, ...) is kept.

The imports are kept, so a level sees the earlier levels (with their sample proofs) exactly as in
the game. Run from the root of the project:

    python3 scripts/make_playground.py

Existing files in `Playground/` are only overwritten with `--force`, so that solved levels are
not lost by accident.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEVELS = ROOT / "Game" / "Levels"
OUT = ROOT / "Playground"

# Commands of the game which have no meaning in a plain Lean file.
DROPPED = {"World", "Level", "NewTactic", "NewTheorem", "NewDefinition", "DisabledTheorem",
           "DisabledTactic", "OnlyTactic", "OnlyTheorem", "TheoremTab", "TacticDoc",
           "TheoremDoc", "DefinitionDoc", "Dependency", "CaptionShort", "CaptionLong",
           "CoverImage", "Languages", "Prerequisites", "Info", "MakeGame"}
TEXTS = {"Title", "Introduction", "Conclusion"}


def split_commands(src: str) -> list[str]:
    """Split a Lean file into top-level chunks.

    A chunk ends at a line break that is outside of strings and comments and is followed by a
    character at column 0 which is not whitespace.
    """
    chunks, start, i, n = [], 0, 0, len(src)
    in_str, depth = False, 0
    while i < n:
        c = src[i]
        if in_str:
            if c == "\\":
                i += 2
                continue
            if c == '"':
                in_str = False
        elif depth > 0:
            if src.startswith("/-", i):
                depth += 1
                i += 2
                continue
            if src.startswith("-/", i):
                depth -= 1
                i += 2
                continue
        elif src.startswith("/-", i):
            depth += 1
            i += 2
            continue
        elif src.startswith("--", i):
            j = src.find("\n", i)
            i = n if j < 0 else j
            continue
        elif c == '"':
            in_str = True
        elif c == "\n" and i + 1 < n and not src[i + 1].isspace() and src[i + 1] != '"':
            # A comment line at column 0 inside an indented proof does not end the chunk.
            j = i + 1
            while src.startswith("--", j):
                k = src.find("\n", j)
                j = n if k < 0 else k + 1
            if j >= n or not src[j].isspace() or src[j] == "\n":
                chunks.append(src[start:i + 1])
                start = i + 1
        i += 1
    chunks.append(src[start:])
    # A statement may continue on lines at column 0: merge them until `:= by`.
    merged = []
    for c in chunks:
        if (merged and merged[-1].startswith("Statement")
                and not re.search(r":=\s*by[ \t]*\n", merged[-1])):
            merged[-1] += c
        else:
            merged.append(c)
    return [c for c in merged if c.strip()]


STRING = r'"((?:[^"\\]|\\.)*)"'


def unescape(s: str) -> str:
    return s.replace('\\"', '"').replace("\\n", "\n").replace("\\\\", "\\")


def first_word(chunk: str) -> str:
    m = re.match(r"[A-Za-z_@\[][\w.]*", chunk)
    return m.group(0) if m else ""


def text_of(chunk: str) -> str:
    m = re.search(STRING, chunk, re.S)
    return unescape(m.group(1)).strip() if m else ""


def comment(text: str) -> str:
    # `-/` inside the text would end the comment early.
    return text.replace("-/", "- /")


def skip_parens(s: str, i: int) -> int:
    """`s[i]` is an opening bracket; return the index after the matching closing one."""
    pairs = {"(": ")", "{": "}", "[": "]", "⦃": "⦄"}
    stack = []
    while i < len(s):
        c = s[i]
        if c in pairs:
            stack.append(pairs[c])
        elif stack and c == stack[-1]:
            stack.pop()
            if not stack:
                return i + 1
        i += 1
    raise ValueError("unbalanced brackets")


def convert_statement(chunk: str, ctx: str) -> str:
    """Turn `Statement name? (preamble := tac)? signature := by proof` into a plain Lean exercise."""
    m = re.search(r":=\s*by[ \t]*\n", chunk)
    if not m:
        raise ValueError(f"{ctx}: no `:= by` in the statement")
    header, proof = chunk[:m.start()], chunk[m.end():]
    rest = header[len("Statement"):].lstrip()

    name = None
    nm = re.match(r"[^\s(\[{⦃:]+", rest)
    if nm:
        name = nm.group(0)
        rest = rest[nm.end():].lstrip()

    preamble = None
    pm = re.match(r"\(\s*preamble\s*:=", rest)
    if pm:
        end = skip_parens(rest, 0)
        preamble = rest[pm.end():end - 1].strip()
        rest = rest[end:].lstrip()

    keyword = f"theorem {name}" if name else "example"
    body = "  sorry\n"
    if preamble:
        body = (f"  -- This first step sets up the goals, as in the game.\n"
                f"  {preamble}\n"
                f"  all_goals sorry\n")
    out = f"{keyword} {rest.rstrip()} := by\n{body}"

    hints = []
    for hm in re.finditer(r"\bHint\s*(\(\s*hidden\s*:=\s*true\s*\))?\s*" + STRING, proof, re.S):
        label = "Hint (hidden in the game)" if hm.group(1) else "Hint"
        hints.append(f"* {label}: {unescape(hm.group(2)).strip()}")
    if hints:
        out += ("\n/-\nThe hints that the game shows along its sample proof. "
                "`{x}` stands for the name of a hypothesis or variable in your proof.\n\n"
                + comment("\n\n".join(hints)) + "\n-/\n")
    return out


def convert_level(src: str, world: str, ctx: str) -> str:
    chunks = split_commands(src)
    level = title = ""
    for c in chunks:
        w = first_word(c)
        if w == "Level":
            level = c.split()[1]
        elif w == "Title":
            title = text_of(c)

    out, pending_doc, intro_done = [], None, False
    for c in chunks:
        if c.startswith("/--"):
            pending_doc = c
            continue
        w = first_word(c)
        doc, pending_doc = pending_doc, None
        if w == "import":
            out.append(c)
        elif w == "Introduction":
            out.append(f"/-!\n# {world}, level {level}: {title}\n\n{comment(text_of(c))}\n-/\n")
            intro_done = True
        elif w == "Conclusion":
            out.append(f"/-!\n## After the level\n\n{comment(text_of(c))}\n-/\n")
        elif w == "Statement":
            out.append((doc or "") + convert_statement(c, ctx))
        elif w in DROPPED or w in TEXTS:
            pass
        elif w and w[0].isupper() and w not in {"Nat", "Bool"}:
            print(f"warning: {ctx}: unknown command `{w}` left out", file=sys.stderr)
        else:
            out.append((doc or "") + c)
    if not intro_done:
        out.insert(1, f"/-!\n# {world}, level {level}: {title}\n-/\n")
    text = "\n".join(s.rstrip("\n") + "\n" for s in out)
    return re.sub(r"\n{3,}", "\n\n", text)


def world_readme(src: str, world: str, levels: list[tuple[str, str]]) -> str:
    chunks = split_commands(src)
    title = next((text_of(c) for c in chunks if first_word(c) == "Title"), world)
    intro = next((text_of(c) for c in chunks if first_word(c) == "Introduction"), "")
    lines = [f"# {title}", "", intro, "", "## Levels", ""]
    lines += [f"{i}. [{t}]({f})" for i, (f, t) in enumerate(levels, 1)]
    return "\n".join(lines) + "\n"


def main() -> None:
    force = "--force" in sys.argv
    game = (ROOT / "Game.lean").read_text()
    worlds = re.findall(r"^import Game\.Levels\.(\w+)\s*$", game, re.M)
    index = ["# Playground", "",
             "The levels of the game as plain Lean files. Open a level, put the cursor in the "
             "proof, and replace `sorry` with your proof. The Lean infoview "
             "(`Lean 4: Infoview: Toggle Infoview`) shows the goal. A level is solved when the "
             "file has no errors and no `declaration uses 'sorry'` warning.", "",
             "Unlike in the game, all tactics and theorems are allowed. The files were generated "
             "with `python3 scripts/make_playground.py`.", "",
             "## Worlds (in the order of `Game.lean`)", ""]
    written = skipped = 0
    for world in worlds:
        world_src = (LEVELS / f"{world}.lean").read_text()
        level_mods = re.findall(rf"^import Game\.Levels\.{world}\.(\w+)\s*$", world_src, re.M)
        listed = []
        for mod in level_mods:
            src = (LEVELS / world / f"{mod}.lean").read_text()
            target = OUT / world / f"{mod}.lean"
            target.parent.mkdir(parents=True, exist_ok=True)
            text = convert_level(src, world, f"{world}/{mod}")
            title = next((text_of(c) for c in split_commands(src) if first_word(c) == "Title"), mod)
            listed.append((f"{mod}.lean", title))
            if target.exists() and not force:
                skipped += 1
                continue
            target.write_text(text)
            written += 1
        (OUT / world / "README.md").write_text(world_readme(world_src, world, listed))
        index.append(f"1. [{world}]({world}/README.md)")
    (OUT / "README.md").write_text("\n".join(index) + "\n")
    print(f"wrote {written} level files, kept {skipped} existing ones (use --force to overwrite)")


if __name__ == "__main__":
    main()

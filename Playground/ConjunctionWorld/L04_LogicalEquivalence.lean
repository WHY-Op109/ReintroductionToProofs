import Game.Levels.ConjunctionWorld.L03_Symmetry

/-!
# ConjunctionWorld, level 4: Logical Equivalence

Two propositions `P` and `Q` are *logically equivalent* if `P` implies `Q` and `Q` also implies `P`.

The assertion that `P` and `Q` are logically equivalent can be expressed by the compound proposition `(P → Q) ∧ (Q → P)`.

Because this notion will appear frequently in what follows, we introduce `P ↔ Q` as a useful shorthand for `(P → Q) ∧ (Q → P)`.

The proposition `P ↔ Q` asserts that `P` is true *if and only if* `Q` is true. In fact, the symbol `↔` is typed using `\iff`.

See the library of definitions to the right for a reminder about what the symbol `↔` means.

The notion of logical equivalence enables us to upgrade our understanding of associativity of symmetry as follows.
-/

/-- `P ∧ Q` is true if and only if `Q ∧ P` is true. -/
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  ⟨fun ⟨hp, hq⟩ ↦ ⟨hq, hp⟩, fun ⟨hq, hp⟩ ↦ ⟨hp, hq⟩⟩

-- Original attempt used `| mp: ...`, which is not term syntax. `Iff.intro` takes two function arguments.
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  Iff.intro
    (fun h => And.intro h.right h.left)
    (fun h => And.intro h.right h.left)

example {P Q : Prop} : P ∧ Q ↔ Q ∧ P := ⟨And.symm, And.symm⟩

example {P Q : Prop} : P ∧ Q ↔ Q ∧ P := And.comm

example {P Q : Prop} : P ∧ Q ↔ Q ∧ P := Iff.intro And.symm And.symm

example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  Iff.intro
    (fun | ⟨hp, hq⟩ => ⟨hq, hp⟩)
    (fun | ⟨hq, hp⟩ => ⟨hp, hq⟩)

example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  Iff.intro
    (fun h => match h with | ⟨hp, hq⟩ => ⟨hq, hp⟩)
    (fun h => match h with | ⟨hq, hp⟩ => ⟨hp, hq⟩)

example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  { mp := fun h => And.intro h.right h.left
    mpr := fun h => And.intro h.right h.left }

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Recall that `S ↔ T` is an abbreviation for `(S → T) ∧ (T → S)`. What is the outermost connective here? Which tactic can be used to break this into subgoals?
-/

/-!
## After the level

Did you give the same proof twice? If so, why does this make sense? If not, could you have done this? In fact, we gave a name `And.symm` to the proof given in the previous level, as you can see in the list of theorems to the right. Try typing `exact And.symm` at an appropriate place in your proof.
-/

/-!
## Ways to write term-mode proofs of `↔`

Each problem below is proved several ways. All of them compile.

Legend for the comments:
* `PREFERRED` means this style is the usual one in Lean core and Mathlib.
* `COMMON` means you will see it often, but it suits fewer situations.
* `RARE` means it is valid but seldom used in real code.
* `LEMMA` means the library already has the whole statement, so no proof is needed.

Rules of thumb:
* `⟨a, b⟩` builds any structure or one-constructor inductive when the expected type is known. `Iff`, `And` and `Exists` are such types.
* `fun ⟨a, b⟩ => ...` takes a pair apart in the argument position. This is the usual style for one-constructor types.
* `fun | pat₁ => ... | pat₂ => ...` and `match` are for several constructors, such as `Or`.
* Tactic blocks (`by constructor`, `by rintro ...`) are more common in Mathlib than long term proofs. Term mode is preferred for short proofs.
-/

namespace IffStyles

/-! ### Problem A: `P ∧ Q ↔ Q ∧ P` -/

-- COMMON: `Iff.intro` with two named, parenthesised functions. Good for learning.
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  Iff.intro
    (fun h => And.intro h.right h.left)
    (fun h => And.intro h.right h.left)

-- PREFERRED: anonymous constructor for `Iff`, plus patterns in `fun`.
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  ⟨fun ⟨hp, hq⟩ => ⟨hq, hp⟩, fun ⟨hq, hp⟩ => ⟨hp, hq⟩⟩

-- COMMON: anonymous constructor with projections `.1` and `.2`.
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  ⟨fun h => ⟨h.2, h.1⟩, fun h => ⟨h.2, h.1⟩⟩

-- RARE: structure instance with field names. Useful for structures with many fields.
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  { mp := fun h => And.intro h.right h.left
    mpr := fun h => And.intro h.right h.left }

-- RARE for `And`: `fun |` has only one alternative, so plain `fun ⟨..⟩` is shorter.
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  Iff.intro
    (fun | ⟨hp, hq⟩ => ⟨hq, hp⟩)
    (fun | ⟨hq, hp⟩ => ⟨hp, hq⟩)

-- RARE for `And`: explicit `match`. It is the same idea with a visible name `h`.
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P :=
  Iff.intro
    (fun h => match h with | ⟨hp, hq⟩ => ⟨hq, hp⟩)
    (fun h => match h with | ⟨hq, hp⟩ => ⟨hp, hq⟩)

-- PREFERRED when `And.symm` exists: reuse the one-way lemma in both directions.
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P := ⟨And.symm, And.symm⟩

-- LEMMA: the whole statement is in the library.
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P := and_comm

-- PREFERRED in Mathlib for longer proofs: tactics.
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P := by
  constructor
  · rintro ⟨hp, hq⟩
    exact ⟨hq, hp⟩
  · rintro ⟨hq, hp⟩
    exact ⟨hp, hq⟩

/-! ### Problem B: `P ∨ Q ↔ Q ∨ P`

`Or` has two constructors, `Or.inl` and `Or.inr`, so here `|` is really needed. -/

-- COMMON: `Or.elim` takes the two case functions as arguments.
example {P Q : Prop} : P ∨ Q ↔ Q ∨ P :=
  Iff.intro
    (fun h => Or.elim h Or.inr Or.inl)
    (fun h => Or.elim h Or.inr Or.inl)

-- PREFERRED: `fun |` with dot-constructors `.inl` and `.inr`. One line per case.
example {P Q : Prop} : P ∨ Q ↔ Q ∨ P :=
  ⟨fun | .inl hp => .inr hp
       | .inr hq => .inl hq,
   fun | .inl hq => .inr hq
       | .inr hp => .inl hp⟩

-- COMMON: `match`. Better when the case split is inside a longer term.
example {P Q : Prop} : P ∨ Q ↔ Q ∨ P :=
  Iff.intro
    (fun h => match h with
      | Or.inl hp => Or.inr hp
      | Or.inr hq => Or.inl hq)
    (fun h => match h with
      | Or.inl hq => Or.inr hq
      | Or.inr hp => Or.inl hp)

-- PREFERRED when `Or.symm` exists: reuse the one-way lemma.
example {P Q : Prop} : P ∨ Q ↔ Q ∨ P := ⟨Or.symm, Or.symm⟩

-- LEMMA:
example {P Q : Prop} : P ∨ Q ↔ Q ∨ P := or_comm

-- PREFERRED in Mathlib for longer proofs: `rintro` with `rfl`-style patterns.
example {P Q : Prop} : P ∨ Q ↔ Q ∨ P := by
  constructor
  · rintro (hp | hq)
    · exact Or.inr hp
    · exact Or.inl hq
  · rintro (hq | hp)
    · exact Or.inr hq
    · exact Or.inl hp

/-! ### Problem C: `(P ∧ Q) ∧ R ↔ P ∧ (Q ∧ R)`

Nested patterns show why `fun ⟨⟨a, b⟩, c⟩` is preferred over projections. -/

-- RARE: projections get long and hard to read.
example {P Q R : Prop} : (P ∧ Q) ∧ R ↔ P ∧ (Q ∧ R) :=
  ⟨fun h => ⟨h.1.1, h.1.2, h.2⟩, fun h => ⟨⟨h.1, h.2.1⟩, h.2.2⟩⟩

-- PREFERRED: nested patterns name every part.
example {P Q R : Prop} : (P ∧ Q) ∧ R ↔ P ∧ (Q ∧ R) :=
  ⟨fun ⟨⟨hp, hq⟩, hr⟩ => ⟨hp, hq, hr⟩,
   fun ⟨hp, hq, hr⟩ => ⟨⟨hp, hq⟩, hr⟩⟩

-- LEMMA:
example {P Q R : Prop} : (P ∧ Q) ∧ R ↔ P ∧ (Q ∧ R) := and_assoc

/-! ### Problem D: `(P ∧ Q → R) ↔ (P → Q → R)`

Here the functions take extra arguments, so the proofs show `fun` with several variables. -/

-- COMMON: explicit constructors, written with named arguments.
example {P Q R : Prop} : (P ∧ Q → R) ↔ (P → Q → R) :=
  Iff.intro
    (fun f hp hq => f (And.intro hp hq))
    (fun g h => g h.left h.right)

-- PREFERRED: a pattern in the argument position, `⟨hp, hq⟩`.
example {P Q R : Prop} : (P ∧ Q → R) ↔ (P → Q → R) :=
  ⟨fun f hp hq => f ⟨hp, hq⟩, fun g ⟨hp, hq⟩ => g hp hq⟩

-- LEMMA:
example {P Q R : Prop} : (P ∧ Q → R) ↔ (P → Q → R) := and_imp

end IffStyles

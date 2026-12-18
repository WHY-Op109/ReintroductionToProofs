import Game.Levels.ConjunctionWorld.L08_CurryingImplication

/-!
# ConjunctionWorld, level 9: Universal Property

The task in this level is to show another logical equivalence,
this time between the conjoined implications `(P → Q) ∧ (P → R)` and the implication `P → Q ∧ R`, which is implicitly parenthesized as `P → (Q ∧ R)`.

The proof will require an idea that we have not used for a while. We've seen that for propositions `S` and `T`,
`S → (S → T) → T` can be proven by introducing hypotheses `s : S` and `h : S → T`, at which point the goal is to prove `T`.
Then applying the hypothesis `h` reduces the goal to proving `S` which we know is true by `s`.

Recall there is special notation `h s : T` for the proof constructed by applying the hypothesis `h` to the hypothesis `s`.

This notation is justified by the analogy between proofs of implications like `h : S → T` and functions. The proof `h` can be thought of as a function that takes a proof `s : S` and returns a proof `h s : T`.
-/

/-- `(P → Q) ∧ (P → R)` is true if and only if `P → (Q ∧ R)` is true. -/
example {P Q R : Prop} : (P → Q) ∧ (P → R) ↔ P → Q ∧ R :=
  ⟨fun ⟨hf, hg⟩ => (fun p => ⟨hf p, hg p⟩), fun f => ⟨fun hp => (f hp).1, fun hp => (f hp).2⟩⟩

example {P Q R : Prop} : (P → Q) ∧ (P → R) ↔ P → Q ∧ R :=
  { mp := fun ⟨hf, hg⟩ => (fun p => ⟨hf p, hg p⟩)
    mpr := fun f => ⟨fun hp => (f hp).1, fun hp => (f hp).2⟩}

example {P Q R : Prop} : (P → Q) ∧ (P → R) ↔ P → Q ∧ R :=
  { mp := fun h => match h with | ⟨hf, hg⟩ => (fun p => ⟨hf p, hg p⟩)
    mpr := fun h => match h with | f => ⟨fun hp => (f hp).1, fun hp => (f hp).2⟩}

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint: We can apply the proof `{h} : P → Q ∧ R` to the proof `{p}: P` to obtain `{h} {p} : Q ∧ R`. How can these be used to prove the goal?

* Hint: We can apply the proof `{h} : P → Q ∧ R` to the proof `{p}: P` to obtain `{h} {p} : Q ∧ R`. How can these be used to prove the goal?
-/

/-!
## After the level

Now we are ready for the Boss Level.
-/

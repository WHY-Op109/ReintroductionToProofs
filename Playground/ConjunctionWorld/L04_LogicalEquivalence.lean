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
example {P Q : Prop} : P ∧ Q ↔ Q ∧ P := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Recall that `S ↔ T` is an abbreviation for `(S → T) ∧ (T → S)`. What is the outermost connective here? Which tactic can be used to break this into subgoals?
-/

/-!
## After the level

Did you give the same proof twice? If so, why does this make sense? If not, could you have done this? In fact, we gave a name `And.symm` to the proof given in the previous level, as you can see in the list of theorems to the right. Try typing `exact And.symm` at an appropriate place in your proof.
-/

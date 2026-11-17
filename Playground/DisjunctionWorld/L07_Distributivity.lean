import Game.Levels.DisjunctionWorld.L06_Associativity

/-!
# DisjunctionWorld, level 7: Distributivity

What does it mean if `P ∧ (Q ∨ R)` holds?

Then certainly `P` is true and also `Q ∨ R` is true.

So we can conclude that `P ∧ Q` is true or `P ∧ R` is true, demonstrating one of the implications in the following logical equivalence.
-/

/-- Conjunction distributes over disjunction: `P ∧ (Q ∨ R)` and `(P ∧ Q) ∨ (P ∧ R)` are logically equivalent. -/
example {P Q R : Prop} : P ∧ (Q ∨ R) ↔ (P ∧ Q) ∨ (P ∧ R) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): Recall that `{h}.1 : {P}` and `{h}.2 : {Q} ∨ {R}`. We can introduce these as named variables in the context by typing `have p := {h}.1` and `have qr := {h}.2` where `p` and `qr` are variable names you get to pick. This allows you to case split on an explicitly named variable. Alternatively, type `cases {h}.2`, or use `rcases` to name your own variables.
-/

/-!
## After the level

This proves that conjunction distributes over disjunction. A more involved form of distributivity appears in the next level.
-/

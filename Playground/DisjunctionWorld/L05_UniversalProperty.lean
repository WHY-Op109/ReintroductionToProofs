import Game.Levels.DisjunctionWorld.L04_Symmetry

/-!
# DisjunctionWorld, level 5: Universal Property

What must be true in order to have `P ∨ Q → R`?

On the one hand, if `P ∨ Q → R` is true, then `P → R` is true, because `P` implies `P ∨ Q`, which implies `R`.

Similar reasoning shows that if `P ∨ Q → R` is true, then `Q → R` is true.

Conversely, if *either* `P → R` or `Q → R` are true, this does not necessarily imply that `P ∨ Q → R` is true. Can you see why?

However, if *both* `P → R` and `Q → R` are true, then `P ∨ Q → R` is true, as you can argue using the strategy of proof by cases.

The aim of this level is to establish a logical equivalence between `P ∨ Q → R` and `(P → R) ∧ (Q → R)`.
-/

/-- `P ∨ Q → R` is true if and only if `(P → R) ∧ (Q → R)` is true. -/
example {P Q R : Prop} : (P ∨ Q → R) ↔ (P → R) ∧ (Q → R) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): Try applying the hypothesis `{h}`.

* Hint (hidden in the game): Try applying the hypothesis `{h}`.

* Hint (hidden in the game): What implications can you extract from `{h}`?
-/

/-!
## After the level

This logical equivalence captures the *universal property* of disjunction, explaining how the mathematical or is used in a proof.
-/

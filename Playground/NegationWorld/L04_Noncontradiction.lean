import Game.Levels.NegationWorld.L03_DoubleNegation

/-!
# NegationWorld, level 4: Noncontradiction

For any proposition `P`, the following is true:

`¬ (P ∧ ¬ P)`

This is sometimes called the *law of noncontradiction*.

It asserts that it is not the case that both `P` and `¬ P` are true.

Do you see how this relates to the previous levels?
-/

/-- For any proposition `P`, `¬ (P ∧ ¬ P)`. -/
example {P : Prop} : ¬ (P ∧ ¬ P) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Recall that `¬ Q` is an abbreviation for the type `Q → False`.

* Hint (hidden in the game): The goal is a function type. What tactic can be used to define an element?

* Hint (hidden in the game): Recall that `{c}.1` and `{c}.2` are the notations used for components of a conjunction, like `{c} : P ∧ ¬ P`. You can use these names directly or introduce them as assumptions with `have := {c}.1` and `have := {c}.2`.

* Hint (hidden in the game): What is the logical structure of the type that `{c}.2` belongs to?
-/

/-!
## After the level

In the next level, we will see that a contradiction of the form `P ∧ ¬ P` can be used to prove any proposition.
-/

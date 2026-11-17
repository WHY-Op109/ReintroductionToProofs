import Game.Levels.NegationWorld.L01_ExFalso

/-!
# NegationWorld, level 2: Negation

Given a proposition `P`, the *negation* of `P` &mdash; abbreviated `¬ P` &mdash; is defined to be the proposition `P → False`.

If we have a proof of `¬ P` and also a proof of `P` then we get something very strange: a proof of `False`!

This can be expressed in various different ways, as we shall see over the next few levels.

In this level, we encode this statement in the way that allows for the simplest proof.

In subsequent levels, we shall express this tautology in several logically equivalent forms.
-/

/-- For any proposition `P`, if `¬ P` and `P` are both true, then we obtain a proof of `False`. -/
example {P : Prop} : ¬ P → P → False := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal is to prove an implication. What tactic can be used to get started?

* Hint (hidden in the game): The goal is to prove an implication. What tactic can be used to get started?

* Hint (hidden in the game): We have an assumption `{np} : P → False`. What can be done with a proof of implication?
-/

/-!
## After the level

There are various ways to solve this level. You might enjoy searching for a shorter proof. For instance, there is a proof that takes just one line and involves eight characters.
-/

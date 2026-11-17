import Game.Levels.NegationWorld.L05_Absurd

/-!
# NegationWorld, level 6: Modus Tollens

In this level, we will study the relationship between an implication `P → Q` and its *contrapositive*, which is the statement `¬ Q → ¬ P`.

The objective in this level is to prove that `P → Q` implies `¬ Q → ¬ P`.

In fact, the construction of this proof should feel very familiar!

The other direction of implication is considerably more subtle and will be discussed in Classical World.
-/

/-- For any propositions `P` and `Q`, if `P → Q` holds then `¬ Q → ¬ P` also holds. -/
example {P Q : Prop} : (P → Q) → ¬ Q → ¬ P := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the logical structure of the goal?

* Hint (hidden in the game): What is the logical structure of the type of `{nq}`?
-/

/-!
## After the level

Where have you seen this construction before? Can you solve this level in a different way?
-/

import Game.Levels.NegationWorld.L02_Negation

/-!
# NegationWorld, level 3: Double Negation

The *double negation* of a proposition `P` is the proposition `¬ ¬ P`.

In this level, we reinterpret the construction from the previous level as a proof that the implication `P → ¬ ¬ P` is always true, no matter whether or not `P` is true.
-/

/-- For any proposition `P`, `P → ¬ ¬ P`. -/
example {P : Prop} : P → ¬ ¬ P := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal is to prove an implication. What tactic can be used to get started?

* Hint (hidden in the game): Recall that `¬ Q` is an abbreviation for the type `Q → False`.

* Hint (hidden in the game): The goal is to prove an implication. What tactic can be used to get started?

* Hint (hidden in the game): Recall that `¬ P` is an abbreviation for the type `P → False`.

* Hint (hidden in the game): We have an assumption `{np} : P → False`. What can be done with a proof of implication?
-/

/-!
## After the level

Do you see how this relates to the previous level?
-/

import Game.Levels.EqualityWorld.L08_UnitProposition

/-!
# EqualityWorld, level 9: Empty Proposition

Recall from Empty World, that Lean has a built in empty type `Empty` which has no elements.

The empty type is also a proposition: if `x y : Empty`, then `x = y`. Can you prove this?
-/

/-- The empty type is a proposition: for `x y : Empty`, `x = y`. -/
example {x y : Empty} : x = y := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Use the `cases` tactic to consider all possible cases for elements of `Empty`.
-/

/-!
## After the level

In the next level, we will see that the equality type is itself a proposition.
-/

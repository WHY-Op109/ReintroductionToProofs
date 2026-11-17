import Game.Levels.EqualityWorld.L07_ApplyingEquality

/-!
# EqualityWorld, level 8: Unit Proposition

Recall from Type World that Lean has a built in unit type `Unit` that contains just one element denoted `⟨⟩ : Unit`.

The unit type is a proposition, meaning that it has at most one element.

More precisely, if `x y : Unit` are elements of the unit type, then we can prove `x = y` by a definitional equality, aka, by reflexivity.
-/

/-- The unit type is a proposition: for `x y : Unit`, `x = y`. -/
example {x y : Unit} : x = y := by
  sorry

/-!
## After the level

In the next level, we will prove that the empty type is also a proposition.
-/

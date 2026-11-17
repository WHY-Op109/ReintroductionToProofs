import Game.Levels.BooleanWorld.L05_Disjunction

/-!
# BooleanWorld, level 6: Disjunction Symmetry

For any booleans `x y : Bool`, `or x y = or y x`, capturing the symmetry of disjunction.

Note Lean has an alternate notation `x || y` for `or x y`.
-/

/-- The function `or : Bool → Bool → Bool` is symmetric. -/
example (x y : Bool) : or x y = or y x := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Recall `cases h : {x}` and `cases k :
  {y}` may make it clearer which cases are which.
-/

/-!
## After the level

This proof can be written in one line as `cases x <;> cases y <;> rfl` where the `<;>` means &ldquo;do the following in all cases&rdquo;.
-/

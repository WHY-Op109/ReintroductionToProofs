import Game.Levels.BooleanWorld.L03_Conjunction

/-!
# BooleanWorld, level 4: Conjunction Symmetry

For any booleans `x y : Bool`, `and x y = and y x`, capturing the symmetry of conjunction.

Note Lean has an alternate notation `x && y` for `and x y`.
-/

/-- The function `and : Bool → Bool → Bool` is symmetric. -/
example (x y : Bool) : and x y = and y x := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Recall `cases h : x` and `cases k :
  cases y` may make it clearer which cases are which.
-/

/-!
## After the level

This proof can be written in one line as `cases x <;> cases y <;> rfl` where the `<;>` means &ldquo;do the following in all cases&rdquo;.
-/

import Game.Levels.FunctionWorld.L04_ComposingFunctions

/-!
# FunctionWorld, level 5: Constant Functions

Given a term `a : A` and any type `B`, there is a function of type `B → A` which is *constant* at `a : A`.

This means that for any input `x : B` the output is always the element `a : A`.

Can you figure out how to define this function?
-/

/-- For any types `A` and `B` and element `a : A`, there is a constant function `const a : B → A` that sends any `x : B` to the element `a : A`. -/
example {A B : Type} (a : A) : B → A := by
  sorry

/-!
## After the level

The formula for the constant function is `fun x ↦ a`. In other words, given any input `x : B`, the output is always the specified term `a : A`. Since the formula for the output does not depend on the input term, this can also be written as `fun _ ↦ a`, so try solving this level with `exact fun _ ↦ a`
-/

-- Turned this off because it doesn't work but add it later.

-- NewDefinition const

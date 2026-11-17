import Game.Levels.BooleanWorld.L01_Negation

/-!
# BooleanWorld, level 2: Double Negation

In the last level, we defined the negation function
`not : Bool → Bool` which sends the element `false` to `true` and `true` to `false`.

The negation has the property that for any boolean `b : Bool`, `b = not (not b)`.

Interestingly the proof is not by reflexivity! This is because we only defined `not b` to have a particular value when `b` is one of the elements `false` or `true`.

See if this is enough of a hint to solve this level.

Note Lean has an alternate notation `! b` for `not b`.
-/

/-- For any `b : Bool`, `b = not (not b)`. -/
example (b : Bool) : b = not (not b) := by
  sorry

/-!
## After the level

This level can be solved in one line with `cases b <;> rfl` where the `<;>` indicates that the
tactic `rfl` should be applied in each of the cases. It follows that `not ∘ not : Bool → Bool` is equal to the identity function by something called *function extensionality* that will be discussed in Advanced Function World.
-/

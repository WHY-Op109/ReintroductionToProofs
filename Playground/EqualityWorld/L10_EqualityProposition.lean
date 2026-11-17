import Game.Levels.EqualityWorld.L09_EmptyProposition

/-!
# EqualityWorld, level 10: Equality Proposition

Given any type `A` and any elements `x y : A`, the *equality type* defines a type `x = y`.

This type is also a proposition, meaning that it has at most one element.

Put more precisely, if `p q : x = y` are two proofs that `x` equals `y`, then definitionally we have that `p = q`.
-/

/-- The equality type is a proposition: for `x y : A` if `p q : x = y` then `p = q` -/
example {A : Type} {x y : A} (p q : x = y) : p = q := by
  sorry

/-!
## After the level

We are now ready for the Boss Level of Equality World.
-/

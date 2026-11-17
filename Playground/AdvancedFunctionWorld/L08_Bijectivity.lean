import Game.Levels.AdvancedFunctionWorld.L07_CancelingInjectivity

/-!
# AdvancedFunctionWorld, level 8: Bijectivity

We have introduced two properties that may or may not hold of a given function `f : A → B`.

Recall that a function `f : A → B` is *injective* if `∀ x y : A, f x = f y → x = y`.

Recall that a function `f : A → B` is *surjective* if for every `b : B` there exists some `x : A` so that `f x = b`.

If a function is both injective and surjective, then it is called *bijective*.

We have shown that the function `not : Bool → Bool` is both injective and surjective. Thus, we conclude that `not` is bijective.

You do not need to reprove these results, which can be found in your library with the names `Bool.not_injective` and `Bool.not_surjective`.
-/

namespace ReintroductionToProofs

/-- The function `not : Bool → Bool` is bijective. -/
theorem Bool.not_bijective : (∀ x y : Bool, not x = not y → x = y) ∧ (∀ x : Bool, ∃ y : Bool, not y = x) := by
  sorry

/-!
## After the level

In the next level, we will introduce a fundamental property of bijective functions, namely their
invertibility.
-/

end ReintroductionToProofs

import Game.Levels.AdvancedFunctionWorld.L08_Bijectivity

/-!
# AdvancedFunctionWorld, level 9: Invertibility

Consider a function `f : A → B`.

We say that `f` is *invertible* if there exists a function `g : B → A` that &ldquo;un-does&rdquo; the action of `f` on both pre- and post-composition.

More formally, `f` is invertible if

`∃ g : B → A, (∀ a : A, g (f a) = a) ∧ (∀ b : B, f (g b) = b)`.

When `f` is invertible, the function `g` is called its *inverse*.

As a first example, prove that the function `not : Bool → Bool` is invertible.
-/

namespace ReintroductionToProofs

/-- The function `not : Bool → Bool` is invertible. -/
theorem Bool.not_invertible : ∃ g : Bool → Bool, (∀ b : Bool, g (not b) = b) ∧ (∀ b : Bool, not (g b) = b) := by
  sorry

/-!
## After the level

We will explore the precise relationship between bijective functions and invertible functions soon. But first, we show that the inverse of an invertible function is again invertible.
-/

end ReintroductionToProofs

import Game.Levels.NaturalNumbersWorld.L04_Recursion

/-!
# NaturalNumbersWorld, level 5: Predecessor of Successor

In the previous level you defined the function `pred : ℕ → ℕ` by recursion and proved that it satisfies the properties:

* `pred 0 = 0` and
* `∀ n : ℕ, pred (succ n) = n`.

In this level you are asked to check a closely related property: namely that
`pred ∘ succ = id` as functions from `ℕ` to `ℕ`.

Can you recall how to establish an equality between functions? Revisit the Function Extensionality level of Advanced Function World if you need a reminder.
-/

open Nat

namespace ReintroductionToProofs

/-- The composite of `succ : ℕ → ℕ` followed by `pred : ℕ → ℕ` is the identity function. -/
theorem Nat.pred_comp_succ : pred ∘ succ = id := by
  sorry

end ReintroductionToProofs

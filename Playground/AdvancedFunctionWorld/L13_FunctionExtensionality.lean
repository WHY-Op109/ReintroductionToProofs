import Game.Levels.AdvancedFunctionWorld.L12_BijectiveImpliesInvertible

/-!
# AdvancedFunctionWorld, level 13: Function Extensionality

Suppose that `f g : A → B` are functions. What does it mean for these functions to be equal?

There is an idea that a function is determined by its values. In fact, we have `rfl : f = fun x ↦ f x`, meaning that the function `f` is definitionally equal to the function defined by the formula `x ↦ f x`. This is sometimes called the `η-rule` for functions.

Similarly of course `rfl : g = fun x ↦ g x`. So when does `f = g`?

By transitivity of equality, it suffices for `fun f ↦ f x` and `fun x ↦ g x` to be equal.

This suggests that it suffices to have a proof `p x : f x = g x` for all elements `x : A`.

To reduce the question of proving an equality `f = g` to the question of proving that `f x = g x` for all `x : A`, we must appeal to an axiom called *function extensionality*.

Function extensionality is an instance of a general `ext` tactic that can be used to prove equality in many types.
-/

namespace ReintroductionToProofs

/-- For functions `f g : A → B` if `∀ x : A, f x = g x` then `f = g`. -/
example {A B : Type} {f g : A → B} (p : ∀ x : A, f x = g x) : f = g := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint: Type `ext x` to apply function extensionality and see how the goal state transforms.
-/

/-!
## After the level

In the next level, we will practice using function extensionality to demonstrate an equality between functions.
-/

end ReintroductionToProofs

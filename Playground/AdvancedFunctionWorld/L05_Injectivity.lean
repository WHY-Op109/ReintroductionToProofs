import Game.Levels.AdvancedFunctionWorld.L04_ComposingSurjectivity

/-!
# AdvancedFunctionWorld, level 5: Injectivity

Recall that every function is *well-defined*. For any function `f : A → B`, we have proven that `∀ x y : A, x = y → f x = f y`.

A function `f : A → B` is *injective* if for every `x y : A`, `f x = f y` implies `x = y`.

This condition says that any output element of `f` has a unique corresponding input. Note that it is not necessary that any element of `B` is an output of an injective function. Instead, injectivity asserts that if two elements of `A` have the same output, then those elements must be equal.

Unlike well-definedness, the statement `∀ x y : A, f x = f y → x = y` is true for some functions `f` but false for others.

In this level, we will show that the function `not : Bool → Bool` is injective.

Recall that when `b : Bool`, Lean writes `! b` for `not b`.
-/

namespace ReintroductionToProofs

/-- The function `not : Bool → Bool` is injective. -/
theorem Bool.not_injective : ∀ x y : Bool, not x = not y → x = y := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): To prove a universally quantified statement, start with `intro` to introduce arbitrary elements of type `Bool`.

* Hint (hidden in the game): You should also introduce the hypothesis `! {x} = ! {y}`. Here Lean writes `! {x}` for `not {x}`, where `not : Bool → Bool` is the boolean negation function.

* Hint (hidden in the game): This result can be proven in cases. Try `cases {x}` followed by `cases {y}`. You can pass to both cases at once by typing `cases {x} <;> cases {y}`

* Hint (hidden in the game): {p} is a contradictory hypothesis, and so `cases {p}` will close the goal

* Hint (hidden in the game): This case is similar to the previous one. Can you figure out how to solve it?
-/

/-!
## After the level

In the next levels, we will study general properties of injective functions.
-/

end ReintroductionToProofs

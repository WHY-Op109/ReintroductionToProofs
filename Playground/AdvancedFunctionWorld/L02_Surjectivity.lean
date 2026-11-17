import Game.Levels.AdvancedFunctionWorld.L01_TotalFunctions

/-!
# AdvancedFunctionWorld, level 2: Surjectivity

Recall that every function is *total*. For any function `f : A → B`, we have proven that
`∀ x : A, ∃ y : B, f x = y`.

A function `f : A → B` is *surjective* if for every `y : B` there exists some `x : A` so that `f x = y`.

The condition asserts that every element of `B` is an output of the function `f` for some element of `A`. For each `y : B` there is some `x : A` so that `f x = y`.

Unlike totality, the statement `∀ y : B, ∃ x : A, f x = y` is true for some functions but false for others.

In this level, we will show that the function `not : Bool → Bool` is surjective.
-/

namespace ReintroductionToProofs

/-- The function `not : Bool → Bool` is surjective. -/
theorem Bool.not_surjective : ∀ b : Bool, ∃ x : Bool, not x = b := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): To prove a universally quantified statement, start with `intro` to introduce an arbitrary element of type `Bool`.

* Hint: Here Lean writes `! x` for `not x`, where `not : Bool → Bool` is the boolean negation function.

* Hint (hidden in the game): Now you must give an explicit element `x : Bool`, so that `not x = {b}`. To do this, you need to know which boolean `{b}` is! Use `cases {b}` for this.
-/

/-!
## After the level

In the next levels, we will study general properties of surjective functions.
-/

end ReintroductionToProofs

import Game.Levels.FunctionWorld.L02_UsingFunctions

/-!
# FunctionWorld, level 3: Using Functions Backwards

The context and goal for this level is identical to the previous level. We are given types `A` and `B`, a function `f : A → B` and an element `a : A`. The goal is to define an element of type `B`.

Lean has another tactic called `apply`, which can be used in the presence of a function to transform the goal. If `f : A → B` is part of the context and the goal is to define an element of type `B` then `apply f` will update the goal to ask instead for an element of type `A`.

This proof strategy asks Lean to solve the initial goal by applying the function `f` to the element you provide next.

Try using the `apply` tactic to solve this level.
-/

/-- Given a function `f : A → B` and an element `a : A`, there is an element `f a : B` obtained by evaluating the function `f` at `a`. -/
example {A B : Type} (a : A) (f : A → B) : B := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Start with `apply f` to apply the function `f` to transform your goal.
-/

/-!
## After the level

While the tactics used in this level and the previous one are different, both solutions ultimately tell Lean to use the element `f a : B` built by applying the function `f` to the element `a`.
-/

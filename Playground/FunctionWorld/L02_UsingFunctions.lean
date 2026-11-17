import Game.Levels.FunctionWorld.L01_IdentityFunction

/-!
# FunctionWorld, level 2: Using Functions

The *elimination rule* for function types explains how functions can be used to define elements of other types.

Given a function `f : A → B` and any element `a : A`. You can apply the function `f` to `a` to obtain an element `f a : B` of type `B`.

Like many programming languages, Lean uses juxtaposition, with a space in between, to denote function application. So `f a` is the Lean notation  for the element of `B` obtained by applying the function `f` to the element `a`.

In this level, the context contains the elements `a : A` and `f : A → B` and the goal is to define an element of type `B`.
-/

/-- Given a function `f : A → B` and an element `a : A`, there is an element `f a : B` obtained by evaluating the function `f` at `a`. -/
example {A B : Type} (a : A) (f : A → B) : B := f a

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The syntax for the application of the function `f : A → B` to an element `a : A` is just `f a`. So to solve this level, type `exact f a` to obtain an element of type `B`.
-/

/-!
## After the level

In the next level, we will introduce another tactic that can be used to solve this goal.
-/

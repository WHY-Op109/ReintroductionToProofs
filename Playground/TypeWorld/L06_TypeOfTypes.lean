import Game.Levels.TypeWorld.L05_TypeOfPropositions

/-!
# TypeWorld, level 6: Type of Types

Lean also has a built in type of types denoted `Type`, which can be found in your library of definitions.

More precisely &mdash; to avoid a contradiction known as *Russell's paradox* &mdash; Lean has a hierarchy of built in types of types denoted `Type u` parametrized by *universe levels* `u`.

Here `Type` is a synonym for `Type 0`, which is the type of types at the smallest universe level.

The goal in this level is to define an element of the type `Type` of types.

Note `exact Type` will not work, because the type `Type` belongs to the type of types in a larger
universe(`Type 1`). You can verify this using `#check Type` to see what type `Type` has or by trying `exact Type` and reading the error message.
After these experiments, you can should undo that step by clicking `retry`.

However, we have introduced a type that is small enough to define an element of `Type`. Use this to solve this level.
-/

/-- The elements of the type `Type` of types are types at the lowest universe level. -/
example : Type := by
  exact Unit

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): In the previous level, we introduced the type `Unit`. This is an element of the type `Type`, so you can solve this level by typing `exact Unit`.
-/

/-!
## After the level

In the next level, we will search for a second element of the type of types.
-/

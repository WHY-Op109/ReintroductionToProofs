import Game.Levels.EmptyWorld.L02_ToEmpty

/-!
# EmptyWorld, level 3: Through Empty

In this level, we will explore another weird consequence of the hypothesis that we have a function of type `A → Empty`.

Let `A` and `B` be any types and assume there is a function `f : A → Empty`.

Then it is always possible to define a function `A → B`.

The proof requires a bit of cleverness, but you can ask for a few hints if you get stuck.
-/

/-- For any types `A` and `B`, if there is a function `f : A → Empty` then there is also a function `A → B`.-/
example {A B : Type} : (A → Empty) → A → B := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal is a function type. What tactic can be used to define an element?

* Hint (hidden in the game): The goal is a function type. What tactic can be used to define an element?

* Hint (hidden in the game): We have assumptions `{f} : A → Empty` and `{a} : A`? What can you construct using this?

* Hint (hidden in the game): Use `let e := {f} {a}` or `let e : Empty := {f} {a}` to add an element of the empty type to the list of assumptions.

* Hint (hidden in the game): Recall that for any type `B`, there is a function `Empty.elim : Empty → B`. Using this and your element of `Empty` can you define an element of type `B`?
-/

/-!
## After the level

This level illustrates another strange construction that can be made from an element of type `A → Empty`.
-/

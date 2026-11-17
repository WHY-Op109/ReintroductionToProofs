import Game.Levels.CoproductWorld.L01_LeftInclusion

/-!
# CoproductWorld, level 2: Right Inclusion

For types `A` and `B`, the coproduct type `A ⊕ B` has two kinds of elements. The second kind can be thought of as copies of elements `b : A` included into the coproduct `A ⊕ B` *on the right*.

Lean has a built in function called `Sum.inr : B → A ⊕ B`, which can now be found in your library.

If the goal is to produce an element of `A ⊕ B`, typing `apply Sum.inr` will convert this to a goal of producing an element of `B`.

The tactic `right` has the same effect. When the goal is a coproduct type `A ⊕ B`, using the tactic `right` tells Lean that you plan to provide an element of type `B`, which should then be converted to an element of type `A ⊕ B` by applying the function `Sum.inr : B → A ⊕ B`. Thus, typing `right` will update the goal to type `B`.

Note that `Sum.inl, Sum.inr : A → A ⊕ A` are *different functions* (as long as the type `A` has at least one element) in a way we will be able to make more precise later.
-/

/-- For any `b : B`, there is an element `Sum.inr b : A ⊕ B`. -/
example {A B : Type} (b : B) : A ⊕ B := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint: To use the built in function `Sum.inr : B → A ⊕ B` to change the goal from `A ⊕ B` to `B` type `apply Sum.inr`.
-/

/-!
## After the level

The tactics `left` and `right` are useful for defining elements of coproduct types or defining functions valued in coproduct types. In the next level, we will begin to consider functions mapping out of coproduct types.
-/

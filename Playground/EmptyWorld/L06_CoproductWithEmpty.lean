import Game.Levels.EmptyWorld.L05_ProductWithEmpty

/-!
# EmptyWorld, level 6: Coproduct With Empty

Recall that for any types `A` and `B`, there is a *coproduct type* denoted `A ⊕ B`.

In particular, for any type `A`, we may form the product `A ⊕ Empty` with the empty type.

In general, coproduct types like `A ⊕ Empty` have two types of elements: those of the form `Sum.inl a` for some `a : A` and those of the form `Sum.inr x` for `x : Empty`.

But the empty type does not have any elements. So this second case does not exist.

It follows that the type `A ⊕ Empty` is *equivalent* to the type `A` in a sense we cannot yet make precise.

But we can at least show that there are functions `A → A ⊕ Empty` and `A ⊕ Empty → A`.

Your task in this level is to define these functions.
-/

open ReintroductionToProofs

/-- For any type `A`, there are functions in both directions between the types `A` and `A ⊕ Empty`. -/
example {A : Type} : (A → A ⊕ Empty) × (A ⊕ Empty → A) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the logical structure of this type?

* Hint (hidden in the game): Have a look at the library of definitions for a function whose domain is the empty type.

* Hint (hidden in the game): How do you construct elements of a function type?

* Hint (hidden in the game): What proof strategy is available with an element of a coproduct type?

* Hint (hidden in the game): Recall you can type `cases {x}` to ask Lean to consider which cases are actually possible for the hypothetical element `{x}`.
-/

/-!
## After the level

If your answer does not use the function `Sum.inl`, you might have fun trying to solve this level again using it in an appropriate place.
-/

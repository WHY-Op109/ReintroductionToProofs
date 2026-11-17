import Game.Levels.EmptyWorld.L04_Composition

/-!
# EmptyWorld, level 5: Product With Empty

Recall that for any types `A` and `B`, there is a *product type* denoted `A × B`.

In particular, for any type `A`, we may form the product `A × Empty` with the empty type.

Elements of product types are pairs of elements, one from the first type and one from the second type.

But the empty type does not have any elements! So this means the product `A × Empty` cannot have any elements either.

More precisely, the type `A × Empty` is *equivalent* to the empty type in a sense we cannot yet make precise.

But we can at least show that there are functions `Empty → A × Empty` and `A × Empty → Empty`, which as discussed in a previous level, indicates that `A × Empty` cannot have any elements either.

Your task in this level is to define these functions.
-/

open ReintroductionToProofs

/-- For any type `A`, there are functions in both directions between the types `Empty` and `A × Empty`. -/
example {A : Type} : (Empty → A × Empty) × (A × Empty → Empty) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the logical structure of this type?

* Hint (hidden in the game): Try `cases {x}` to ask Lean to consider all possible cases involving an element `{x} : Empty`.

* Hint (hidden in the game): Have a look at the library of definitions for a function whose domain is the empty type.

* Hint (hidden in the game): How do you construct elements of a function type?

* Hint (hidden in the game): Can you extract the second component of the element `{x} : A × Empty`?
-/

/-!
## After the level

If your answer does not use the functions `Empty.elim` and `Prod.snd`, you might have fun trying to solve this level again using them in appropriate places.
-/

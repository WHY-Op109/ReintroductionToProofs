import Game.Levels.AdvancedFunctionWorld

/-!
# EquivalenceWorld, level 1: Product Symmetry

Recall that for any types `A` and `B`, we may form their *product type* `A × B`.

We proved that there are canonical functions `A × B → B × A` and `B × A → A × B`.

In this level, we will see that these functions define an equivalence between the type `A × B` and the type `B × A`. This gives a more complete account of the symmetry of the product.

To define this equivalence, we need four pieces of data. Start by typing `constructor` to tell Lean to ask you to supply each piece of data one at a time.
-/

open ReintroductionToProofs

/-- For any types `A` and `B`, the product types `A × B` and `B × A` are equivalent. -/
example {A B : Type} : (A × B) ≃ (B × A) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Now Lean wants you to define a function `{A} × {B} → {B} × {A}`. You can either define this again or find this function in your library.

* Hint (hidden in the game): Now Lean wants you to check that the second function followed by the first function yields the identity function at every element `p : {A} × {B}`. Start with `intro p`.

* Hint (hidden in the game): When in doubt, recall the introduction rule for equality types.
-/

/-!
## After the level

In the next level, we will see that coproduct types are similarly symmetric.
-/

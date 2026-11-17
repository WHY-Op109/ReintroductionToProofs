import Game.Levels.EquivalenceWorld.L04_CurryingUncurrying

/-!
# EquivalenceWorld, level 5: Component Functions

Another equivalence of types captures the full universal property of product types.

Namely the type of functions `X → A × B` into a product type is equivalent to the type of functions

`(X → A) × (X → B)`

defined by taking the product of two function types.
-/

namespace ReintroductionToProofs

/-- For any types `X`, `A`, and `B`, the types `X → A × B` and `(X → A) × (X → B)` are equivalent. -/
example {X A B : Type} : (X → A × B) ≃ (X → A) × (X → B) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Type `constructor` to split the goal up into the four proof obligations.

* Hint (hidden in the game): This function is in the library. Rather than redefine it, can you use it?

* Hint (hidden in the game): This function is in the library. Rather than redefine it, can you use it?
-/

/-!
## After the level

In the next level, we will prove a similar universal property for coproduct types.
-/

end ReintroductionToProofs

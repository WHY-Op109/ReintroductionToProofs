import Game.Levels.EquivalenceWorld.L05_ComponentFunctions

/-!
# EquivalenceWorld, level 6: More Component Functions

Another equivalence of types captures the full universal property of coproduct types.

Namely the type of functions `A ⊕ B → C` out of a coproduct type is equivalent to the type of functions

`(A → C) × (B → C)`

defined by taking the product of two function types.
-/

namespace ReintroductionToProofs

/-- For any types `A`, `B`, and `C`, the types `A ⊕ B → C` and `(A → C) × (B → C)` are equivalent. -/
example {A B C : Type} : (A ⊕ B → C) ≃ (A → C) × (B → C) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Type `constructor` to split the goal up into the four proof obligations.

* Hint (hidden in the game): This function is in the library. Rather than redefine it, can you use it?

* Hint (hidden in the game): You have a very close approximation to this function in your library. Can you see how to modify it to have the form you need here?

* Hint (hidden in the game): This is not a definitional equality, so requires the use of function extensionality. Use the tactic `ext` to reduce this to proving the componentwise equality of functions.
-/

/-!
## After the level

We are now ready for the Boss Level of Equivalence World.
-/

end ReintroductionToProofs

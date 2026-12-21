import Game.Levels.CoproductWorld.L02_RightInclusion

/-!
# CoproductWorld, level 3: Component Functions

Consider a function `f : A ⊕ B → C` mapping out of a coproduct type.

By composing with the function `Sum.inl : A → A ⊕ B` we obtain a function `g : A → C` which can be thought of as one of the two *component functions* associated to `f`.

The other component function is defined by composing `f : A ⊕ B → C` with the function `Sum.inr : B → A ⊕ B` to obtain a function `h : B → C`.

Since a *single* function of type `A ⊕ B → C` decomposes into a pair of functions of types `A → C` and `B → C`, we may  define a function from the function type `A ⊕ B → C` to the product of the function types `(A → C) × (B → C)`. This carries a function `f : A ⊕ B → C` to its pair of component functions.

Your task in this level is to define this operation, which splits a function out of a coproduct type into component functions.
-/

namespace ReintroductionToProofs

/-- A function of type `A ⊕ B → C` may be split into component functions of types `A → C` and `B → C`. -/
example {A B C : Type} : (A ⊕ B → C) → (A → C) × (B → C) := fun f => (fun a => f (Sum.inl a), fun b => f (Sum.inr b))

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Use the `intro` tactic to define a term in a function type.

* Hint (hidden in the game): Now the goal is a product type. The `constructor` tactic will split into two subgoals, defining the functions `{A} → {C}` and `{B} → {C}` respectively.
-/

/-!
## After the level

This level can be solved in one line with `exact fun f ↦ ⟨f ∘ Sum.inl, f ∘ Sum.inr⟩`. Can you make sense of this construction?
-/

def Sum.components {A B C : Type} : (A ⊕ B → C) → (A → C) × (B → C) :=
  fun f ↦ ⟨fun a ↦ f (Sum.inl a), fun b ↦ f (Sum.inr b)⟩

end ReintroductionToProofs

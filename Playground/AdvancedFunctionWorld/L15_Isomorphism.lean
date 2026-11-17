import Game.Levels.AdvancedFunctionWorld.L14_DoubleNegation

/-!
# AdvancedFunctionWorld, level 15: Isomorphism

Using function extensionality, we can give a third logically equivalence characterization of what it means for a function `f : A → B` to be bijective or invertible.

A function `f : A → B` is an *isomorphism* if there exists a function `g : B → A` so that `g ∘ f = id` and `f ∘ g = id`.

The first equation is between functions from `A` to `A`. By function extensionality, it is
equivalent to the condition that `∀ a : A, g (f a) = a`.

The second equation is between functions from `B` to `B`. By function extensionality, it is
equivalent to the condition that `∀ b : B, f (g b) = b`.

In Lean, isomorphisms of types are also called *equivalences*, perhaps acknowledging a newly discovered connection between dependent type theory and homotopy theory.

The goal in this level is to prove the logical equivalence between the conditions that whether `f` is invertible or whether `f` is an isomorphism.
-/

namespace ReintroductionToProofs

/-- The function `f : A → B` is an isomorphism if and only if `f` is invertible. -/
theorem Function.isomorphism_iff_invertible {A B : Type} (f : A → B) : (∃ g : B → A, g ∘ f = id ∧ f ∘ g = id) ↔ (∃ g : B → A, (∀ a : A, g (f a) =a) ∧ (∀ b : B, f (g b) = b)) := by
  sorry

/-!
## After the level

Now you are ready for the Boss Level.
-/

end ReintroductionToProofs

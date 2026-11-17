import Game.Levels.AdvancedFunctionWorld.L06_ComposingInjectivity

/-!
# AdvancedFunctionWorld, level 7: Canceling Injectivity

Recall that a function `f : A → B` is *injective* if `∀ x y : A, f x = f y → x = y`.

In this level, we will prove that if `f : A → B` and `g : B → C` are functions, then if the composite `g ∘ f : A → C` is injective, the function `f` must also be injective.
-/

namespace ReintroductionToProofs

/-- For functions `f : A → B` and `g : B → C` if `g ∘ f` is injective, then so is `f`. -/
theorem Function.Injective.of_comp {A B C : Type} (f : A → B) (g : B → C) (gf_is_inj : ∀ x y : A, (g ∘ f) x = (g ∘ f) y → x = y) : ∀ x y : A, f x = f y → x = y := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Try applying the hypothesis that `g ∘ f` is injective.

* Hint (hidden in the game): Use `have eq1 : (g ∘ f) {x} = g (f {x}) := rfl` and a similar lemma to give yourself more equalities to rewrite along.
-/

/-!
## After the level

In the next level, we will learn what it means for a function to be both injective and surjective.
-/

end ReintroductionToProofs

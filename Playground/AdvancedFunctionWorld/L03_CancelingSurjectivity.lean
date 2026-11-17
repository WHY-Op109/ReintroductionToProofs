import Game.Levels.AdvancedFunctionWorld.L02_Surjectivity

/-!
# AdvancedFunctionWorld, level 3: Canceling Surjectivity

Recall that a function `f : A → B` is *surjective* if for every `b : B` there exists some `x : A` so that `f x = b`.

In this level, we will consider a composable pair of functions `f : A → B` and `g : B → C`.

We will show that if the composite `g ∘ f : A → C` is surjective, then the function `g : B → C` is surjective too.
-/

namespace ReintroductionToProofs

/-- For functions `f : A → B` and `g : B → C` if `g ∘ f` is surjective, then so is `g`. -/
theorem Function.Surjective.of_comp {A B C : Type} (f : A → B) (g : B → C) (gf_is_surj : ∀ z : C, ∃ x : A, (g ∘ f) x = z) : ∀ c : C, ∃ y : B, g y = c := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): To prove a universally quantified statement, start with `intro` to introduce an arbitrary element of type `C`.

* Hint (hidden in the game): To use the hypothesis `gf_is_surj` at `{c}` type `have hc := gf_is_surj {c}`.

* Hint (hidden in the game): To break down the hypothesis `{hc}` try `cases {hc}` or `rcases {hc} with ⟨a, ha⟩` or `let ⟨a, ha⟩ = {hc}`.

* Hint (hidden in the game): You can either prove a lemma `have : (g ∘ f) {a} = ? := rfl` by replacing the `?` with the definition of the composition function. Or you can try `rw [← ?]` for an appropriate proof of equality using `\l` to type the left arrow.
-/

/-!
## After the level

In the next level, we will prove that surjective functions compose.
-/

end ReintroductionToProofs

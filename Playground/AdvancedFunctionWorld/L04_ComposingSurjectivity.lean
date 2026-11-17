import Game.Levels.AdvancedFunctionWorld.L03_CancelingSurjectivity

/-!
# AdvancedFunctionWorld, level 4: Composing Surjectivity

Recall that a function `f : A → B` is *surjective* if for every `b : B` there exists some `a : A` so that `f a = b`.

Your task in this level is to show that surjective functions compose: if `f : A → B` is surjective and `g : B → C` is surjective, then `g ∘ f : A → C` is surjective.
-/

namespace ReintroductionToProofs

/-- If `f : A → B` and `g : B → C` are both surjective then `g ∘ f : A → C` is also surjective. -/
theorem Function.Surjective.comp {A B C : Type} (f : A → B) (g : B → C) (f_is_surj : ∀ b : B, ∃ a : A, f a = b) (g_is_surj : ∀ c : C, ∃ b : B, g b = c) : ∀ c : C, ∃ a : A, (g ∘ f) a = c := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): To prove a universally quantified statement, start with `intro c` to introduce an arbitrary element of type `C`.

* Hint (hidden in the game): To use the hypothesis `g_is_surj` at `{c}` type `have gc := g_is_surj {c}` or `let ⟨b, hb⟩ := g_is_surj c`.

* Hint (hidden in the game): Try `cases {gc}` or `rcases {gc} with ⟨b, hb⟩`.

* Hint (hidden in the game): To use the hypothesis `f_is_surj` at `{b}` type `have fb := f_is_surj {b}` or `let ⟨a, ha⟩ := f_is_surj b`.

* Hint (hidden in the game): You can either prove a lemma `have : (g ∘ f) {a} = ?? := rfl` by replacing the `??` with the definition of the composition function. Or you can try `rw [← ??]` using `\l` to type the left arrow.
-/

/-!
## After the level

In the next level, we will introduce another property that holds for some, but not all, functions.
-/

end ReintroductionToProofs

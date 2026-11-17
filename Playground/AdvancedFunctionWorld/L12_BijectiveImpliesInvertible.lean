import Game.Levels.AdvancedFunctionWorld.L11_InvertibleImpliesBijective

/-!
# AdvancedFunctionWorld, level 12: Bijective Implies Invertible

Suppose `f : A → B` is a bijective function, meaning `f` is both injective and surjective.

Then it follows that `f` is invertible.

The proof is more delicate, however, than the previous case as it requires classical logic rather than constructive logic.

To define an inverse for `f`, we must define a function `g : B → A` that &ldquo;un-does&rdquo; the action of `f`.
For an element `b : B`, we in particular want `g b : A` to be chosen so that `f (g b) = b`.

Our hypothesis that `f` is surjective tells us that `∃ x : A, f x = b`. But it doesn't give us a &ldquo;formula&rdquo; to pick a particular element of `A`.

Instead, we must appeal to something called the *axiom of choice* to make an explicit choice. We will
explain how to do so at that stage in the proof.
-/

open Classical

namespace ReintroductionToProofs

/-- A bijective function is invertible. -/
theorem Function.invertible_of_bijective {A B : Type} (f : A → B) (inj : ∀ x y : A, f x = f y → x = y) (surj : ∀ b : B, ∃ x : A, f x = b) :
    ∃ g : B → A, (∀ a : A, g (f a) = a) ∧ (∀ b : B, f (g b) = b) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Use `constructor` to isolate the goal of defining the inverse function.

* Hint (hidden in the game): At this stage of the proof, the idea is to apply the surjectivity hypothesis at `{b}`, using the element `surj {b} : ∃ x : A, f x = {b}`. To extract an element of `a` satisfying this condition type `let a := (surj {b}).choose`.

* Hint: You can also add the proof that your element `{a}` satisfies the equation `f {a} = {b}` to the context by typing `have ha : f a = b := (surj b).choose_spec`.

* Hint (hidden in the game): Now finish the definition of the inverse function with `exact {a}`.

* Hint (hidden in the game): You have two things to prove. To break the goals into pieces, type `constructor.

* Hint (hidden in the game): If `g : B → A` is the name of the inverse function you defined using the axiom of choice, you are now meant to show that `g (f {x}) = {x}` for an arbitrary element `{x} : A`. Here you can apply the injectivity hypothesis by typing `apply inj`.

* Hint (hidden in the game): If `g : B → A` is the name of the inverse function you defined using the axiom of choice, you are now meant to show that `f (g (f {x})) = f {x}` for an arbitrary element `{x} : A`. This element `g (f ({x}))` was chosen using the surjectivity hypothesis so that when you apply `f` you get the element `f {x}` back. Type `apply (surj (f {x})).choose_spec` to apply the other half of the surjectivity hypothesis at the element `f {x} : B`.

* Hint: Type `apply (surj {b}).choose_spec` to apply the other half of the surjectivity hypothesis.
-/

/-!
## After the level

The upshot of this level and the previous one is that in classical logic at least, a function is bijective if and only if it is invertible.
-/

end ReintroductionToProofs

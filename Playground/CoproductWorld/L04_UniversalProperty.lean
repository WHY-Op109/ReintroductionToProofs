import Game.Levels.CoproductWorld.L03_ComponentFunctions

/-!
# CoproductWorld, level 4: Universal property

A function `f : A ⊕ B → C` mapping out of a coproduct type may be *broken apart* into component functions of types `A → C` and `B → C`.

Conversely, given an arbitrary pair of functions `g : A → C` and `h : B → C`, one can build a function of type `A ⊕ B → C`.

This function is defined by introducing a variable element `x : A ⊕ B` and then splitting into two cases: the case where `x` is of the form `Sum.inl a` for some `a : A` and the case where `x` is of the form `Sum.inr b` for some `b : B`.

In the first case, the function `g` can be used to define an element `g a : C`, while in the second case the function `h` can be used to define an element `h b : C`.

Given an element `x : A ⊕ B`, type `cases x` to ask Lean to consider both cases arising from the introduction rules for coproduct types: the first being that `x` is of the form `Sum.inl a` for some `a : A` and the second being that `x` is of the form `Sum.inr b` for some `b : B`.

There is another tactic, similar to `cases`, which allows you to give explicit names for the elements appearing in each case.

Given an element `x : A ⊕ B`, then `rcases x with a | b` can be used in place of `cases x` to provide an element `a : A` in the first case and an element `b : B` in the second. (Here you can choose any variable names for `a` and `b`.)

Either `cases x` or `rcases x with a | b` can be used to split into the two cases mentioned above.

Both cases will have the same goal type but will have a different context of objects, one of which contains the element `a : A` and the other of which contains the element `b : B`.
-/

def ReintroductionToProofs.Sum.lift {A B C : Type} (g : A → C) (h : B → C) : (A ⊕ B → C) := by
  intro x
  rcases x with a | b
  apply g
  exact a
  apply h
  exact b

namespace ReintroductionToProofs

example {A B : Type} : Sum A B = (A ⊕ B) := rfl

def Sum.lift {A B C : Type} (g : A → C) (h : B → C) : (A ⊕ B → C) := by
  
  sorry

/-- Two functions `g : A → C` and `h : B → C` combine to define a single function of type `A ⊕ B → C`. -/
example {A B C : Type} (g : A → C) (h : B → C) : (A ⊕ B → C) := by
  sorry

end ReintroductionToProofs


/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Use the `intro` tactic to define a term in a function type.

* Hint (hidden in the game): Use either `cases {x}` or `rcases {x} with a | b` to consider the possible cases for the variable `{x} : A ⊕ B`.
-/

/-!
## After the level

We will see later that functions of type `A ⊕ B → C` are uniquely determined by their component functions `(A → C) × (B → C)`.
-/

end ReintroductionToProofs

/- Use these commands to add items to the game's inventory. -/

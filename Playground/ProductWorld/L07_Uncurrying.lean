import Game.Levels.ProductWorld.L06_Currying

/-!
# ProductWorld, level 7: Uncurrying

We have seen that the types `A × B → C` and `A → B → C` both provide a notion of function of two variables, with inputs from the types `A` and `B` and output in the type `C`. The difference is that `f : A × B → C` is thought of as a function that takes a pair `⟨a, b⟩ : A × B` to an element of type `C`, while `g : A → B → C` is thought of as a function that takes `a : A` to a function `g a : B → C` (which then takes `b : B` to an element of type `C`).

The process of converting a function of type  `A → B → C` to one of type `A × B → C` is called *uncurrying*. Your task in this level is to define the uncurrying function.
-/

/-- Define the uncurrying function, converting a function of two variables into a function out of a product type. -/
example {A B C : Type} : (A → B → C) → (A × B → C) := fun f ↦ (fun (a, b) ↦ f a b)

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal is a function type, so start with `intro`.

* Hint (hidden in the game): The goal is a function type, so start with `intro`.

* Hint (hidden in the game): The goal is a function type, so start with `intro`.

* Hint (hidden in the game): What sort of inputs does the function `{f}` require and how can these be extracted from `{p}`?
-/

/-!
## After the level

Lean uses the name `Function.uncurry : (A → B → C) → (A × B → C)` for the function you have just defined. This function has been added to the library of definitions.

The operations of *currying* and *uncurrying* are inverses in a sense we will be able to make precise later.
-/

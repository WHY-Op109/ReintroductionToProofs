import Game.Levels.ProductWorld.L02_FirstProjection

/-!
# ProductWorld, level 3: Second Projection

The elimination rules for product types can be understood as defining *projection functions* of type `A × B → A` and `A × B → B` which take an element `p : A × B` and return the corresponding components from `A` and `B` respectively.

In Lean, the elements defined by projecting from `p : A × B` are denoted `p.1 : A` and `p.2 : B` or `p.fst : A` and `p.snd : B`.

Your task in this level is to define the second projection function.
-/

/-- Define the canonical function projecting from a product type to its second argument. -/
example {A B : Type} : A × B → B := fun x ↦ x.2

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal is a term of a function type so type `intro p` to give yourself a term `p : A × B`.

* Hint (hidden in the game): Now type `exact {p}.2` to return the second projection.
-/

/-!
## After the level

Lean uses the name `Prod.snd : A × B → B` for the function you have just defined. This function has been added to the library of definitions.

In the next level, we'll use the projection functions to prove symmetry of product types.
-/

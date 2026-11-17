import Game.Levels.CoproductWorld.L04_UniversalProperty

/-!
# CoproductWorld, level 5: Symmetry

The coproduct type, like the product type, is *symmetric*, and in particular has a canonical map of type `A ⊕ B → B ⊕ A`. Your task in this level is to define it.

Use the elimination rule for coproduct types and the associated tactics `cases` or `rcases` to map out of the type `A ⊕ B`.

Then use the introduction rules for coproduct types and the associated tactics `left` and `right` to map into the type `B ⊕ A`.
-/

/-- For any types `A` and `B`, there is a canonical function of type `A ⊕ B → B ⊕ A`. -/
example {A B : Type} : A ⊕ B → B ⊕ A := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Use the `intro` tactic to define a term in a function type.

* Hint (hidden in the game): Use either `cases {x}` or `rcases {x} with a | b` to consider the possible cases for the variable `{x} : A ⊕ B`.

* Hint (hidden in the game): Which function might be useful to apply here?

* Hint (hidden in the game): Which function might be useful to apply here?
-/

/-!
## After the level

The same construction defines a function of type `B ⊕ A → A ⊕ B`, demonstrating the symmetry of the coproduct.
-/

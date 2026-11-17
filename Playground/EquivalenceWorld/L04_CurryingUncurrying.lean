import Game.Levels.EquivalenceWorld.L03_SwappingInputs

/-!
# EquivalenceWorld, level 4: Currying / Uncurrying

*Currying* is the operation that converts a function of type `A × B → C` into a function of type `A → B → C`.

*Uncurrying* is the operation that converts a function of type `A → B → C` into a function of type `A × B → C`.

These operations are inverses, defining an equivalence of types

`(A × B → C) ≃ (A → B → C)`.

Note the currying and uncurrying functions are in the library, so can be used (rather than re-defined) in the proof.
-/

open ReintroductionToProofs

/-- For any types `A`, `B`, and `C`, the function types `A × B → C` and `A → B → C` are equivalent. -/
example {A B C : Type} : (A × B → C) ≃ (A → B → C) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Type `constructor` to split the goal up into the four proof obligations.

* Hint (hidden in the game): This function is in the library. Rather than redefine it, can you use it?

* Hint (hidden in the game): This function is in the library. Rather than redefine it, can you use it?
-/

/-!
## After the level

Note this level can be solved in one line with
`exact ⟨Function.curry, Function.uncurry, fun f ↦ rfl, fun f ↦ rfl⟩`. Can you make sense of this proof?
-/

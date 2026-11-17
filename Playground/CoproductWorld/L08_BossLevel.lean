import Game.Levels.CoproductWorld.L07_Distributivity

/-!
# CoproductWorld, level 8: Boss level

For the Boss Level, your task is to:

* break apart a function from a coproduct type into a product type into four separate component functions and

* then reassemble four component functions to a single function from a coproduct type into a product type.

Good luck!
-/

/-- A function of type `A ⊕ B → C × D` can be broken into component functions of type `(A → C) × (B → C) × (A → D) × (B → D)` and conversely the component functions assemble into a function from the coproduct type to the product type. -/
example {A B C D : Type} : ((A ⊕ B → C × D) → (A → C) × (B → C) × (A → D) × (B → D)) × ((A → C) × (B → C) × (A → D) × (B → D) → (A ⊕ B → C × D)) := by
  sorry

/-!
## After the level

Next move on to Disjunction World to study the logical operation that is analogous to coproduct types.
-/

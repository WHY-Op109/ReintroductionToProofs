import Game.Levels.EquivalenceWorld.L02_CoproductSymmetry

/-!
# EquivalenceWorld, level 3: Swapping Inputs

Function types are *not* symmetric: when `A` is non-empty, the types `Empty → A` and `A → Empty` are not equivalent.

However in the case of functions with multiple variables, the input variables can be exchanged.

In this level, you will show that the types `A → B → C` and `B → A → C` are equivalent.
-/

open ReintroductionToProofs

/-- For any types `A`, `B`, and `C`, the function types `A → B → C` and `B → A → C` are equivalent. -/
example {A B C : Type} : (A → B → C) ≃ (B → A → C) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Type `constructor` to split the goal up into the four proof obligations.
-/

/-!
## After the level

In the next level, we will establish another equivalence involving function types.
-/

import Game.Levels.ConjunctionWorld.L09_UniversalProperty

/-!
# ConjunctionWorld, level 10: Boss Level

For the Boss Level of Conjunction World, the task is to prove a complicated implication.

After introducing all of the allowed hypotheses, you may find it helpful to prove that some intermediate propositions are true using the `have` tactic.

Good luck!
-/

/-- If `P`, `R → S ∧ T`, `U → P → R`, `(U → Y) → Z`, `W ∧ T ∧ V → X ∧ Y`, and `S → V ∧ W` are true, then `Z` is true. -/
example {P Q R S T U V W X Y Z : Prop} : P → (R → S ∧ T) → (U → P → R) → ((U → Y) → Z) → (W ∧ T ∧ V → X ∧ Y) → (S → V ∧ W) → Z := by
  sorry

/-!
## After the level

Next move on to Coproduct World to learn about another type forming operation, which is in some sense &ldquo;dual&rdquo; to product types.
-/

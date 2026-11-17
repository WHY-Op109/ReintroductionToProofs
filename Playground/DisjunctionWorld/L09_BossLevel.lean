import Game.Levels.DisjunctionWorld.L08_MoreDistributivity

/-!
# DisjunctionWorld, level 9: Disjunction Boss Level

We've now reached the Boss Level in the Disjunction World.

This level illustrates that proofs by cases can be somewhat delicate.

Have fun!
-/

/-- If `T ∨ U → V ∧ Y` and `Q → P → T` and `Y → Q → W` and
`(V ∧ W) ∨ (X ∧ Y) → Z` and `(R → S → U) ∧ (V → R → X)` then  `P ∧ (Q ∨ R) ∧ S` implies `Z`. -/
example {P Q R S T U V W X Y Z : Prop} : (T ∨ U → V ∧ Y) → (Q → P → T) → (Y → Q → W) →
((V ∧ W) ∨ (X ∧ Y) → Z) → (R → S → U) ∧ (V → R → X) →  P ∧ (Q ∨ R) ∧ S →
Z := by
  sorry

/-!
## After the level

The next topic in our study of propositional logic is *negation*, which is used to assert that a proposition is false rather than true. But to help us understand it, move on to Empty World to learn about the empty type.
-/

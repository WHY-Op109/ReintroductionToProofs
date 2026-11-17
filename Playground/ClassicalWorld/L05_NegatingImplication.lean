import Game.Levels.ClassicalWorld.L04_NegatingConjunction

/-!
# ClassicalWorld, level 5: Negating Implication

In Negation World, we proved that for any propositions `P` and `Q`:

`P ∧ ¬ Q → ¬ (P → Q)`.

Our aim in this level is to prove the converse implication using classical reasoning.

Good luck!
-/

section

open Classical

/-- In classical logic, for any propositions `P` and `Q`, `¬ (P → Q)` implies `P ∧ ¬ Q`. -/
example {P Q : Prop} : ¬ (P → Q) → P ∧ ¬ Q := by
  sorry

end

/-!
## After the level

As an extra challenge, can you solve this level by appealing to the law of excluded middle only once? Alternatively, move on to the Boss Level of Classical World.
-/

import Game.Levels.QuantifierWorld.L09_NegatingUniversality

/-!
# QuantifierWorld, level 10: Boss Level

We have just proven an implication

`(∃ x : A, ¬ (P x)) → ¬ (∀ x : A, P x)`.

Use classical logic to prove the converse implication.

Good luck!
-/

open Classical

/-- Given a family of propositions `P : A → Prop`, using classical logic, `¬ (∀ x : A, P x)` implies `∃ x : A, ¬ (P x)`.  -/
example {A : Type} (P : A → Prop) : ¬ (∀ x : A, P x) → (∃ x : A, ¬ (P x)) := by
  sorry

/-!
## After the level

Move on to Advanced Function World to use quantifiers to study important properties of functions.
-/

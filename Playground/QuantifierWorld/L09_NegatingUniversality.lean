import Game.Levels.QuantifierWorld.L08_NegatingExistence

/-!
# QuantifierWorld, level 9: Negating Universality

How would you disprove a statement of the form

`∀ x : A, P x`?

To do this, it would suffice to find a single `a : A` so that `P a` is not true.

That is, it would suffice to prove

`∃ x : A, ¬ (P x)`.

In this level we will prove `∃ x : A, ¬ (P x)` implies
`¬ (∀ x : A, P x)`.
-/

/-- Given a family of propositions `P : A → Prop`,  `∃ x : A, ¬ (P x)` implies `¬ (∀ x : A, P x)` -/
example {A : Type} (P : A → Prop) : (∃ x : A, ¬ (P x)) → ¬ (∀ x : A, P x) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal is still an implication, so try another `intro`.

* Hint (hidden in the game): To apply the hypothesis `{na}` it would help to have a specific element of `A` to apply it to. Can you see where this might come from?
-/

/-!
## After the level

The converse implication is classical but not constructive as you will show in the Boss Level.
-/

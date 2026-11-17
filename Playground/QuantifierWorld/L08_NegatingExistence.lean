import Game.Levels.QuantifierWorld.L07_CommutingQuantifiers

/-!
# QuantifierWorld, level 8: Negating Existence

How would you disprove a statement of the form

`∃ x : A, P x`?

To do this, it is necessary to show that for *every* `a : A`, `P a` is not true.

That is, it is necessary to prove

`∀ x : A, ¬ (P x)`.

In this level we will prove `∀ x : A, ¬ (P x)` implies
`¬ (∃ x : A, P x)` and conversely.
-/

/-- Given a family of propositions `P : A → Prop`,  `∀ x : A, ¬ (P x)` is logically equivalent to `¬ (∃ x : A, P x)` -/
example {A : Type} (P : A → Prop) : (∀ x : A, ¬ (P x)) ↔ ¬ (∃ x : A, P x) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Recall the meaning of `↔`. What tactic breaks this goal into its components?

* Hint (hidden in the game): How can you use the hypothesis `{ne}`?

* Hint (hidden in the game): There are various ways to use `{na}` and `{npa}` to get a contradiction.

* Hint (hidden in the game): The goal is still an implication, so try another `intro`.

* Hint (hidden in the game): The hypothesis `{ne}` is a proof that `(∃ x, P x) → False`. So try `apply {ne}`.
-/

/-!
## After the level

In the next level, we will learn about negating universal quantifiers.
-/

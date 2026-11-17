import Game.Levels.NegationWorld.L08_NegatingDisjunction

/-!
# NegationWorld, level 9: Negating Conjunction

In this level, we will study the proposition `¬ (P ∧ Q)`.

How would we disprove the implication `P ∧ Q`?

What does it mean for `P ∧ Q` to be false?

On the one hand, it suffices for just `P` to be false.

On the other hand, it suffices for just `Q` to be false.

That is, if either `P` or `Q` is false, then `P ∧ Q` is false.

In this level, we will prove that `¬ P ∨ ¬ Q` implies `¬ (P ∧ Q)`.
-/

/-- For any propositions `P` and `Q`, if `P` is false or `Q` is false then `P ∧ Q` is false. -/
example {P Q : Prop} : ¬ P ∨ ¬ Q → ¬ (P ∧ Q) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What proof technique is available when you have a hypothesis like `{hyp}`?

* Hint (hidden in the game): What is the logical structure of the goal?

* Hint (hidden in the game): What can we prove with the hypothesis `{pq}`?

* Hint (hidden in the game): How can we apply the hypothesis `{np}`?

* Hint (hidden in the game): What is the logical structure of the goal?

* Hint (hidden in the game): What can we prove with the hypothesis `{pq}`?

* Hint (hidden in the game): How can we apply the hypothesis `{nq}`?
-/

/-!
## After the level

The converse implication is more subtle because if `P ∧ Q` is false we don't know which of `P` or `Q` is false. This will be addressed in Classical World.
-/

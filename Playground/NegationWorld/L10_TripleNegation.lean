import Game.Levels.NegationWorld.L09_NegatingConjunction

/-!
# NegationWorld, level 10: Triple Negation

This level contains another tautology whose proof you have seen before.

We will show that for any proposition `P`, if `P` is not not false, then `P` is false.

That is, we will prove `¬ ¬ ¬ P → ¬ P`.

In fact, for any proposition `P`, its negation `¬ P` and its triple negation `¬ ¬ ¬ P` are logically equivalent.

So we will prove this too.
-/

/-- For any proposition `P`, `¬ P` is logically equivalent to `¬ ¬ ¬ P`. -/
example {P : Prop} : ¬ P ↔ ¬ ¬ ¬ P := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Does this goal seem familiar? If not, it's okay to just follow your nose and let the logical structure guide you.

* Hint (hidden in the game): What is the logical form of the goal?

* Hint (hidden in the game): What can you do with hypothesis `{nnnp}`?

* Hint (hidden in the game): What is the logical form of the goal?

* Hint (hidden in the game): How can you use `{p}` and `{np}` to get a contradiction?
-/

/-!
## After the level

Does either proof in this logical equivalence seem familiar? Do they both seem familar?
-/

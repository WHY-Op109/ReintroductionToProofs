import Game.Levels.NegationWorld.L07_NegatingImplication

/-!
# NegationWorld, level 8: Negating Disjunction

In this level, we will study the proposition `¬ (P ∨ Q)`.

How would we disprove the implication `P ∨ Q`?

What does it mean for `P ∨ Q` to be false?

Recall, if `P` is true, then we can prove `P ∨ Q`. Similarly, if `Q` is true, we can prove `P ∨ Q`.

So if `P ∨ Q` is false, then both `P` and `Q` must be false.

In this level, we will show that `¬ (P ∨ Q)` is logically equivalent to `¬ P ∧ ¬ Q`.

If you have forgotten the meaning of logical equivalence, denoted `↔`, you can look it up in the library.
-/

/-- For any propositions `P` and `Q`, the propositions `¬ (P ∨ Q)` and `¬ P ∧ ¬ Q` are logically equivalent. -/
example {P Q : Prop} : ¬ (P ∨ Q) ↔ ¬ P ∧ ¬ Q := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Here the `↔` is the outermost logical connective. If you've forgotten what this means, you can look it up in the library.

* Hint (hidden in the game): Here the `∧` is the outermost logical connective. How do you prove conjunctions?

* Hint (hidden in the game): What can you do with the hypothesis `{nor}`?

* Hint (hidden in the game): Look at the theorems about `Or` if you have forgotten how to tell Lean about the relationship between `P` and `P ∨ Q`.

* Hint (hidden in the game): What can you do with the hypothesis `{nor}`?

* Hint (hidden in the game): Look at the theorems about `Or` if you have forgotten how to tell Lean about the relationship between `P` and `P ∨ Q`.

* Hint (hidden in the game): What proofs can you extract from the hypothesis `{andn}`?
-/

/-!
## After the level

Have another look at Level 5 of Disjunction World, discussing the universal property of disjunction. How are these statements related?
-/

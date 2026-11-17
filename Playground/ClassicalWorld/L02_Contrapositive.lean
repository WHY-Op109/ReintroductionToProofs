import Game.Levels.ClassicalWorld.L01_ByContradiction

/-!
# ClassicalWorld, level 2: Contrapositive

We have seen that the implication `P → Q` implies the implication `¬ Q → ¬ P`.

The implication `¬ Q → ¬ P` is called the *contrapositive* of `P → Q`.

In classical logic, these two statements are logically equivalent.

That means, arguing classically, we can prove that `¬ Q → ¬ P` implies `P → Q`.

Can you figure out how to prove this?
-/

section

open Classical

/-- In classical logic, `¬ Q → ¬ P` implies `P → Q`. -/
example {P Q : Prop} : (¬ Q → ¬ P) → (P → Q) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): Now that you are stuck, it is a good time to try classical reasoning. Try `apply byContradiction` and see how this transforms the goal.

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): Think about where the contradiction will ultimately arise from.

* Hint (hidden in the game): What can you prove using `{i}` and `{nq}`? Use the tactic `have` to add this to your context.
-/

end

/-!
## After the level

Combined with what we know already, we have established a logical equivalence between the implications `P → Q` and `¬ Q → ¬ P` in classical logic.
-/

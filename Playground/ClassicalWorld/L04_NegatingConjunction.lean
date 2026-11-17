import Game.Levels.ClassicalWorld.L03_ExcludedMiddle

/-!
# ClassicalWorld, level 4: Negating Conjunction

We have seen that `¬ P ∨ ¬ Q` implies `¬ (P ∧ Q)`.

But we were not able to prove constructively that `¬ (P ∧ Q)` implies `¬ P ∨ ¬ Q`, since we cannot tell whether `P` or `Q` is the false proposition.

However, we can prove this using classical logic.

Recall that in classical logic, we may assume the *law of excluded middle*, i.e., that `P ∨ ¬ P` is true for any proposition.

In particular, in the middle of your proof, you can type `have := em P` to introduce `P ∨ ¬ P` as a hypothesis.

Can you use this to prove the desired implication?
-/

section

open Classical

/-- In classical logic, `¬ (P ∧ Q)` implies `¬ P ∨ ¬ Q`. -/
example {P Q : Prop} : ¬ (P ∧ Q) → ¬ P ∨ ¬ Q := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): Type `have lemP : P ∨ ¬ P := em P` or `have lemP := em P` to appeal to the law of excluded middle for `P`. Alternatively, you can appeal to the law of excluded middle for `Q` or for any other proposition.

* Hint (hidden in the game): Now might be a good time to case split on the hypothesis `{lem}`.

* Hint (hidden in the game): Because  `{q} : Q`, it is unlikely that you will be able to prove `¬ Q`. So instead try to prove `¬ P`. You can focus on this goal by using the tactic `left`.

* Hint (hidden in the game): Now might be a good time to case split on the hypothesis `{lem}`.

* Hint (hidden in the game): Because  `{p} : P`, it is unlikely that you will be able to prove `¬ P`. So instead try to prove `¬ Q`. You can focus on this goal by using the tactic `right`.

* Hint (hidden in the game): What can you prove with `{p}` and `{nq}`?

* Hint (hidden in the game): Try `have pq : P ∧ Q := ⟨{p} , {nq}⟩` or try `apply {npq}`.
-/

end

/-!
## After the level

Combined with what we know already, we have established a logical equivalence between  `¬ (P ∧ Q)` and `¬ P ∧ ¬ Q` in classical logic.
-/

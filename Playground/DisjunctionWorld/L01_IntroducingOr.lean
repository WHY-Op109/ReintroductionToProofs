import Game.Levels.ConjunctionWorld

import Game.Levels.CoproductWorld

/-!
# DisjunctionWorld, level 1: Introducing Or

To prove a disjunction `P ∨ Q` it suffices to supply a proof of either `P` or of `Q`.

Thus under the hypothesis that `P` and `Q` are both true, there are two ways to prove `P ∨ Q`: one using `p : P` and one using `q : Q`.

Note `exact p` or `exact q` won't work as these are proofs of different propositions, namely the proposition `P` or the proposition `Q`.

To give a proof you have two choices: to reduce to the case of proving the left proposition or to reduce to the case of proving the right proposition.

Type `left` to tell Lean you'd like to prove the left proposition or type `right` to tell Lean you'd like to prove the right proposition.
-/

/-- There are two ways to prove `P ∨ Q` from the given hypotheses. Can you find them both?-/
example {P Q : Prop} (p : P) (q : Q) : P ∨ Q := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the goal now?

* Hint (hidden in the game): What is the goal now?
-/

/-!
## After the level

If this is your first time solving this level, delete your code and prove the same theorem another way. Alternatively, you can prove `P ∨ Q` by applying either of the implications `Or.inl : P → P ∨ Q` and `Or.inr : Q → P ∨ Q` that are now in the library.
-/

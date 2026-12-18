import Game.Levels.ConjunctionWorld.L01_IntroducingAnd

/-!
# ConjunctionWorld, level 2: Using And

A hypothesis `h : P ∧ Q` provides explicit proofs of both `P` and `Q` which are denoted in Lean by `h.1 : P` and `h.2 : Q`.

Collectively, this expresses the pair of elimination rules for the logical operation of conjunction.
-/

/-- If `P ∧ Q` is true then `P ∧ Q` is true. -/
example {P Q : Prop} (h : P ∧ Q) : P ∧ Q := And.intro h.1 h.2

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint: This can be solved in two ways. Can you find them both?

* Hint (hidden in the game): Now the goal is just to prove `P`. Type `exact {h}.1` to supply this proof.

* Hint (hidden in the game): Now Lean reminds you of the other goal, which is to prove `Q`. Type `exact {h}.2` to supply this proof.
-/

/-!
## After the level

If this is your first time solving this level, delete your proof, and try to find another solution.
-/

import Game.Levels.ConjunctionWorld.L02_UsingAnd

/-!
# ConjunctionWorld, level 3: Symmetry

If `P ∧ Q` is true, then `Q ∧ P` is too.

In other words, `P ∧ Q` implies `Q ∧ P`, as is expressed by the proposition `P ∧ Q → Q ∧ P` which is implicitly parenthesized as `(P ∧ Q) → (Q ∧ P)`.

In a compound proposition such as `P ∧ Q → Q ∧ P`, formed by iteratively applying logical connectives, the outermost logical connective (the one applied last in forming the proposition) often determines the overall proof strategy.

Can you prove this?
-/

/-- `P ∧ Q` implies `Q ∧ P`. -/
example {P Q : Prop} : P ∧ Q → Q ∧ P := fun p ↦ And.intro p.2 p.1

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Start by identifying the outermost logical connective and use the tactic corresponding to its introduction rule.

* Hint (hidden in the game): Note the goal window in the interactive theorem prover keeps track of exactly what proposition you are trying to prove.

* Hint (hidden in the game): Note the goal window in the interactive theorem prover keeps track of exactly what proposition you are trying to prove.
-/

/-!
## After the level

The proof you have just constructed is now recorded as a theorem called `And.symm` in the library to the right.

In fact `P ∧ Q` is true if and only if `Q ∧ P` is true, as we will now demonstrate.
-/

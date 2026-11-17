import Game.Levels.DisjunctionWorld.L03_UsingOr

/-!
# DisjunctionWorld, level 4: Symmetry

We can improve our understanding of the symmetry of disjunction as follows.

For propositions `P` and `Q`, `P ∨ Q` is true if and only if `Q ∨ P` is true.

To prove this you might find it useful to apply the theorem `Or.symm` proven in the previous level. It is now in your library.
-/

/-- `P ∨ Q` is true if and only if `Q ∨ P` is true. -/
example {P Q : Prop} : P ∨ Q ↔ Q ∨ P := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): The goal is an implication you've already proven. You can use `exact` together with the name of that result, to solve this goal in one line. Alternatively, you can just prove it again.

* Hint (hidden in the game): The goal is an implication you've already proven. You can use `exact` together with the name of that result, to solve this goal in one line. Alternatively, you can just prove it again.
-/

/-!
## After the level

Did you give the same proof twice? If so, why does this make sense? If not, could you have done this? If your proof does not make use of the name `Or.symm` that Lean has assigned to the proof given in the previous level, try typing `exact Or.symm` at an appropriate place in your proof.
-/

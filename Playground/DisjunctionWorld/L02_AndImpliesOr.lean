import Game.Levels.DisjunctionWorld.L01_IntroducingOr

-- /--

-- For propositions `P` and `Q`, `Or.byAnd` is a proof that `P ∧ Q → Q ∨ P`.

-- -/

-- TheoremDoc Or.byAnd as "byAnd" in "Or"

/-!
# DisjunctionWorld, level 2: And Implies Or

The proposition `P ∧ Q` is *stronger* than the proposition `P ∨ Q` because `P ∧ Q → P ∨ Q` is true in general, but the implication `P ∨ Q → P ∧ Q` does not necessarily hold.

Note the implication `P ∧ Q → P ∨ Q` holds because the mathematical or is *inclusive*, meaning that if `P` and `Q` are both true, then `P ∨ Q` is true, and in fact can be proven in two different ways.
-/

/-- `P ∧ Q` implies `P ∨ Q`. -/
example {P Q : Prop} : P ∧ Q → P ∨ Q := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): How can we convert `{h}` into a proof of the goal?

* Hint (hidden in the game): Recall that if `{h} : {P} ∧ {Q}` then `{h}.1 : {P}` and `{h}.2 : {Q}`.

* Hint (hidden in the game): How can we convert `{h}` into a proof of the goal?

* Hint (hidden in the game): Recall that if `{h} : {P} ∧ {Q}` then `{h}.1 : {P}` and `{h}.2 : {Q}`.
-/

/-!
## After the level

If this is your first time solving this level, delete your code and prove the same theorem another way.
-/

-- NewTheorem Or.byAnd

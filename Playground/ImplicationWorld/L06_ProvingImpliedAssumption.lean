import Game.Levels.ImplicationWorld.L05_ProvingImplication

/-!
# ImplicationWorld, level 6: Proving Implied Assumption

To prove an implication `S → T` one needs to give a construction of a proof of `T` from a proof of `S`. As we will see in the following example, it is not necessary to actually *use* the assumption that `S` is true after introducing it.

In this level we will consider two propositions `P` and `Q` and assume that the proposition `P` is true.

It follows that `Q → P` is true, no matter whether `Q` is true or false. Can you prove this?
-/

/-- If `P` is true, then for any proposition `Q`, `Q → P` is always true. -/
example {P Q : Prop} (p : P) : Q → P := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): To prove an implication, which in this case has the form `{Q} → {P}`, type `intro q` to introduce an assumption `q : {Q}` and update the goal to `{P}`.

* Hint (hidden in the game): Now the goal is to prove `{P}` using *any* of our given hypotheses. Which tactic can be used to supply this proof?
-/

/-!
## After the level

The proof of an implication constructs a function which converts a proof of the first proposition into a proof of the second. Try solving this level again by typing `exact fun _ ↦ p
`, using `\mapsto` to type the `↦` symbol.
-/

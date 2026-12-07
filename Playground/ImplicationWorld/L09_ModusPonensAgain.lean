import Game.Levels.ImplicationWorld.L08_Transitivity

/-!
# ImplicationWorld, level 9: Modus Ponens Again

Modus ponens tells us that under hypotheses `p : P` and `h : P → Q` then `Q` is true.

The proof is given by `h p : Q`, thought of as the result of applying the proof `h` of the implication `P → Q` to the proof `p` of `P`.

Can you see why the following theorem is another form of modus ponens?
-/

/-- If `P` is true, then if `P → Q` is true, then `Q` is true. -/
example {P Q : Prop} : P → (P → Q) → Q := fun p f ↦ f p

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): When in doubt, start the proof of an implication with the `intro` tactic.

* Hint (hidden in the game): When in doubt, start the proof of an implication with the `intro` tactic.

* Hint (hidden in the game): You can use `apply {h}` or conclude with `exact {h} {p}`. Can you understand the meaning of both proofs?
-/

/-!
## After the level

Now we are ready for the Boss Level!
-/

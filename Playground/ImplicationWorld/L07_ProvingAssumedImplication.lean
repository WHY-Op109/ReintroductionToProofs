import Game.Levels.ImplicationWorld.L06_ProvingImpliedAssumption

/-!
# ImplicationWorld, level 7: Proving Assumed Implication

There are two ways to prove that `P → Q` under the assumption given below. Can you find them both?

To delete a proof (or proof attempt) and start over, you might find it helpful to click on the button labelled `</>` in the upper right hand corner to enter `editor mode`. Then delete all the lines of your first proof (or proof attempt). Clicking on `>_` takes you back to `typewriter mode`.

You can also delete a proof attempt in line by line in `typewriter mode` using the `retry` button to the right of that line.
-/

/-- If `P → Q` is true, then `P → Q` is true. -/
example {P Q : Prop} (h : P → Q) : P → Q := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Which tactics can be used to prove `{P} → {Q}` with our given assumptions?

* Hint (hidden in the game): Now the goal is to prove `{Q}` using the hypotheses `{h} : {P} → {Q}` and `{p} : {P}`. Is this a problem we have seen before?
-/

/-!
## After the level

The lesson of this level is to pay attention to the big picture, namely what exactly you are being asked to prove under what hypotheses.
-/

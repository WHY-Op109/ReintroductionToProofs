import Game.Levels.FunctionWorld

/-!
# ImplicationWorld, level 1: By Assumption

We warm up by revisiting our first mathematical theorem, proven already in Type World.

This theorem concerns an arbitrary proposition `P` which can be any well-formed mathematical statement.

The hypothesis `p : P`  can be thought of as providing a *proof* `p` that the proposition `P` is true. Our objective is to conclude that `P` is true, given this hypothesis.

This is true by assumption, and you can type `assumption` to tell Lean this.

But it is a bit more precise to tell Lean this is true by the assumption `p` which can be done by typing `exact p`.

If it is helpful to review the `assumption` and `exact` tactics, you can read more about them in the tactic library on the upper right.
-/

/-- If the proposition `P` is true, then `P` is true.-/
example {P : Prop} (p : P) : P := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): To use the hypothesis `{p}` to reach this conclusion type `exact {p}`.
-/

/-!
## After the level

You can click on `Retry` to attempt a different proof.
-/

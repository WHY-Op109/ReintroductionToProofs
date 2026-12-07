import Game.Levels.ImplicationWorld.L04_ComposingImplication

/-!
# ImplicationWorld, level 5: Proving Implication

To prove an implication `P → Q` one needs to give a construction of a proof of `Q` from a hypothesized proof of `P`.

In particular, to prove that `P → Q` it suffices to assume that we have a proof `p : P` &mdash; even if `P` is false and such a proof does not exist &mdash; in which case the new goal is to find a proof of `Q`.

When the goal has the form `P → Q`, type `intro p` to introduce an assumption `p : P` and update the goal to proving `Q` &mdash; asking for a proof that `Q` is true under the assumption that `P` is true.  It is also possible to type simply `intro` in which case Lean will automatically generate a name for the proof of `P`.

In this level, we will see that for any proposition `P`, `P → P` is true. Indeed, this is the case even if `P` itself is false!
-/

/-- For any proposition `P`, `P` implies `P` is true. -/
example {P : Prop} : P → P := by
  intro p
  exact p

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): When the goal has the form `{P} → {P}`, type `intro p` to introduce an assumption `p : {P}` and update the goal to `{P}`.

* Hint (hidden in the game): Now the goal is to prove `{P}` assuming `{p} : {P}`. Which tactic can be used to supply this proof?
-/

/-!
## After the level

Let us now explore other implications that are provable with this strategy.
-/

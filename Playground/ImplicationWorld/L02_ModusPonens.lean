import Game.Levels.ImplicationWorld.L01_ByAssumption

/-!
# ImplicationWorld, level 2: Modus Ponens

Now we are in the setting of two proposition variables `P` and `Q` with two hypotheses. The first assumption provides a proof `p` that the proposition `P` is true. The second provides a proof `h` that the implication `P → Q` is true.

It follows from both of these facts that `Q` is also true and we can construct a proof by applying the hypothesis `h` to the proof `p`.

This line of reasoning has the Latin name *modus ponens*.
-/

/-- If `P` is true and `P → Q` is true, then `Q` is true. -/
example {P Q : Prop} (p : P) (h : P → Q) : Q := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint: The hypothesis `{h}` can be used to convert a proof of `{P}` into a proof of `{Q}`. This can be thought of as a step that reduces the problem of proving `{Q}` to the problem of proving `{P}`. To apply this hypothesis type `apply {h}`.

* Hint: Now your goal is a proof of `{P}`. Can you figure out how to finish the proof? If you need a reminder, click the button `Show more help!`

* Hint (hidden in the game): Type `exact {p}` to tell Lean that `{p}` is a proof of `{P}`.
-/

/-!
## After the level

Does this proof of modus ponens feel familiar?
-/

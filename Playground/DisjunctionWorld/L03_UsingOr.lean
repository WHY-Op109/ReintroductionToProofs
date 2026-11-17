import Game.Levels.DisjunctionWorld.L02_AndImpliesOr

/-!
# DisjunctionWorld, level 3: Using Or

Given a hypothesis `h : P ∨ Q`, we know that *either* `P` or `Q` is true (or possibly both are true).

But we don't know *which* of `P` or `Q` is true.

If we want to use a hypothesis like this to prove some other proposition `R` is true we need proofs that cover either of the two cases: that is, we need to show that `P` implies `R` (whether or not `Q` is true) and also that `Q` implies `R` (whether or not `P` is true).

If we have an assumption of the form `h : P ∨ Q`, then type `cases h` to ask Lean to consider both cases: the first being that `P` is true and the second being that `Q` is true.

There is another tactic, similar to `cases`, which allows you to give explicit names for the hypotheses assumed in each case.

When given a hypothesis `h : P ∨ Q`, then `rcases h with p | q` can be used in place of `cases h` to give hypotheses `p : P` in the first case and `q : Q` in the second. (Here you can choose any variable names for `p` and `q`.)

This proof strategy should be reminiscent of a definition by cases of a function mapping out of a coproduct type `A ⊕ B`. Recall the same tactics may be used for that sort of construction.

In this level, use the strategy of arguing by cases to prove that or is symmetric, that is that `P ∨ Q` implies `Q ∨ P`.
-/

example {P Q : Prop} : P ∨ Q → Q ∨ P := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): After introducing the hypothesis `{h} : {P} ∨ {Q}`, type `cases h` to ask Lean to consider both cases: the first being that `P` is true and the second being that `Q` is true.

* Hint: Note now that Lean provides two goals, both of which are to prove that `{Q} ∨ {P}` is true, under two different hypotheses. Your first task is to prove the theorem in the first case.

* Hint (hidden in the game): Recall `Or.inl` and `Or.inr` refer to the left and right propositions in a disjunction `S ∨ T`.

* Hint (hidden in the game): You can solve the goal by explicitly referring to the named hypothesis that Lean supplied or by typing `assumption` to indicate that the goal matches an assumption.

* Hint: Note now that you've completed the proof in the first case, Lean expects you to provide a proof in the second case.

* Hint (hidden in the game): You can solve the goal by explicitly referring to the named hypothesis that Lean supplied or by typing `assumption` to indicate that the goal matches an assumption.
-/

/-!
## After the level

This proves the symmetry of disjunction. Practice using both the `cases` and `rcases` tactics to get used to them.
-/

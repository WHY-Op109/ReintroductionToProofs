import Game.Levels.NegationWorld

import Game.Levels.EqualityWorld

/-!
# BooleanWorld, level 1: Negation

Recall the type `Bool` of booleans has two elements denoted `false : Bool` and `true : Bool`.

In this level, our aim is to define a function `Bool → Bool` that encodes the logical operation of negation, i.e., sends `false` to `true` and `true` to `false`.

You can start to define this function in the usual way, by typing `intro b`. Lean will then update the goal to ask you to supply an element of type `Bool`. But which element should you pick?

The correct answer depends on whether `b` is `false` or `true`. The type of Booleans is an example of an *inductive type*, which is
similar to a coproduct type, and thus you can type `cases b` to split into the two possible cases.

Note the first case provided by Lean is the case of `false` while the second case is the case of `true`.

Unfortunately, it is difficult to see which case is which in typewriter mode. Try toggling to editor mode and perhaps add a few blank lines at the bottom to see if you can see what case you are in.

Alternatively, if you prefer to stay in typewriter mode, you can avoid the `cases` tactic and define the entire function at once in one line.

After `intro b`, try typing `match b with | false => exact ? | true => exact ?` where each `?` should be replaced by the appropriate element of `Bool`.

Note this level comes with two pre-defined goals: the first is to define the negation function `Bool → Bool` and the second is to check that your definition is correct by calculating the values of the function you defined on the booleans `true` and `false`.
-/

/-- The negation function `not : Bool → Bool` sends the boolean `false` to `true` and `true` to `false`. -/
example :
  ∃ f : Bool → Bool, f true = false ∧ f false = true := by
  -- This first step sets up the goals, as in the game.
  refine let f := ?f; ⟨f, ?eq⟩
  all_goals sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint: Your first objective is to define the negation function.

* Hint: Now you are asked to check that the function `f : Bool → Bool` that you just defined actually *is* the negation function. Specifically, you are asked to check that `f true = false ∧ f false = true`.
-/

/-!
## After the level

Lean has a built in name `not` for this function. It is now in your library.
-/

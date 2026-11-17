import Game.Levels.BooleanWorld.L02_DoubleNegation

/-!
# BooleanWorld, level 3: Conjunction

We have seen that the logical operation of negation can be encoded as a function `not : Bool → Bool`.

We can similarly define a function `Bool → Bool → Bool` that encodes the logical operation of conjunction.

Again, this level comes with two pre-defined goals: the first is to define the conjunction function `Bool → Bool → Bool` and the second is to check that your definition is correct by calculating the values of the function you defined on explicit pairs of booleans.
-/

/-- There is a function `and : Bool → Bool → Bool` that captures the logical operation of conjunction. -/
example :
    ∃ f: Bool → Bool → Bool,
    f true true = true ∧
    f false true = false ∧
    f true false = false ∧
    f false false = false := by
  -- This first step sets up the goals, as in the game.
  refine let f := ?f; ⟨f, ?eq⟩
  all_goals sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): If you are using typewriter mode, try `cases h : {x}` to add hypotheses `h : {x} = false` and `h : {x} = true` that clarify which case you are in. Similarly, try `cases k : {y}` whenever you are ready to consider cases on the second boolean variable. Alternatively, you can define the function on one line with `match {x} , {y} with | ? , ? => exact ? | ? , ? => exact ? | ? , ? => exact ? | ? , ? => exact ?` replacing each `?` with appropriate boolean elements.

* Hint: Now you are asked to check that the function `f : Bool → Bool → Bool` that you just defined actually *is* the conjunction function. Specifically, you are asked to check that `f true true = true ∧ f false true = false ∧ f true false = false ∧ f false false = false`.
-/

/-!
## After the level

Was it necessary to consider all four cases of two boolean elements or can you define
this function by considering fewer cases? If using the tactic `match`, try replacing one of the input booleans with `_` to indicate that the value does not matter. The function `and` is now in your library.
-/

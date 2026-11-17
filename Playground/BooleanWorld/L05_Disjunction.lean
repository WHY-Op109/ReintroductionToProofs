import Game.Levels.BooleanWorld.L04_ConjunctionSymmetry

/-!
# BooleanWorld, level 5: Disjunction

We have seen that the logical operation of negation can be encoded as a function `not : Bool → Bool`.

We have also defined a function `and : Bool → Bool → Bool` that encodes the logical operation of conjunction.

In this level, we will define a function `Bool → Bool → Bool` that encodes the logical operation of disjunction.

Again, this level comes with two pre-defined goals: the first is to define the disjunction function `Bool → Bool → Bool` and the second is to check that your definition is correct by calculating the values of the function you defined on explicit pairs of booleans.
-/

/-- There is a function `or : Bool → Bool → Bool` that captures the logical operation of disjunction. -/
example :
    ∃ f: Bool → Bool → Bool,
    f true true = true ∧
    f false true = true ∧
    f true false = true ∧
    f false false = false := by
  -- This first step sets up the goals, as in the game.
  refine let f := ?f; ⟨f, ?eq⟩
  all_goals sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Recall `cases h : {x}` and `cases k :
  cases {y}` may make it clearer which cases are which.
-/

/-!
## After the level

Was it necessary to consider all four cases of two boolean elements or can you define this function by considering fewer cases? The function `or` is now in your library.
-/

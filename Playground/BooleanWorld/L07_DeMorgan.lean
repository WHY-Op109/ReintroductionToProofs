import Game.Levels.BooleanWorld.L06_DisjunctionSymmetry

/-!
# BooleanWorld, level 7: DeMorgan

The DeMorgan laws for booleans take the form of equalities

`not (and x y) = or (not x) (not y)` and

`not (or x y) = and (not x) (not y)`

for all booleans `x y : Bool`.

In Lean's alternate notation the first equality is

`!(x && y) = !x || !y`

while the second equality is

`!(x || y) = !x && !y`.

The objective of this level is to prove these equalities.
-/

/-- The DeMorgan equalities relate the operations of conjunction, disjunction, and negation on booleans. -/
example (x y : Bool) : (not (and x y) = or (not x) (not y)) ∧ (not (or x y) = and (not x) (not y)) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): Recall `cases h : x` and `cases k :
  cases y` may make it clearer which cases are which.
-/

/-!
## After the level

Can you figure out how you would encode other logical equivalences involving proposition variables as equalities involving booleans?
-/

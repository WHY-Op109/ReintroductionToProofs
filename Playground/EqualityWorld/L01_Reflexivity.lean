import Game.Levels.EmptyWorld

import Game.Levels.ImplicationWorld

/-!
# EqualityWorld, level 1: Reflexivity

Let `A` be a type with an element `a : A`. Then the proposition `a = a` is always true
because there is a proof `rfl : a = a` witnessing the *reflexivity* of equality.

In Lean, `rfl` is a name for an element of the type `a = a`. So to produce a proof of `a = a`, you
can type `exact rfl`. As a shorthand, Lean also defines a tactic called `rfl` that is shorthand for
`exact rfl`. So you can solve the goal by typing simply `rfl`.
-/

/-- For any element `a : A`, `a = a` is true by reflexivity.-/
example {A : Type} {a : A} : a = a := by
  sorry

/-!
## After the level

In summary, a basic axiom of equality is *reflexivity*:
for any `a : A`, `a = a` is always true.
-/

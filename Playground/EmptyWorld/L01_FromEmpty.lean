import Game.Levels.CoproductWorld

/-!
# EmptyWorld, level 1: From Empty

The type `Empty` has no elements &mdash; or, more precisely, the type `Empty` has no introduction rules.

Consequently, for any other type `A`, there is always a function `Empty → A`.

The task in this level is to define it.
-/

/-- For any type `A`, there is a function `Empty → A` encoding the elimination rule of the empty type. -/
example {A : Type} : Empty → A := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal is a function type. What tactic can be used to define an element?

* Hint: Type `cases {p}` to ask Lean to consider all possible cases involving an element of the empty type. As there are no cases, this will complete the proof.
-/

/-!
## After the level

Lean has a built-in name `Empty.elim : Empty → A` for the function you have just defined. Thus `exact Empty.elim` will also solve this level. This function has been added to the library.
-/

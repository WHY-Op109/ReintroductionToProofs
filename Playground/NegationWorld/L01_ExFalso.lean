import Game.Levels.EmptyWorld

import Game.Levels.DisjunctionWorld

/-!
# NegationWorld, level 1: Ex Falso

The proposition `False` has no elements &mdash; there are no proofs of &ldquo;false.&rdquo;

Consequently, for any other proposition `P`, the implication `False → P` is true.

The task in this level is to prove this.

The proposition `False` is really just another name for the empty type `Empty`, so the constructions explored in Empty World can be used analogously to prove propositions involving `False`.
-/

/-- For any proposition `P`, the implication `False → P` is true. -/
example {P : Prop} : False → P := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal is an implication. What tactic can be used to start a proof?

* Hint (hidden in the game): Type `cases {p}` to ask Lean to consider all possible cases involving a proof of false. As there are no cases, this will complete the proof.
-/

/-!
## After the level

Lean has a built-in name `False.elim : False → P` for the theorem you have just proven. Thus `exact False.elim` will also solve this level. This theorem has been added to the library.
-/

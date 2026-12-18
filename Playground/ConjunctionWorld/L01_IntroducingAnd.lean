import Game.Levels.ImplicationWorld

import Game.Levels.ProductWorld

/-!
# ConjunctionWorld, level 1: Introducing And

To prove a conjunction `P ∧ Q` we need to supply a proof of both `P` and `Q`.

This expresses the introduction rule for the logical operation of conjunction.

Use the tactic `constructor` to ask Lean to break up the goal of proving `P ∧ Q` into two steps: first proving `P` and then proving `Q`.
-/

/-- If `P` is true and `Q` is true, then `P ∧ Q` is true. -/
example {P Q : Prop} (p : P) (q : Q) : P ∧ Q := And.intro p q

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Now the goal is just to prove `P`. Type `exact {p}` to supply this proof.

* Hint (hidden in the game): Now Lean reminds you of the other goal, which is to prove `Q`. Which tactic applies here?
-/

/-!
## After the level

Alternatively, you can type `exact ⟨p,q⟩` using `\<` and `\>` to type the angle brackets.
-/

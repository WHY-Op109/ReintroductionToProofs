import Game.Levels.ConjunctionWorld.L05_Associativity

/-!
# ConjunctionWorld, level 6: Compound Implication

Recall that implication is *NOT* associative: the propositions `(P → Q) → R` and `P → (Q → R)` are not logically equivalent.

The shorthand `P → Q → R` is an abbreviation for `P → (Q → R)`.

One reason that mathematical statements of the form `P → (Q → R)` are more prevalent is that this is implied by `P ∧ Q → R`, which is implicitly parenthesized as `(P ∧ Q) → R`.

Your task in this level is to prove this implication.
-/

/-- `P ∧ Q → R` implies `P → Q → R`. -/
theorem And.curry {P Q R : Prop} (h : P ∧ Q → R) : P → Q → R :=  fun p ↦ (fun q ↦ h ⟨p, q⟩)

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Can we apply our hypothesis yet or must we act on the goal first?

* Hint (hidden in the game): Can we apply our hypothesis yet or must we act on the goal first?

* Hint (hidden in the game): Can we apply our hypothesis now?

* Hint (hidden in the game): Now how do we prove a conjunction?
-/

/-!
## After the level

This proves the theorem `And.curry : (P ∧ Q → R) → (P → Q → R)`, which is now in your library. We will next establish the converse implication.
-/

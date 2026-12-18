import Game.Levels.ConjunctionWorld.L06_CompoundImplication

/-!
# ConjunctionWorld, level 7: More Compound Implication

In the previous level we proved that `P ∧ Q → R` implies `P → Q → R`.

We now show that `P → Q → R` implies `P ∧ Q → R`.
-/

/-- `P → Q → R` implies `P ∧ Q → R`. -/
theorem And.uncurry {P Q R : Prop} (h : P → Q → R) : P ∧ Q → R := fun ⟨hp, hq⟩ ↦ h hp hq

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Can we apply our hypothesis yet or must we act on the goal first?

* Hint (hidden in the game): Can we apply our hypothesis yet or must we act on the goal first?

* Hint: Since `h` is a compound implication, we have multiple hypothesis to satisfy. We must prove that `P` is true and also prove that `Q` is true. Fortunately, our assumptions cover both cases.
-/

/-!
## After the level

This proves the theorem `And.uncurry : (P → Q → R) → (P ∧ Q → R)`. In the next level, we will combine these results to show that `P ∧ Q → R` and `P → Q → R` are logically equivalent.
-/

/- Use these commands to add items to the game's inventory. -/

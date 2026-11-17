import Game.Levels.NaturalNumbersWorld.L01_Numerals

/-!
# NaturalNumbersWorld, level 2: Normal Forms

More complicated arithmetic equations involving numerals also hold by definition: for example `1 + 5 = 2 * 3`

This is because these elements on both the left-hand and right-hand sides reduce to a common *normal form*, an explicit numeral of the form `succ (succ (succ (succ (succ (succ 0))))`.
-/

open Nat

/-- Arithmetic equations involving explicit numerals such as `12 + 23 = 5 * (4 + 3)` hold by `rfl`. -/
example : (2 + 2 = 4) ∧ (1 + 5 = 2 * 3) ∧ (12 + 23 = 5 * (4 + 3)) ∧ (2 * 5 = 5 * 2) ∧ ((3 + 1) + 2 = 2 + (1 + 3)) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the outermost logical connective?
-/

/-!
## After the level

Can you solve this level in one line?
-/

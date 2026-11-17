import Game.Levels.NaturalNumbersWorld.L07_AddingZero

/-!
# NaturalNumbersWorld, level 8: Adding Successors

The addition function `+ : ℕ → ℕ → ℕ` is defined by the equations

* `add_zero n : n + 0 = n` and
* `add_succ m n : m + succ n = succ (m + n)`.

It is of course also true that `succ m + n = succ (m + n)` for all natural numbers `m` and `n`, but this equation does not hold by definition.

Instead you have to prove it by induction!

Good luck.
-/

open Nat

open Nat (zero_add add_zero)

/-- For all natural numbers `m n`, `m + succ n = succ (m + n)` and `succ m + n = succ (m + n)`. -/
example : ∀ m n : ℕ, m + succ n = succ (m + n) ∧ succ m + n = succ (m + n) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint: It is time to appeal to induction, but should induct in the variable `{m}` or `{n}`? If we had already proven that addition is commutative, the choice would not matter, but given what we have shown so far, you will find that to make progress you need to induct on the same variable we used to define the addition function.
-/

/-!
## After the level

The second half of this proves the theorem `Nat.succ_add : ∀ m n : ℕ, succ m + n = succ (m + n)`, which is now in your library.
-/

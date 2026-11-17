import Game.Levels.NaturalNumbersWorld.L08_AddingSuccessors

/-!
# NaturalNumbersWorld, level 9: Commuting Addition

Using the theorems we have proven so far, we can now prove a serious theorem about the natural numbers, namely the commutativity of addition.

That is, we will show that for all natural numbers `m` and `n`, `m + n = n + m`.

This can be proven by induction on either variable. For an extra challenge, try proving this both ways.

Good luck!
-/

open Nat

open Nat (zero_add add_zero)

/-- For all natural numbers `m n`, `m + n = n + m`. -/
example : ∀ m n : ℕ, m + n = n + m := by
  sorry

/-!
## After the level

This proves the theorem `Nat.add_comm : ∀ m n : ℕ, m + n = n + m`, which is now in your library.
-/

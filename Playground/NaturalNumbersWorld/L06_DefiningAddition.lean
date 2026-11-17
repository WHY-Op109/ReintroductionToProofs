import Game.Levels.NaturalNumbersWorld.L05_PredecessorOfSuccessor

/-!
# NaturalNumbersWorld, level 6: Defining Addition

Addition is a binary function on natural numbers, meaning it has type `+ : ℕ → ℕ → ℕ`.

In Lean, the addition function is defined *by recursion* &mdash; i.e., by the elimination rule for `ℕ` or by the constructive form of induction &mdash; on its second variable.

This means that for an arbitrary natural number `m` &mdash; the first variable &mdash; we define a function `m + : ℕ → ℕ` by cases, that is by specifying values for

* `m + 0` and
* `m + succ k` for an arbitrary natural number `k`.

For the first equation, we define `m + 0 = m`. Since this is part of the definition of what it means to add zero on the right, we have `rfl : m + 0 = m`.

For the second equation, we must find a formula for `m + succ k` using `m`, `k`, the successor function, and previously defined values of the function `m + : ℕ → ℕ`.

In particular, by the time we are looking to calculate `m + succ k` we have already defined `m + k`. So we can use this to give the definition `m + succ k = succ (m + k)`. Since this is part of the definition of what it means to add zero on the right, we have `rfl : m + succ k = succ (m + k)`.

In this level you are asked to verify the defining equations for the addition function, which is now in your library. Note Lean likes to write `k.succ` for `succ k`.
-/

open Nat

/-- For all natural numbers `m` and `n`, `n + 0 = n` and `m + (succ n) = succ (m + n)`. -/
example : (∀ n : ℕ, (n + 0 = n)) ∧ (∀ m n : ℕ, m + (succ n) = succ (m + n)) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal asks you to prove two theorems, so start with `constructor`.
-/

/-!
## After the level

The theorems `Nat.add_zero : ∀ n : ℕ, n + 0 = n` and `Nat.add_succ : ∀ m n : ℕ, m + succ n = succ (m + n)` are now in your library for later use.
-/

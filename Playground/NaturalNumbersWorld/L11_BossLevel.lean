import Game.Levels.NaturalNumbersWorld.L10_SuccessorInjectivity

/-!
# NaturalNumbersWorld, level 11: Boss Level

For the Boss Level of Natural Numbers World you are challenged to prove the fifth Peano axiom, that zero is not the successor of any natural numbers.

For guidance, revisit the proof that `¬ (false = true)` from Boolean World.

Good luck!
-/

open Nat

open Nat (zero_add add_zero add_comm)

namespace ReintroductionToProofs

/-- Zero is not the successor of any natural number. -/
example : ¬ (∃ n : ℕ, succ n = 0) := by
  sorry

/-!
## After the level

There is one remaining level in our game. Move on to Dependent World to encounter type forming operations that take as input families of types, the *dependent types* of dependent type theory.
-/

end ReintroductionToProofs

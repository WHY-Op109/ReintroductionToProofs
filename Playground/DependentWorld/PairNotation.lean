/-!
Reference examples: product notation versus anonymous constructors.
These examples use Lean core only.
-/

-- Parenthesized tuples and angle brackets construct the same Prod value here.
example : ((2, 3) : Nat × Nat) = Prod.mk 2 3 := rfl
example : (⟨2, 3⟩ : Nat × Nat) = Prod.mk 2 3 := rfl

-- The expected Sigma type selects Sigma.mk.
example : (⟨3, (1 : Fin 3)⟩ : Σ n : Nat, Fin n) =
    Sigma.mk 3 (1 : Fin 3) := rfl

-- The same bracket syntax also works for logical constructors.
example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := ⟨hp, hq⟩
example : ∃ n : Nat, n = 3 := ⟨3, rfl⟩

-- Subtype.mk stores a value and a proof of its predicate.
example : {n : Nat // n < 5} := ⟨3, by decide⟩

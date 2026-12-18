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

-- A single angle argument wraps a value; parentheses alone only group it.
namespace Study
structure Box (A : Type) where
  value : A
end Study

example (n : Nat) : (⟨n⟩ : Study.Box Nat) = Study.Box.mk n := rfl
example (n : Nat) : (n) = n := rfl

namespace BracketExamples

def grouped : Nat := (2 + 3) * 4
def pair1 : Nat × Nat := (2, 3)
def pair2 : Nat × Nat := ⟨2, 3⟩

structure Point where
  x : Nat
  y : Nat

def point1 : Point := ⟨2, 3⟩
def point2 : Point := Point.mk 2 3

-- Confirm that an ordinary tuple does not construct Point.
example : Point := by
  fail_if_success exact (2, 3)
  exact ⟨2, 3⟩

structure Box where
  value : Nat

def plain : Nat := (3)
def boxed : Box := ⟨3⟩
def boxedExplicit : Box := Box.mk 3

example : Box := by
  fail_if_success exact (3)
  exact ⟨3⟩

example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  fail_if_success exact (hp, hq)
  exact ⟨hp, hq⟩

end BracketExamples

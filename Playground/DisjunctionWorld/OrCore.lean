/-! Core disjunction and the goal/hypothesis distinction for And and Or. -/
#print Or
#check Or.rec
#check Or.elim

namespace Study
inductive Disj (P Q : Prop) : Prop where
  | inl (h : P) : Disj P Q
  | inr (h : Q) : Disj P Q
end Study

example (P Q : Prop) (hp : P) : P ∨ Q := Or.inl hp
example (P Q : Prop) (hq : Q) : P ∨ Q := Or.inr hq

example (P Q R : Prop) (h : P ∨ Q) (f : P → R) (g : Q → R) : R :=
  Or.elim h f g

example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  constructor
  · exact hp
  · exact hq

example (P Q : Prop) (h : P ∧ Q) : Q ∧ P := by
  cases h with
  | intro hp hq =>
    constructor
    · exact hq
    · exact hp

example (P Q : Prop) (hp : P) : P ∨ Q := by
  left
  exact hp

example (P Q : Prop) (hq : Q) : P ∨ Q := by
  right
  exact hq

example (P Q : Prop) (h : P ∨ Q) : Q ∨ P := by
  cases h with
  | inl hp =>
    right
    exact hp
  | inr hq =>
    left
    exact hq

example (P Q : Prop) (h : P ∨ Q) : Q ∨ P :=
  Or.elim h (fun hp => Or.inr hp) (fun hq => Or.inl hq)

-- With both disjuncts true, their proofs are still definitionally equal.
example : (Or.inl True.intro : True ∨ True) = Or.inr True.intro := rfl

-- For data sums, the injections retain distinct tags, even with equal payloads.
example : (Sum.inl (3 : Nat) : Nat ⊕ Nat) ≠ Sum.inr 3 := by
  intro h
  cases h

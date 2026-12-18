/-! Conjunction in Lean core: constructor, projections, and proof irrelevance. -/

#print And
#check And.rec

-- A fresh name lets us reproduce the declaration without replacing And.
namespace Study
structure Conj (P Q : Prop) : Prop where
  intro ::
  left : P
  right : Q
end Study

example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := And.intro hp hq
example (P Q : Prop) (h : P ∧ Q) : P := h.left
example (P Q : Prop) (h : P ∧ Q) : Q := h.right
example (P Q : Prop) : P ∧ Q → Q ∧ P :=
  fun h => And.intro h.right h.left

example (P Q : Prop) (hp : P) (hq : Q) :
    (And.intro hp hq).left = hp := rfl
example (P Q : Prop) (hp : P) (hq : Q) :
    (And.intro hp hq).right = hq := rfl

-- Proof irrelevance is built into definitional equality.
example (P Q : Prop) (h₁ h₂ : P ∧ Q) : h₁ = h₂ := rfl

-- The same shape can be defined under a fresh name without an axiom.
example (P Q : Prop) (hp : P) (hq : Q) : Study.Conj P Q := ⟨hp, hq⟩

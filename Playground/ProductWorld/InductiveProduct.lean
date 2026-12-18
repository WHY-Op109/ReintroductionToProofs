/-! A Cartesian product defined directly with inductive, with explicit projections. -/
namespace Demo
universe u v

inductive Prod (A : Type u) (B : Type v) : Type (max u v) where
  | mk : A → B → Prod A B

def fst {A : Type u} {B : Type v} (p : Prod A B) : A :=
  match p with
  | Prod.mk a _ => a

def snd {A : Type u} {B : Type v} (p : Prod A B) : B :=
  match p with
  | Prod.mk _ b => b

def pair : Prod Nat Bool := Prod.mk 3 true
example : fst pair = 3 := rfl
example : snd pair = true := rfl
example : (⟨3, true⟩ : Prod Nat Bool) = pair := rfl

example {A : Type u} {B : Type v} (p : Prod A B) :
    Prod.mk (fst p) (snd p) = p := by
  cases p
  rfl

end Demo

-- Native Lean products can be written entirely without pair brackets.
def explicitPair : Prod Nat Bool := Prod.mk 3 true
example : Prod.fst explicitPair = 3 := rfl
example : Prod.snd explicitPair = true := rfl
example : explicitPair = (3, true) := rfl
example : explicitPair = (⟨3, true⟩ : Prod Nat Bool) := rfl

-- The constructor for conjunction is And.intro, not Prod.mk.
example (P Q : Prop) (hp : P) (hq : Q) : And P Q := And.intro hp hq
example (P Q : Prop) (hp : P) (hq : Q) :
    (⟨hp, hq⟩ : And P Q) = And.intro hp hq := rfl

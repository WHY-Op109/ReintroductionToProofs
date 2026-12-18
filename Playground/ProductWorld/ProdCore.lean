/-! Native product type: declaration, projections, reconstruction, and elimination. -/
#print Prod
#check Prod.rec

namespace Study
universe u v
structure Pair (A : Type u) (B : Type v) : Type (max u v) where
  fst : A
  snd : B
end Study

example {A B : Type} (a : A) (b : B) : A × B := Prod.mk a b
example {A B : Type} (a : A) (b : B) : (a, b).1 = a := rfl
example {A B : Type} (a : A) (b : B) : (a, b).2 = b := rfl
example {A B : Type} (p : A × B) : (p.1, p.2) = p := rfl

def Study.usePair {A B C : Type} (f : A → B → C) (p : A × B) : C :=
  match p with
  | (a, b) => f a b

example {A B C : Type} (f : A → B → C) (a : A) (b : B) :
    Study.usePair f (a, b) = f a b := rfl

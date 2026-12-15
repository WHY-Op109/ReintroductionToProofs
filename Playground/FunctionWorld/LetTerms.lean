/-! Reference examples of let expressions in term mode. -/

example {A B C : Type} (f : A → B) (g : B → C) : A → C :=
  fun a =>
    let b : B := f a
    g b

example : ∃ n : Nat, n = 3 :=
  let n : Nat := 3
  ⟨n, rfl⟩

example (P Q : Prop) (hp : P) (f : P → Q) : Q :=
  let hq : Q := f hp
  hq

example : (let n : Nat := 3; n + 1) = 4 := rfl

example {A B : Type} (p : A × B) : B × A :=
  let (a, b) := p
  (b, a)

example {A B : Type} (p : A × B) : B × A :=
  let ⟨a, b⟩ := p
  ⟨b, a⟩

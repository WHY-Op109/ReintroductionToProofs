import Game.Levels.DependentWorld.L03_Application

/-!
# DependentWorld, level 4: Pairs

Consider a family of types `B : A → Type`.

The *dependent pair type* `(x : A) × B x` collects together all of the elements of the types `B x` as `x` ranges over all elements of the indexing type `A`.

More precisely, each element `p : (x : A) × B x` defines a pair of elements. Its first component defines an element `p.1 : A` in the indexing type, which Lean also denotes by `p.fst : A`.

Its second component defines an element `p.2 : B p.1` in the fiber over the first component, which Lean also denotes by `p.snd : B p.fst`.

Your task in this level is to define both projection functions from the dependent pair type.

The first of these defines an ordinary function from the type `(x : A) × B x` to the type `A`.

The second of these defines a dependent function mapping out of type `(x : A) × B x`. The reason the
second projection is a *dependent* function is that its output type depends on the input element `p : (x : A) × B x`.

Note that for `p : (x : A) × B x`, we have `rfl : p = ⟨p.1, p.2⟩`.
-/

open ReintroductionToProofs

/--
The dependent pair type `(x : A) × B x` has a pair of projection functions, sending a dependent pair to its first and second components respectively.
-/
example {A : Type} {B : A → Type} : ((x : A) × B x → A) × ((p : (x : A) × B x) → B p.1) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Your goal is to define a pair of functions, so start with the tactic `constructor`.
-/

/-!
## After the level

In the next level, we will consider general functions mapping out of a dependent pair type.
-/

import Game.Levels.DisjunctionWorld.L07_Distributivity

/-!
# DisjunctionWorld, level 8: More Distributivity

A more involved form of distributivity is also true.

If `P ∨ Q` holds and `R ∨ S` holds then at least one of the following four propositions holds: `P ∧ R` or `P ∧ S` or `Q ∧ R` or `Q ∧ S`.

Conversely, if either of these four conjunctions holds, then `P ∨ Q` holds and `R ∨ S` holds.

Demonstrate the following logical equivalence.
-/

/-- `(P ∨ Q) ∧ (R ∨ S)` holds if and only if `(P ∧ R) ∨ (P ∧ S) ∨ (Q ∧ R) ∨ (Q ∧ S)` holds. -/
example {P Q R S : Prop} : (P ∨ Q) ∧ (R ∨ S) ↔ (P ∧ R) ∨ (P ∧ S) ∨ (Q ∧ R) ∨ (Q ∧ S) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): What is the outermost logical connective?

* Hint (hidden in the game): What can you conclude from the hypothesis `{h}`?

* Hint (hidden in the game): Try `have pq : P ∨ Q := {h}.1` to start to break apart the hypothesis `{h}`. Alternatively, `rcases {h} with ⟨p | q, r | s⟩` will break out both the components and the cases associated to this hypothesis.

* Hint (hidden in the game): The implicit parentheses in the goal are to the right `(P ∧ R) ∨ ((P ∧ S) ∨ ((Q ∧ R) ∨ (Q ∧ S)))`.

* Hint (hidden in the game): Thus the outermost logical connective is the `∨` combining `P ∧ R` and `(P ∧ S) ∨ ((Q ∧ R) ∨ (Q ∧ S))`.

* Hint (hidden in the game): Try `have rs : R ∨ S := {h}.2`.

* Hint (hidden in the game): The implicit parentheses in the goal are to the right `(P ∧ R) ∨ ((P ∧ S) ∨ ((Q ∧ R) ∨ (Q ∧ S)))`.

* Hint (hidden in the game): Thus the outermost logical connective is the `∨` combining `P ∧ R` and `(P ∧ S) ∨ ((Q ∧ R) ∨ (Q ∧ S))`.

* Hint (hidden in the game): The implicit parentheses in the goal are to the right `(P ∧ R) ∨ ((P ∧ S) ∨ ((Q ∧ R) ∨ (Q ∧ S)))`.

* Hint (hidden in the game): Thus the outermost logical connective is the `∨` combining `P ∧ R` and `(P ∧ S) ∨ ((Q ∧ R) ∨ (Q ∧ S))`.

* Hint (hidden in the game): This completes the proof in the case where `P ∨ Q` holds because `P` holds. Now we've started the case where `Q` holds, which requires another case split over the proof `{rs} : {R} ∨ {S}`.

* Hint (hidden in the game): Uses `cases {h}` or `rcases {h} with pr | ps | qr | qs` to break the hypothesis into the constituent cases
-/

/-!
## After the level

We are now ready for the Boss Level of Disjunction World.
-/

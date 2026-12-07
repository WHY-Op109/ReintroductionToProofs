import Game.Levels.ImplicationWorld.L07_ProvingAssumedImplication

/-!
# ImplicationWorld, level 8: Transitivity

For propositions `P`, `Q`, and `R`, the propositions `(P → Q) → R` and `P → (Q → R)` are not the same.

The first asserts that `R` is true assuming `P → Q`. The second asserts that `Q → R` is true assuming `P`, or equivalently, that `R` is true assuming `P` and also assuming `Q`.

Mathematical statements of this second form `P → (Q → R)` are much more common. Thus the shorthand `P → Q → R` implicitly refers to `P → (Q → R)`, not to the other parenthesization.

More generally, `P → Q → R → S → T` refers to `P → (Q → (R → (S → T)))`.

Explicit parentheses must be used to express statements with any other order of application.

Your objective in this level is to prove the transitivity of implication.
-/

/-- If `P → Q`, then if `Q → R`, then `P → R`. -/
example {P Q R : Prop} : (P → Q) → (Q → R) → (P → R) := fun f g ↦ g ∘ f
-- fun f ↦ (fun g ↦ (fun p ↦ g (f p)))
  -- intros f g p
  -- apply g
  -- apply f
  -- exact p

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): As the goal is to prove an implication, the tactic `intro` can be used to introduce a hypothesis and update the goal. Before using this tactic, try to figure out which hypothesis will be assumed and what the goal will be, using the discussion about the implicit parenthesization above.

* Hint (hidden in the game): As the goal is to prove an implication, the tactic `intro` can be used to introduce a hypothesis and update the goal. Before using this tactic, try to figure out which hypothesis will be assumed and what the goal will be, using the discussion about the implicit parenthesization above.

* Hint (hidden in the game): As the goal is to prove an implication, the tactic `intro` can be used to introduce a hypothesis and update the goal. Before using this tactic, try to figure out which hypothesis will be assumed and what the goal will be, using the discussion about the implicit parenthesization above.

* Hint (hidden in the game): Now you can start to apply some hypotheses to reduce the goal to one of your assumptions. Which tactic can be used here?
-/

/-!
## After the level

For compound implications &mdash; statements of the form `P → Q → R → S → T` &mdash; you can type `intro p q r s` to introduce hypotheses `p : P`, `q : Q`, `r : R`, and `s : S` all at once.
-/

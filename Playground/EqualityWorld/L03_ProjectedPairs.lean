import Game.Levels.EqualityWorld.L02_PairedProjections

/-!
# EqualityWorld, level 3: Projected Pairs

Now consider elements `a : A` and `b : B`.

There is a corresponding pair `⟨a ,b⟩ : A × B` that we can project back to define terms
`⟨a, b⟩.fst : A` and `⟨a , b⟩.snd : B`. How do these relate to the original terms `a` and `b`?

Another *computation rule* for product types tells us `⟨a, b⟩.fst = a` and `⟨a, b⟩.snd = b` by definition, meaning that `rfl` can provide proofs.
-/

/-- If `a : A` and `b : B` then the projections of `⟨a, b⟩ : A × B` are definitionally equal to `a : A` and `b : B`, respectively. -/
example {A B : Type} (a : A) (b : B) : (⟨a , b⟩ : A × B).fst = a ∧ (⟨a , b⟩ : A × B).snd = b := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The overall objective here is to prove a conjunction. Which tactic can help break this up into simpler statements?
-/

/-!
## After the level

Once more, `rfl` can also be used to prove propositions of the form `x = y` when `x` and `y` are equal *by definition* (rather than by a more complicated chain of reasoning).
-/

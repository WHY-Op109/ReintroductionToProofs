import Game.Levels.FunctionWorld

/-!
# ProductWorld, level 1: Pairing

The introduction rule for product types tells us that elements of a product type `A × B` are constructed by *pairing* elements of type `A` with elements of type `B`.

Given an element `a : A` and an element `b : B` there is a corresponding element of the product type `A × B` that is denoted by `⟨a, b⟩ : A × B`.

This element should be thought of as an *ordered pair* whose first component is the element `a : A` and whose second element is the element `b : B`.

This can be input directly by typing `exact ⟨a,b⟩` using `\<` and `\>` to type the angle brackets; note the spacing around the angle brackets and the commas is not important.

Alternatively, you can apply the `constructor` tactic which allows you to first input the first component and then input the second component.

When the goal is a product type `A × B`, typing `constructor` will produce two goals, the first of which has type `A` and the second of which has type `B`.
-/

/-- By pairing any element `a : A` with any element `b : B`, there is an element `⟨a, b⟩ : A × B`. -/
example {A B : Type} (a : A) (b : B) : A × B := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Now Lean asks you to supply an element of type `{A}`. Which tactic applies here?

* Hint (hidden in the game): Now Lean asks you to supply an element of type `{B}`. Which tactic applies here?
-/

/-!
## After the level

If this is your first time solving this level, go back and solve it another way.
-/

-- Note if you start with the `constructor` tactic you can then use `assumption`. Why does this work?"

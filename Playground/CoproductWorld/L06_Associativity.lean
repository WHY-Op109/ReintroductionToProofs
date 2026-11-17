import Game.Levels.CoproductWorld.L05_Symmetry

/-!
# CoproductWorld, level 6: Associativity

Given three types `A`, `B`, and `C`, the coproduct type construction may be iterated to define types `(A ⊕ B) ⊕ C` and `A ⊕ (B ⊕ C)`.

For both of these types, there are three cases of elements: those coming from `a : A`, those coming from `b : B`, and those coming from `c : C`. The notation for the corresponding elements of the iterated coproduct type depends on the parentheses: the terms `b : B` are included as `Sum.inl (Sum.inr b) : (A ⊕ B) ⊕ C` or as `Sum.inr (Sum.inl b) : A ⊕ (B ⊕ C)`.

The objective in this level is to define a pair of functions between these types in each direction, the first of type `((A ⊕ B) ⊕ C) → (A ⊕ (B ⊕ C))` and the second of type `(A ⊕ (B ⊕ C)) → ((A ⊕ B) ⊕ C)`. That is, define a single element of type

`(((A ⊕ B) ⊕ C) → (A ⊕ (B ⊕ C))) × ((A ⊕ (B ⊕ C)) → ((A ⊕ B) ⊕ C))`

By convention, the notation `A ⊕ B ⊕ C` is an abbreviation for the coproduct type `A ⊕ (B ⊕ C)`. For an element `x : A ⊕ B ⊕ C`, typing `rcases x with a | b | c` will split directly into the three cases corresponding to elements `a : A`, `b : B`, or `c : C`.

Similarly, for an element `y : (A ⊕ B) ⊕ C`, `rcases y with (a | b) | c` will split directly into the three cases corresponding to elements `a : A`, `b : B`, or `c : C`.
-/

/-- For types `A`, `B`, and `C`, there are canonical functions between the types `(A ⊕ B) ⊕ C` and `A ⊕ (B ⊕ C)`. -/
example {A B C : Type} : (((A ⊕ B) ⊕ C) → (A ⊕ (B ⊕ C))) × ((A ⊕ (B ⊕ C)) → ((A ⊕ B) ⊕ C)) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal is a product of function types, so to define an element you need to define two different functions. Each will take some work, so start with the `constructor` tactic to split one goal into two goals.

* Hint (hidden in the game): Now the goal is a function type. What tactic is used to define functions?

* Hint (hidden in the game): Now use `cases {p}` or `rcases {p} with x | c` or similar to give your own variable names.

* Hint (hidden in the game): Now use `cases {p}` or `rcases {p} with a | x` or similar to give your own variable names.
-/

/-!
## After the level

Next we will study the relationship between products and coproducts.
-/

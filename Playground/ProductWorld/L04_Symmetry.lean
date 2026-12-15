import Game.Levels.ProductWorld.L03_SecondProjection

/-!
# ProductWorld, level 4: Symmetry

The product type comes with function of type `A × B → B × A` which swaps the elements of an ordered pair.

This function can be defined by using the elimination rule for product types to map out of `A × B` followed by the introduction rule for product types to map into `B × A`.

The swap function can be defined by introducing a variable `p : A × B`, projecting to its components `p.1 : A` and `p.2 : B`, then reassembling these to give an element of type `B × A`.

Can you define this function?
-/

-- Alternatively, it possible to deconstruct `p : A × B` as a pair of elements using the tactic `cases p` (in which case Lean will generate variable names) or `rcases p with ⟨a , b⟩`.

/-- Product types are symmetric: an element of type `A × B` has a corresponding element of type `B × A` with components swapped. -/
example {A B : Type} : A × B → B × A := fun p ↦ p.swap

  -- intro p
  -- rcases p with ⟨a, b⟩
  -- exact ⟨b, a⟩

-- fun (a, b) ↦ (b, a)

  -- intro p
  -- constructor
  -- · exact p.2
  -- · exact p.1

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): The goal is a term of a function type so type `intro p` to give yourself a term `p : A × B`.

* Hint (hidden in the game): Now the goal is an element of a product type. How can such elements be defined?
-/

/-!
## After the level

Lean calls the function you have just defined `Prod.swap`. It is now part of your library of definitions. Are function types symmetric? Why or why not?
-/

-- "The function just defined is sometimes called `swap` and is now part of the library of definitions on the right."

--  If you solved this level with `cases` or `rcases`, try solving it without, and conversely."

-- NewTactic cases rcases

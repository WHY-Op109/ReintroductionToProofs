import Game.Levels.BooleanWorld.L07_DeMorgan

/-!
# BooleanWorld, level 8: Not Equal

We will now finally prove an example that two elements of a type are distinct, demonstrating that
the two booleans are not equal:

`¬ (false = true)`.

The proof is quite delicate, so let us explain how it works.

We are asked to prove a negation so suppose we have `p : false = true`. We would like to derive a contradiction, that is an element of `False`.

The key ingredient is to use a function `P : Bool → Prop` defined to send the boolean `false` to the proposition `False` and the boolean `true` to the proposition `True`.

Using this we can define a function `True → False`, i.e., a function `P true → P false` by introduction a hypothesis `x : P true` then rewriting along the equality `p` to change the goal from `P false` to `P true`, then returning `x : P true`.

Applying this function to the element `⟨⟩ : True` returns an element of `False`, a contradiction.

Use the hints to step through this proof.

Alternatively, type `exact Bool.noConfusion` to solve this level with Lean's built in proof that `¬ (false = true)`.
-/

/-- The elements `false : Bool` and `true : Bool` are not equal. -/
example : ¬ (false = true) := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Start with `intro p`.

* Hint (hidden in the game): By the definition of the family of propositions `P : Bool → Prop`, the function `tr : P true → P false` is a function `tr : True → False`. In particular, if we apply `tr` to an element of `True`, we get an element of `False`, which is what we want.

* Hint (hidden in the game): Type `exact tr ⟨⟩` to return an element of `False` defined using the function `tr` and the element `⟨⟩ : True`.
-/

/-!
## After the level

We have added the theorem `Bool.noConfusion` to the library.
-/

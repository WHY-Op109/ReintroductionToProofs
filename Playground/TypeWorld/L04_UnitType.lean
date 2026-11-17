import Game.Levels.TypeWorld.L03_ExactElements

/-!
# TypeWorld, level 4: Unit Type

The previous levels involved type variables or proposition variables.

But there are other specific types or propositions that exist in the empty context. In other words, these types are globally defined.

One example is the unit type `Unit` which has a canonical element, written `() : Unit`. The notation `⟨⟩ : Unit` denotes the same element and also works.

Here our goal has type `Unit`. We cannot solve this goal with the tactic `assumption` because we have not made any assumptions!

But we can solve this level with the tactic `exact` by typing the name of the canonical element: `exact ()`. Alternatively, `exact ⟨⟩` also works; type `\<>` to produce the angle brackets `⟨⟩`.
-/

/-- The unit type `Unit` has a canonical element `()`. -/
example : Unit := by
  exact PUnit.unit

/-!
## After the level

The unit type can be found in the library of definitions in the folder `Type`.
-/

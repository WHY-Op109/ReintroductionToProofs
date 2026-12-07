import Game.Levels.FunctionWorld.L09_Evaluation

/-!
# FunctionWorld, level 10: Boss Level

We have now reached the Boss Level of Function World, which is considerably more challenging than the Boss Level of Type World. Have fun with this.

We consider an arbitrary pair of types, which we call `V` and `F` &mdash; for *vector space* and *field* respectively &mdash; because the function to be defined below has a connection to linear algebra that is not explained here.

Can you define it?
-/

/-- Given a function of type `((((V → F) → F) → F) → F)` there is a canonically defined function of type `(V → F) → F`. -/
example {F V : Type} : ((((V → F) → F) → F) → F) → ((V → F) → F) := fun f g ↦ f (fun h ↦ h g)
  -- intro f g
  -- apply f
  -- intro h
  -- exact h g

/-!
## After the level

Move on to Implication World to revisit these constructions from the perspective of propositions rather than types.
-/

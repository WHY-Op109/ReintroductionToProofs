import Game.Levels.AdvancedFunctionWorld.L13_FunctionExtensionality

/-!
# AdvancedFunctionWorld, level 14: Double Negation

Recall the function `not : Bool → Bool` that is defined to send the boolean `false` to `true` and to send the boolean `true` to `false`.

In Boolean World, we proved that `b = not (not b)` for any boolean `b : Bool`.

In this level, we will apply that result to prove that `id = not ∘ not` as functions `Bool → Bool`.
-/

namespace ReintroductionToProofs

/-- The composite of the function `not : Bool → Bool` with itself equals the identity function -/
theorem Bool.not_involutive : not ∘ not = id := by
  sorry

/-
The hints that the game shows along its sample proof. `{x}` stands for the name of a hypothesis or variable in your proof.

* Hint (hidden in the game): Type `ext` to apply function extensionality or `ext b` to apply function extensionality with `b : Bool` the chosen variable.

* Hint (hidden in the game): As our previous theorem is not in the library, we'll have to reprove it. Recall `rfl` only applies for *definitional* equalities, and we only have this for certain cases of Booleans. Try `cases {b}`.
-/

/-!
## After the level

Next we will use function extensionality to prove a third characterization of bijective or invertible functions.
-/

end ReintroductionToProofs

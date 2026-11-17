# Conjunction World

The logical connective of *conjunction*, denoted by `∧`, is the mathematical version of *and*.

For arbitrary propositions `P` and `Q`, `P ∧ Q` is a new proposition asserting that `P` *and* `Q` *are both true*.

To understand how conjunctions work in logic we must learn:

* How to prove theorems of the form `P ∧ Q`.
* How to use a hypothesis of the form `P ∧ Q` to prove something else.

To prove `P ∧ Q`, one must supply proofs `p : P` and `q : Q`, which can be done using the syntax `⟨p,q⟩ : P ∧ Q`. Use `\<` and `\>` to type the angle brackets.

If we have a proof `h : P ∧ Q` then we can extract proofs that `P` and `Q` are true using the syntax `h.1 : P` and `h.2 : Q`.

Like the analogy between function types and implication, there is a close analogy between product types and the logical operation of conjunction.

The reuse of the syntax we first introduced for product types is deliberate, as the introduction and elimination rules for conjunctions precisely mirror those for product types.

## Levels

1. [Introducing And](L01_IntroducingAnd.lean)
2. [Using And](L02_UsingAnd.lean)
3. [Symmetry](L03_Symmetry.lean)
4. [Logical Equivalence](L04_LogicalEquivalence.lean)
5. [Associativity](L05_Associativity.lean)
6. [Compound Implication](L06_CompoundImplication.lean)
7. [More Compound Implication](L07_MoreCompoundImplication.lean)
8. [Currying Implication](L08_CurryingImplication.lean)
9. [Universal Property](L09_UniversalProperty.lean)
10. [Boss Level](L10_BossLevel.lean)

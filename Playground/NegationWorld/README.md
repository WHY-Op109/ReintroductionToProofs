# Negation World

In this world, we will study the proposition `False` and the logical operation of *negation*.

Recall that an element `p : P` of a proposition `P` may be thought of as a proof that the proposition is true. We do not have any proofs of the proposition `False`, so it does not contain any elements.

For any proposition `P`, we define its *negation* to be the proposition `P → False`, pronounced &ldquo;`P` implies false&rdquo;. This is commonly abbreviated with the shorthand `¬ P`, pronounced &ldquo;not P&rdquo;.

A *proof of negation* means a proof of a proposition of the form `¬ P` for some proposition `P`.

Using the introduction rule for implications, such a proof starts by assuming `p : P` and then deriving an element of `False`.

Since `False` has no elements, we think of this process as deriving a contradiction.

There is a related technique called *proof by contradiction* for proving that `P` is true that will be discussed in Classical World, as one of the proof strategies that is available when reasoning non-constructively.

By contrast, a proof of negation is constructive, as it is analogous to the construction of a function between types, as we saw in Empty World.

## Levels

1. [Ex Falso](L01_ExFalso.lean)
2. [Negation](L02_Negation.lean)
3. [Double Negation](L03_DoubleNegation.lean)
4. [Noncontradiction](L04_Noncontradiction.lean)
5. [Absurd](L05_Absurd.lean)
6. [Modus Tollens](L06_ModusTollens.lean)
7. [Negating Implication](L07_NegatingImplication.lean)
8. [Negating Disjunction](L08_NegatingDisjunction.lean)
9. [Negating Conjunction](L09_NegatingConjunction.lean)
10. [Triple Negation](L10_TripleNegation.lean)
11. [Boss Level](L11_BossLevel.lean)

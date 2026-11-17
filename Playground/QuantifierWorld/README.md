# Quantifier World

The statements of many mathematical propositions require the use of *variables* drawn from previously-defined types.

A *predicate* `P` on a type `A` is a function `P : A → Prop` from `A` to the type of propositions.

We also refer to a predicate `P` as a *family of propositions* or an *indexed family of propositions* because for each element `x : A`, we have a proposition `P x : Prop`.

For example, `Prime : ℕ → Prop` is a predicate that sends `n : ℕ` to the statement &ldquo;`n` is prime&rdquo;. For certain values of `n` this is a true predicate while for other values of `n` this is a false predicate.

Predicates may also depend on multiple variables. For example the equality type on `A` defines a function `= : A → A → Prop` sending `x y : A` to the proposition `x = y`. For certain values of `x` and `y` this is a true proposition, while for other values it may be a false proposition.

There are two general ways to turn an arbitrary predicate `P : A → Prop` into a proposition which no longer depends on the value of a variable of type `A`.

The first method uses the *universal quantifier* `∀`:
`∀ x : A, P x` is the proposition that asserts that `P a` is true for every `a : A`

The second method uses the *existential quantifier* `∃`:
`∃ x : A, P x` is the proposition that asserts that there is some `a : A` so that `P a` is true.

In this world, we will learn how to prove propositions and use hypotheses involving the *universal quantifier* `∀` and *existential quantifier* `∃`.

## Levels

1. [Universal Truth](L01_UniversalTruth.lean)
2. [More Transitivity](L02_MoreTransitivity.lean)
3. [Universal Elimination](L03_UniversalElimination.lean)
4. [Introducing Existence](L04_IntroducingExistence.lean)
5. [Injected Elements](L05_InjectedElements.lean)
6. [Multiple Quantifiers](L06_MultipleQuantifiers.lean)
7. [Commuting Quantifiers](L07_CommutingQuantifiers.lean)
8. [Negating Existence](L08_NegatingExistence.lean)
9. [Negating Universality](L09_NegatingUniversality.lean)
10. [Boss Level](L10_BossLevel.lean)

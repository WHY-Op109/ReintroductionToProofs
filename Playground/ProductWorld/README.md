# Product World

In Function World, we learned that for any types `A` and `B` there is a new type `A → B` whose elements `f : A → B` are *functions* from `A` to `B`.

In this world, we'll meet another binary type forming operation.

Given two types `A` and `B`, there is a type `A × B` called the *product type* whose elements `p : A × B` should be thought of as encoding ordered pairs of elements, one from `A` and one from `B`.

To understand how products work in type theory we must learn:

* How to construct elements of type `A × B`.
* How to use elements of type `A × B` to construct elements of other types.

Like all other types, the product type is characterized by its introduction and elimination rules.

## Levels

1. [Pairing](L01_Pairing.lean)
2. [First Projection](L02_FirstProjection.lean)
3. [Second Projection](L03_SecondProjection.lean)
4. [Symmetry](L04_Symmetry.lean)
5. [Associativity](L05_Associativity.lean)
6. [Currying](L06_Currying.lean)
7. [Uncurrying](L07_Uncurrying.lean)
8. [Component Functions](L08_ComponentFunctions.lean)
9. [Universal property](L09_UniversalProperty.lean)
10. [Boss Level](L10_BossLevel.lean)

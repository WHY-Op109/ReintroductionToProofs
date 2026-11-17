# Function World

More complicated types can be constructed from previously-defined types by iteratively applying *type forming operations*.

The first and arguably most important of these is the type `A → B` of functions from `A` to `B`. An element `f : A → B` defines a *function* from `A` to `B`.

In this level, we will explain how to define and use functions. Specifically, we will learn rules that describe:

* How to construct elements of type `A → B`.
* How to use elements of type `A → B` to construct elements of other types.

The rule for defining elements of type `A → B` is called the *introduction rule* for function types. It provides a strategy that can be used when the goal is a function type.

The rule for using elements of type `A → B` is called the *elimination rule* for function types. It provides a strategy that can be used when the context involves an element of a function type.

## Levels

1. [Identity Function](L01_IdentityFunction.lean)
2. [Using Functions](L02_UsingFunctions.lean)
3. [Using Functions Backwards](L03_UsingFunctionsBackwards.lean)
4. [Composing Functions](L04_ComposingFunctions.lean)
5. [Constant Functions](L05_ConstantFunctions.lean)
6. [Multivariable Functions](L06_MultivariableFunctions.lean)
7. [Swapping Inputs](L07_SwappingInputs.lean)
8. [Composition Revisited](L08_CompositionRevisited.lean)
9. [Evaluation](L09_Evaluation.lean)
10. [Boss Level](L10_BossLevel.lean)

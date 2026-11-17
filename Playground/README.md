# Playground

The levels of the game as plain Lean files. Open a level, put the cursor in the proof, and replace `sorry` with your proof. The Lean infoview (`Lean 4: Infoview: Toggle Infoview`) shows the goal. A level is solved when the file has no errors and no `declaration uses 'sorry'` warning.

Unlike in the game, all tactics and theorems are allowed. The files were generated with `python3 scripts/make_playground.py`.

## Worlds (in the order of `Game.lean`)

1. [TypeWorld](TypeWorld/README.md)
1. [FunctionWorld](FunctionWorld/README.md)
1. [ImplicationWorld](ImplicationWorld/README.md)
1. [ProductWorld](ProductWorld/README.md)
1. [ConjunctionWorld](ConjunctionWorld/README.md)
1. [CoproductWorld](CoproductWorld/README.md)
1. [DisjunctionWorld](DisjunctionWorld/README.md)
1. [EmptyWorld](EmptyWorld/README.md)
1. [NegationWorld](NegationWorld/README.md)
1. [ClassicalWorld](ClassicalWorld/README.md)
1. [EqualityWorld](EqualityWorld/README.md)
1. [BooleanWorld](BooleanWorld/README.md)
1. [QuantifierWorld](QuantifierWorld/README.md)
1. [AdvancedFunctionWorld](AdvancedFunctionWorld/README.md)
1. [EquivalenceWorld](EquivalenceWorld/README.md)
1. [NaturalNumbersWorld](NaturalNumbersWorld/README.md)
1. [DependentWorld](DependentWorld/README.md)

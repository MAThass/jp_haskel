# Algorithms in Haskell 

A collection of purely functional solutions to mathematical and combinatorial problems, developed as part of the Programming Languages course at Gdańsk University of Technology.

## Project Concept & Intent

The objective of this project is to solve distinct algorithmic challenges using strict functional programming paradigms. The codebase avoids external state or mutable variables, relying entirely on deterministic transformations and mathematical expressions to handle data streaming, optimization, and numerical analysis.

### Solved Problems

1. **Lychrel Numbers Validator (haskell.hs):** Tracks iterative non-palindrome transformations (reverse-and-add process) to detect potential Lychrel numbers, utilizing explicit type-driven error/success states.
2. **Constrained Sequence Generator (Main_16.hs):** Evaluates and isolates numbers based on strict digit bounds (maximum digit value $m$) and occurrence limits (maximum repetitions $p$).
3. **Cost Optimization Suite (main (1).hs):** An iterative splitting algorithm designed to find the minimal structural cost for numeric patterns using greedy evaluation.

## Core Functional Concepts Applied

* *Lazy Evaluation:* Used to process and filter theoretically infinite data streams (e.g., [0..]) without incurring memory or performance overhead until the values are explicitly requested.
* *Pattern Matching & Recursion:* Replaces traditional loops with structural decomposition and tail-recursive transformations to guarantee deterministic execution paths.
* *Higher-Order Functions:* Extensive application of standard abstractions like foldl, filter, and all to express complex filtering and aggregation concisely.
* *Type Safety Monads:* Leverage of the Either monad to elegantly separate valid results from unresolved computational thresholds without throwing unsafe exceptions.

---
title: "Learning Lean 4: starting with insertion sort"
description: My first steps back into formal verification, using Lean 4 to prove that a simple sorting algorithm is correct.
date: 2026-12-12
tags: [formal-verification]
draft: true
---

Years ago my research was on static analysis: checking properties of programs,
such as how much memory they use, without running them. I'm now coming back
to formal verification through Lean 4, a language where you write programs
*and* proofs about them, and a computer checks every step of the proof.

I'm starting small, with insertion sort.

## The program

In Lean, insertion sort looks much like it would in any functional language:

```lean
def insert (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: insert x ys

def insertionSort : List Nat → List Nat
  | [] => []
  | x :: xs => insert x (insertionSort xs)
```

`insert` puts a number into the right place in an already sorted list.
`insertionSort` sorts the rest of the list, then inserts the first element.

## The interesting part: saying what "correct" means

Before proving anything, you have to state exactly what you want to prove.
This is the part I recognize from my earlier work, and it is harder than it looks.

"The output is sorted" is not enough: a function that always returns an empty
list produces sorted output. "The output has the same elements as the input"
is not enough either: a function that returns its input unchanged passes that test.

A sorting function must do **both**. In Lean, that statement is:

```lean
theorem insertionSort_correct (l : List Nat) :
    Sorted (insertionSort l) ∧ (insertionSort l).Perm l
```

`Perm` means "is a permutation of": same elements, same number of times,
possibly in a different order.

## The proof, in plain words

The proof is split into small steps, each checked by Lean:

1. Inserting a number into a list keeps all the elements.
2. Inserting a number into a sorted list gives a sorted list.
3. From those two, by induction on the list, insertion sort is correct.

I won't go through the Lean code for each step here; I'm still learning to
read and write proofs at that level. The full file is
[on GitHub](https://github.com/martinfr-dev/engineering-portfolio/blob/main/lean-verified-algorithms/VerifiedAlgorithms/InsertionSort.lean).

## What I take away so far

- **The specification is the hard part.** Lean checks that the proof matches the
  statement, but it cannot tell you whether the statement says what you meant.
- **Lean is strict.** It will not accept a step because it is "obvious". That is
  frustrating at first, and it is also the point.
- **It fits with automation.** The proofs are rebuilt in CI on every change, so a
  change that breaks one is caught right away, the same way a failing test is.

Next, I want to understand each step of this proof well enough to write it
myself, and then try merge sort.

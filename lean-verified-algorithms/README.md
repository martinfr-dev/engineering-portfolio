# lean-verified-algorithms

Classic algorithms with machine-checked correctness proofs in **Lean 4**,
using only Lean core.

| Module | What is proved |
|---|---|
| [`InsertionSort`](VerifiedAlgorithms/InsertionSort.lean) | The output is sorted and a permutation of the input |

## Build

Requires [elan](https://github.com/leanprover/elan). The Lean version is pinned in `lean-toolchain`.

```sh
lake build
```

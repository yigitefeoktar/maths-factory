# OpenAI notes for oeis-A358016

## 2026-12-29 statement review (round 1)

- The draft uses the inclusive upper bound and starts at index 3, as specified by [OEIS A358016](https://oeis.org/A358016). The strict filter retains values greater than 1 and preserves their order by original index.
- The definitions follow [OEIS A277777](https://oeis.org/A277777) and [OEIS A033949](https://oeis.org/A033949), both indexed from 1. The residue definition excludes both trivial classes, and the modulus predicate requires a positive integer with a noncyclic unit group. The examples in the draft agree with the tabulated values.
- The guard `1 ≤ m` makes `m - 1` the correct conversion to [Mathlib's zero-based enumeration](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Nat/Nth.html#Nat.nth). The infinitude clause expresses that the filtered list has a term at every positive index. The conclusion compares terms in order and preserves repetitions.

The draft matches the OEIS claim.

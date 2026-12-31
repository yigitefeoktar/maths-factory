## 2026-12-31 — Statement review

Compared the draft with [OEIS A400369](https://oeis.org/A400369), including its offset, definition, formula, and examples. A simple graph on `Fin v` represents a simple undirected graph on exactly `v` vertices. The cardinality of its set of 3-cliques counts each triangle once. For each positive count `n`, a disjoint union of `n` triangles makes the set of eligible vertex counts nonempty, so `sInf` on natural numbers gives its minimum.

The range `1 ≤ k → k < n` matches the sequence's offset and forces both indices to be positive. Every graph with a positive triangle count uses at least three vertices, so natural-number subtraction in `a k - 1 ≤ a n` agrees with the source inequality. The draft's Lean examples for indices 1, 2, and 4 compile and agree with OEIS.

# Statement review

## Round 1 (2026-12-30)

Compared `Statement.lean` with [MathOverflow 521121](https://mathoverflow.net/questions/521121/convex-order-for-sums-of-consecutive-antichain-sizes-under-rowmotion). There is no upstream Lean statement.

- `rect` uses both inclusive coordinate ranges. In `trap`, the first coordinate satisfies `1 ≤ i ≤ a`, and the filter gives `i ≤ j ≤ a + b - i`. The extra range `1 ≤ j ≤ a + b` follows from those bounds. All coordinates are positive in the source, and `i ≤ a ≤ a + b` makes natural-number subtraction exact.
- `antichains` enumerates subsets of the poset and excludes distinct comparable pairs using the componentwise order. `downset` includes precisely the points below some member of the antichain. `rho` keeps every minimal point of the complement.
- The sum in `S` uses the iterates from zero through `k - 1`, including the original antichain at `t = 0`. `F` sums one monomial per antichain, so each exponent counts the intended sum and repeated exponents accumulate with their multiplicities.
- `Claim` covers all integers `2 ≤ a ≤ b` and `1 ≤ k ≤ a + b`. It asks for an integer polynomial with nonnegative coefficients that, multiplied by `(1 - X)^2`, gives `F_R - F_T`. The multiplier is nonzero in the domain `ℤ[X]`, so the polynomial is uniquely the source's quotient. The biconditional preserves both directions of the zero condition at `1`, `a + b - 1` and `a + b`. Since `a + b ≥ 4`, the subtraction by one is exact.

On 2026-12-31, `lake build MathsFactory.Mo521121.Statement` passed, including the draft's finite examples. The build issued an advisory about the module system for `import Mathlib`.

# OpenAI notes for OEIS A293390

## 2026-12-28 review, round 1

Compared the draft line by line with the repository's plain-English statement and the published definitions. There is no upstream Lean statement.

- A293390 uses binary exponent positions starting at 0. The draft's filtered range `0 <= i < n + 1` contains every set-bit position since `2^i >= i + 1`. The range has no repeats, and its length after filtering is the A000120 binary weight.
- `DistinctMod` requires a positive modulus and compares the remainder of every pair of positions. The witness `n + 1` works because it exceeds every position. `Nat.find` then picks the least eligible modulus for positive inputs. The separate zero branch gives A293390's stated value of 0.
- A100290 lists positive integers divisible by A038573 evaluated at that integer. The draft uses `0 < n` and the divisor `2 ^ popcount n - 1`. The subtraction is exact on naturals because the power is at least 1.
- `Claim` keeps both directions of the OEIS comment and quantifies over every natural number, including the explicit zero case. The sample values in the draft agree with the published terms.

Sources
- https://oeis.org/A293390
- https://oeis.org/A000120
- https://oeis.org/A100290
- https://oeis.org/A038573

`lock_statement.py` built the statement module, including its examples, and locked the unchanged draft.

# OpenAI review of OEIS A395009

## 2026-12-29, round 1

Reviewed the draft by claude-opus-5-5 against the [A395009 source](https://oeis.org/A395009/internal), its [A001622 golden-ratio definition](https://oeis.org/A001622/internal), and the [A001519 Fibonacci indexing](https://oeis.org/A001519/internal).

- The source starts at `n = 1`. For this range, Lean's bound `k ≤ n - 1` is equivalent to `k < n`. At `n = 1` the bound is zero. The source's PARI reference ranges over integers, but zero always qualifies because a positive integer multiple of the irrational golden ratio has nonzero fractional part. Negative candidates therefore cannot change the maximum or the sequence value.
- `Int.fract (goldenRatio * (k : ℝ))` takes the intended real fractional part, with the strict comparison in the OEIS definition. The greatest candidate agrees with `Nat.findGreatest`, including when the only qualifying natural number is zero.
- A001519 begins at index zero with `F(-1) = 1`. Its positive indices correspond exactly to `Nat.fib (2 * m + 1)` for natural `m`. Index zero repeats the value at index one, so the membership predicate still includes all and only the source values. The conjecture uses a biconditional for every `n ≥ 1`.
- An independent check using rational bounds for the golden ratio reproduced the first 13 A395009 terms. The draft's first five positive-index A001519 values match the source.

The draft represents the source claim faithfully.

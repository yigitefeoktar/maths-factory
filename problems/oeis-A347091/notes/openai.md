# OEIS A347091 review notes

## 2026-12-29 — statement review by gpt-6.2-sol

- [OEIS A347091](https://oeis.org/A347091) starts at index 1 and gives the sum of A332844 and A347090. Karttunen's comment identifies A030059 as the full set of zero positions, so the biconditional in `Claim` and its range `1 ≤ n` match the source.
- [OEIS A332844](https://oeis.org/A332844) sums the divisor sum `σ₁(d)` over the positive divisors `d` of `n` for which `n/d` is a square. Lean's natural-number quotient is exact here because the sum ranges over divisors. The terms are cast to integers before the inverse and addition.
- [OEIS A347090](https://oeis.org/A347090) gives the inverse's initial value 1 and the negative sum over divisors strictly below `n` for `n > 1`. The draft uses those same proper divisors. Starting the recursion with fuel `n` is sufficient: every recursive call reduces fuel by one and its argument from `n` to some `d ≤ n - 1`. Thus each call on a positive argument still has enough fuel to reach the base case.
- [OEIS A030059](https://oeis.org/A030059) consists of products of an odd number of distinct primes, exactly the conjunction of squarefreeness and odd finite prime-factor count. The draft's examples agree with the displayed data, including 1 being outside this set, 4 being excluded because it has a repeated prime, and 6 being excluded because it has two prime factors.

The draft faithfully represents the source. This session reviewed the statement only.

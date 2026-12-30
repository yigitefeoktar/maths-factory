## 2026-12-30 review, round 1

Compared the draft and the plain-English statement with the [OEIS entry](https://oeis.org/A371787), including the sequence definition, Peter Bala's formula, and the offset. There is no upstream Lean file.

- The offset is zero, so the quantifier over all natural numbers starts at the right index.
- The first sum includes both endpoints, from zero through the floor of half the index. Its range ensures both subtractions in the binomial coefficient have nonnegative results. The alternating sign and the sum are evaluated over the integers.
- The second sum includes both endpoints, from zero through the index. The upper binomial argument is negative only at index zero and summation index zero. Lean uses zero in that case, and both binomial conventions give one when the lower argument is zero.
- The examples for indices zero through three match the entry's initial values. Both sums encode the source as stated.

The draft is suitable for locking.

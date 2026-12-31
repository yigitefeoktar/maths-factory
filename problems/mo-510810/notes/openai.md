# OpenAI review notes for mo-510810

## Round 1

I compared the Lean draft and the plain-English statement with the original question. The marking predicate uses floor division for `h`, includes the block with `b < h` and `h ≤ c < m`, and uses the strict range `h < b < m` for the antidiagonal. In that range `b ≤ m - 1`, so natural-number subtraction gives the intended column `m - 1 - b`. For odd `m > 1`, `(0,h)` belongs to the block and lies outside the antidiagonal, so removing it from the block removes it from the full marked set. The odd rule then adds `(m - 1,h)`. At `m = 1` the two exceptional cells coincide and either choice leaves the only triple fixed. [MathOverflow 510810](https://mathoverflow.net/questions/510810/does-this-rule-always-produce-a-cycle-of-length-m3)

The transition looks at the last two entries, shifts them left, and appends the first entry or its successor modulo `m` as required. The orbit starting at `(0,0,0)` stays within the `m^3` valid residue triples for every positive `m`. A first return at step `m^3` is equivalent to visiting all of those triples once before returning, since a repeated state before the first return would force an earlier return. The Lean build passed, including the marking and transition examples, and `lock_statement.py` recorded the lock.

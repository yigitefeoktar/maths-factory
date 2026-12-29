# OpenAI notes for OEIS A392203

## 2026-12-29 — Statement review (round 1)

Compared `MathsFactory/OeisA392203/Statement.lean` with `problem.md` and [OEIS A392203](https://oeis.org/A392203). There is no upstream Lean file.

- The source series starts at degree 2. The draft uses integer coefficients and sets the coefficients at degrees 0 and 1 to zero. The inner series `X - A` therefore has zero constant coefficient and is valid for composition. The substitution example checks its orientation. The right-hand side is `X ^ 2 + X * A`, as in the source.
- The source presupposes an integer generating series. The draft makes existence explicit and requires the residue claim of any series satisfying the definition. The equation specifies a single series: in degree `k >= 2`, the term of index `k` on the left contributes `a(k)` with multiplier 1, and all other contributions on either side depend on smaller indices. In particular a change to `a(k)` inside `X - A` cannot affect degree `k` of an outer term of index at least 2.
- The even and odd indices are `2 * n` and `2 * n + 1` with `1 <= n`, starting at 2 and 3 respectively. Integer remainders modulo 8 of 1 and 3 express the source congruences. No natural-number subtraction or division is involved.
- The draft's Lean example tests composition direction. To check the first terms as well, a short independent Python calculation substituted the displayed coefficients `a(2)` through `a(8)` into the equation, truncating at degree 8. The two sides agreed throughout that range, and the coefficients had the stated residues.

The source lookup also surfaced [a trureturing page that reports a formal proof of the same congruence](https://www.trureturing.org/research/hanna-shift-square-mod-eight/). The review decision is based on OEIS. A later session can verify that lead and the existing local proof.

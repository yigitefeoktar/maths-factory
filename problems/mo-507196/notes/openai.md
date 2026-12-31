# mo-507196 review notes

## 2026-12-31 round 1

Compared the draft Lean statement and the problem description with [MathOverflow Statement 2](https://mathoverflow.net/questions/507196/which-if-any-of-these-sumset-inequalities-hold). There is no upstream Lean file.

- The universal quantifiers over `Finset ℝ` cover all finite real sets, including the empty set. The source gives no additional hypotheses.
- The scoped pointwise operations give the source's sumset and product set. Each product is counted once by `Finset.card`.
- The left side uses `A + B` multiplied by `A`, and the right side uses `B` multiplied by `A`. The inequality has the source's direction and allows equality. There are no offsets, natural-number subtraction, or division to check.
- The illustrative example uses these operations to obtain `{9, 12}` from the product of the sum `{1} + {2}` with `{3, 4}`.

Lean built the statement and its example. The lock command recorded the review and statement hash.

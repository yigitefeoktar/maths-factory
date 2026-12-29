# OpenAI notes for OEIS A319478

## 2026-12-29 - Round 1, statement review

Compared the draft with the [OEIS entry](https://oeis.org/A319478) and
`problem.md`. There is no upstream Lean statement.

- The OEIS offset is 0. The quantifier over natural numbers includes zero, and
  both least-base definitions use the strict lower bound `1 < b`, matching
  the search from base 2 in the source.
- For positive inputs, reversing Mathlib's little-endian `Nat.digits` gives
  the most-significant-first order used by PARI. Both versions give the
  carry-test digit list `[0]` at zero. The sum of digits of zero is zero.
- The digit list is nonempty, so checking each digit's square against the
  strict bound `b` is equivalent to checking the square of the maximum digit.
  The fold visits the digits from least to most significant, just as the
  PARI loop does. Its natural-number division computes the same Euclidean
  quotient for a positive base, and the next partial product, sum test, and
  terminal failure state match the loop.
- Both candidate sets are nonempty: `n ^ 2 + 2` makes the input and its square
  fit in one digit, so it is a witness for both. `Nat.find` still minimizes
  over all bases greater than 1. The final equality is between the two least
  bases, as in the source comment. The examples' indices and values agree
  with the published data, including `a(0) = 2` and `a(22) = 10`.

References for [PARI digit order](https://pari.math.u-bordeaux.fr/dochtml/html/Conversions_and_similar_elementary_functions_or_commands.html#digits),
[PARI integer division](https://pari.math.u-bordeaux.fr/dochtml/html/operators.html),
and [Mathlib's digit convention](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Nat/Digits/Defs.html).

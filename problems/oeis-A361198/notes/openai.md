# OEIS A361198 statement review

## Round 1 — 2026-12-29

Compared `Statement.lean` with the [A361198 entry](https://oeis.org/A361198), its tree diagram and March 2, 2025 comment, the [A082850 entry](https://oeis.org/A082850), and `problem.md`.

- Both entries start at index 1. `S` makes two copies of the preceding list and appends the new level. Its prefixes are nested, and `S n` has length `2^n - 1 ≥ n` for positive `n`, so `getD (n - 1) 0` reads the correct entry. The predicate for level membership excludes index 0.
- `Nat.count` counts strictly smaller labels on the same level. The resulting zero-based rank is paired by XOR with 1, and `Nat.nth` selects that rank in increasing order. This matches the displayed sibling pairs, including `1 ↔ 2`, `4 ↔ 5`, and `3 ↔ 6`.
- The digit weights start at 1 and follow `2^(i+1) - 1`. The digit predicate allows 2 only at the first nonzero position. Zero padding at the most significant end has no effect. `replaceLowest` skips initial zero digits and exchanges 1 and 2, so natural-number subtraction has the intended value.
- The existence clause makes explicit that the expansion in the source rule is available for every positive input. The rule applies to every representation satisfying the canonical digit condition, including zero-padded versions. The draft faithfully captures the claim.

Lean accepted the statement and its examples. The repository lock command built `MathsFactory.OeisA361198.Statement` and recorded the statement hash and reviewer.

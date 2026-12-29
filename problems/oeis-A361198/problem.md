---
id: oeis-A361198
title: A361198: sibling in the A082850 binary tree via skew-binary digits
kind: open
status: promising
priority: 7
score_obscurity: 3
score_small: 2
score_speed: 2
score_penalty: 0
source: OEIS A361198 (Remy Sigrist, empirical comment Mar 02 2025)
source_url: https://oeis.org/A361198
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA361198
answer:
statement: locked
statement_sha256: 4fd2e473d8eb89078e1c64e0bba0dfc710cf5d5231aba66ff48639a7ab9d0666
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-29
---
# A361198: sibling in the A082850 binary tree via skew-binary digits

## The problem in plain English

Consider a perfect infinite binary tree with nodes labeled with distinct positive integers where n appears at level A082850(n) and each level is filled from left to right; a(n) is the sibling of n. Here A082850 is: S(0) = {}, S(m) = {S(m-1), S(m-1), m}, sequence gives S(infinity) (1, 1, 2, 1, 1, 2, 3, ...). So the nodes of level L are the n with A082850(n) = L in increasing order, and siblings are the 1st and 2nd, 3rd and 4th, ... of each level. OEIS comment (Remy Sigrist, Mar 02 2025): 'Empirically: to compute a(n): replace the least significant nonzero digit in the skew-binary expansion of n, say d, by 3-d.' Claim to prove: for every n >= 1, a(n) equals n with the lowest nonzero digit d of its canonical skew-binary expansion (digit weights 2^(i+1)-1, digits 0/1 except the lowest nonzero digit, which may be 2) replaced by 3-d.

## Context

Data: 2, 1, 6, 5, 4, 3, 14, 9, 8, 13, 12, 11, 10, 7, 30, 17, 16, 21, 20, 19. Probe (experiments/oeis-A361198/claude/probe.py, 150 s): the rule matches the tree definition for every n <= 2^21 - 2. Proof sketch: induction on m over S(m) = S(m-1) S(m-1) m; positions in the second copy are w + n' with w = 2^(m-1) - 1, which adds a top skew digit 1, and the two level-(m-1) nodes w and 2w are siblings. A Statement.lean must define A082850, the level ordering (e.g. via Nat.nth) and canonical skew-binary digits, so the statement takes some care.

## Provenance

- Source: OEIS A361198 (Remy Sigrist, empirical comment Mar 02 2025) https://oeis.org/A361198
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: 1 OEIS reference, Sigrist 'Empirically' comment never proved; not on Left to Solve, agentic-conjectures, aiXiv or Epoch's list; short induction proof plan

## Status history

- 2026-12-29: added, status `untried`.
- 2026-12-29: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. A361198: Wrote a draft Statement.lean from scratch: S(m), A082850, the sibling map via Nat.nth/Nat.count with xor 1, and canonical skew-binary digits. The claim covers existence of an expansion plus Sigrist's rule. A complete Lean proof (ClaudeLemmas.lean plus Proof.lean) builds with lake and has no sorry, axiom or native_decide. tools/check.py fails only because the statement is still a draft, not locked, so this is not yet a verified result. A different family needs to review the statement.
- 2026-12-29: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Compared the draft with OEIS A361198 and A082850, checked the indexing and skew-binary digit rule, and locked the statement after Lean built it.

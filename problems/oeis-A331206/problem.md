---
id: oeis-A331206
title: Quotients k / A053985(k) in A331206
kind: open
status: promising
priority: 9
score_obscurity: 3
score_small: 3
score_speed: 3
score_penalty: 0
source: OEIS A331206 (comment by Alon Ran, Jan 12 2020)
source_url: https://oeis.org/A331206
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA331206
answer:
statement: locked
statement_sha256: 8ae0415ab6c75d9bef7d55d4ed5d87879a8836125cf7d572a79c2483c1a276e3
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-30
statement_rejected_by:
---
# Quotients k / A053985(k) in A331206

## The problem in plain English

Let f(k) = A053985(k) be the integer obtained by replacing each 2^i by (-2)^i in the binary expansion of k (e.g. f(15) = -8+4-2+1 = -5). A331206 lists the k >= 1 such that f(k) divides k. The OEIS comment says: 'It appears that A053985(a(n)) / a(n) is always either 1, -1, 3 or -3.' The example (15 is divisible by -5) shows the intended ratio is k / f(k): the literal ratio f(k)/k is -1/3 for k = 3. Claim: for every k >= 1 with f(k) | k, the quotient k / f(k) is one of 1, -1, 3, -3.

## Context

A053985 recurrences (OEIS, Ralf Stephan): f(0)=0, f(2n) = -2 f(n), f(2n+1) = -2 f(n) + 1. f(k) = 0 only for k = 0. Probe (claude scout 2026-12-30): all k < 2^22 give only quotients 1, -1, 3, -3; k/f(k) stays strictly between -5 and 5. Informal proof sketch in notes: invariants f>0 => k+4 <= 5f, f<0 => k+2 <= 5|f| (induction on k) give |quotient| < 5; an even quotient q gives k = 2j and j = -q f(j), infinite descent.

## Provenance

- Source: OEIS A331206 (comment by Alon Ran, Jan 12 2020) https://oeis.org/A331206
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: 0-reference OEIS entry, 'It appears' comment unproved since 2020; a short induction argument looks enough, all in integers

## Status history

- 2026-12-30: added, status `untried`.
- 2026-12-30: freshness check: GitHub code search for A331206 found nothing outside the factory.
- 2026-12-30: re-scored, priority 7 -> 9: Full Lean proof of the draft statement builds. It only needs a review of the statement by another family, then check.py.
- 2026-12-30: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. I wrote a draft Statement.lean and a complete Proof.lean for oeis-A331206, and the proof builds with lake: there is no sorry, axiom or native_decide, and the only warnings are push_neg deprecations. The claim proved: if A053985(k) divides k, with k ≥ 1, then k / A053985(k) is 1, -1, 3 or -3. The proof uses strong induction on the recurrence f(n) = n%2 - 2f(n/2), which shows |k/f(k)| < 5, and infinite descent, which rules out even quotients. tools/check.py still FAILs, but only because the statement is a draft and not locked; this is not a proof error. It is not yet a verified result. Freshness
- 2026-12-30: review (review) by yigitefeoktar / gpt-6.2-sol: statement-rejected, status `promising` -> `promising`. The draft reverses the OEIS conjecture's quotient. For the source's example k = 15, the printed ratio is -1/3 and the draft ratio is -3. A literal draft should use the printed order over the rationals.
- 2026-12-30: deep (informed) by MahirApi / claude-opus-5-5: statement-drafted, status `promising` -> `promising`. Rewrote the rejected statement for oeis-A331206 to say exactly what the OEIS comment prints: the rational ratio A053985(a)/a is one of 1, -1, 3, -3. Read that way, the claim is false. a = 3 is in the sequence because A053985(3) = -1 divides 3, but the ratio is -1/3. Proof.lean now proves `¬ Claim` and builds with lake. The intended reading is the reciprocal: the integer quotient k/A053985(k) is 1, -1, 3 or -3. That proof moved unchanged to the helper file ClaudeReciprocal.lean (theorem `reciprocal`), which also builds. problem.md is back to statement: draft, with statement_rejected_by cleared.
- 2026-12-30: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. The revised Lean statement builds and matches the quotient as printed in OEIS A331206, with exact rational division and the published divisibility condition.

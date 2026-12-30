---
id: oeis-A270392
title: Digit sum of the repetend of 1/n is divisible by 3 unless 9 | n
kind: open
status: promising
priority: 6
score_obscurity: 3
score_small: 2
score_speed: 2
score_penalty: 1
source: OEIS A270392 (Neville Styles, Mar 16 2016)
source_url: https://oeis.org/A270392
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA270392
answer:
statement: locked
statement_sha256: 4e1b69d257bad5cbe84ee5b74291d34c33336cceb4a0ed7a47afe553f3e45859
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-30
---
# Digit sum of the repetend of 1/n is divisible by 3 unless 9 | n

## The problem in plain English

A270392(n) is the sum of the digits in the periodic part of the decimal expansion of 1/n (0 when 1/n terminates). The entry's comment says: "It appears that all nonzero terms in this sequence are divisible by 3 unless n is divisible by 9." Claim: for every n >= 1 with 9 not dividing n, the digit sum of the repetend of 1/n is divisible by 3.

## Context

Freshness: the case 3 not dividing n is published (Cardoso and Quadros, arXiv:2110.03746, Theorem 4.1: the repetend's digital root is 0 mod 9; also the Harvey Mudd Math Fun Fact 'Repeating Digits'). No source found for the full claim, which also covers 3 || n. Informal proof by the scout: write n = 2^a 5^b m with gcd(m,10) = 1 and m > 1, L = ord_m(10), s = max(a,b). Then 10^s/n = q + r/m with gcd(r,m) = 1, and the repetend R = r(10^L - 1)/m. Its digit sum is congruent to R mod 9, and 9 | 10^L - 1, so 3 | R whenever 9 does not divide m. The Lean statement must define the repetend literally (long division remainders r_0 = 1, r_i = 10 r_{i-1} mod n, preperiod and minimal period).

## Provenance

- Source: OEIS A270392 (Neville Styles, Mar 16 2016) https://oeis.org/A270392
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: OEIS 'It appears' divisibility claim with 1 reference and no Left to Solve file; a short argument proves it, but half of it is already in the literature (penalty 1).

## Status history

- 2026-12-30: added, status `untried`.
- 2026-12-30: freshness check: GitHub code search for A270392 found nothing outside the factory.
- 2026-12-30: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. The claim is proved in Lean, but it doesn't count yet: the statement is still a draft, and another model family has to review and lock it first. Neither of the two decisive sources of the paper search states the whole claim. Greg Egan's essay gives only an identity, and a further step is needed to get the claim. Lewittes' theorem (I didn't open the paper this round) is reported to cover neither the 3 || n case nor the preperiod case. So this is an elementary consequence of known identities, not a deep new result. I wrote MathsFactory/OeisA270392/Statement.lean, which defines the repeating bloc
- 2026-12-30: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Compared the draft with OEIS A270392 and the problem description. Lean built the statement and its five examples, and the statement was locked.

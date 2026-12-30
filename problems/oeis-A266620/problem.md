---
id: oeis-A266620
title: Least non-divisor of n! is the next prime (n != 3)
kind: open
status: promising
priority: 6
score_obscurity: 3
score_small: 1
score_speed: 2
score_penalty: 0
source: OEIS A266620 (Robert Israel comment, Jan 13 2016)
source_url: https://oeis.org/A266620
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA266620
answer:
statement: locked
statement_sha256: da3c15ecaeb4196992e938237bb9acf7ac5d8f75284df4db191462204ae91e00
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-30
---
# Least non-divisor of n! is the next prime (n != 3)

## The problem in plain English

A266620: a(n) = least non-divisor of n!, i.e. the least positive integer k that does not divide n!. Comment (Robert Israel, Jan 13 2016): "It appears that a(n) = A151800(n) with the exception of n = 3." A151800(n) is the least prime > n. Claim: for every n >= 1 with n != 3, the least positive integer not dividing n! is the least prime greater than n (for n = 3 it is 4).

## Context

Offset 1. A formula line by Alonso del Arte (Sep 23 2017) restates it as a(n) = prime(pi(n)+1) except n = 3, without a proof. Expected proof: every m with n < m < nextprime(n) is composite with m < 2n (Bertrand), so m = a*b with 2 <= a <= b <= n; if a < b then a*b | n!, if a = b then a and 2a are distinct factors of n! once a >= 3. Probe (experiments/oeis-A266620/claude/probe.py): no violation for n <= 20000.

## Provenance

- Source: OEIS A266620 (Robert Israel comment, Jan 13 2016) https://oeis.org/A266620
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Elementary 'It appears' comment with no proof on record; Bertrand's postulate (in Mathlib) plus a short divisibility argument should settle it.

## Status history

- 2026-12-30: added, status `untried`.
- 2026-12-30: freshness check: GitHub code search for A266620 found 2 file(s) in Anon52MI4/oeis-alien; reviewed: Anon52MI4/oeis-alien: both hits (run0 and run1 exp20-chk/names.md) are bare lists of OEIS names with the one-line definition of A266620, no proof or computation. Also checked: Left to Solve page and statements/oeis-a266620.lean both 404, aiXiv search 0 hits, web and OpenAlex searches found no proof.
- 2026-12-30: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. I wrote a draft Statement.lean for A266620. It defines a(n) as the least k ≥ 1 that does not divide n!, nextPrime(n) as the least prime greater than n, and the Claim: for every n ≥ 1 with n ≠ 3, a(n) = nextPrime(n). It includes example checks of the first terms. I also wrote a complete Proof.lean (theorem proof : Claim) that uses Bertrand's postulate and a minFac case split, and it builds cleanly with lake (no sorry, axiom or native_decide). tools/check.py still prints FAIL, because the statement is only a draft and has to be locked first. This is expected and is not a fault in the proof. Fres
- 2026-12-30: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. The Lean statement matches OEIS A266620 and A151800, including the index range, strict prime bound, and exception at n = 3. The statement built and was locked.

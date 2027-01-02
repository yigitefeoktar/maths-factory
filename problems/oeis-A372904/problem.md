---
id: oeis-A372904
title: Is every k dividing the k-th central trinomial coefficient also a divisor of the k-th Motzkin number
kind: open
status: untried
priority: 7
score_obscurity: 3
score_small: 2
score_speed: 2
score_penalty: 0
source: OEIS A372904 (Amiram Eldar, May 16 2024)
source_url: https://oeis.org/A372904
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA372904
answer:
statement: missing
statement_sha256:
statement_author:
statement_author_person:
statement_reviewer:
claimed_by:
claimed_at:
verified_at:
updated: 2027-01-02
---
# Is every k dividing the k-th central trinomial coefficient also a divisor of the k-th Motzkin number?

## The problem in plain English

OEIS A372904 lists the numbers k that divide the k-th central trinomial coefficient T(k) = A002426(k) (the largest coefficient of (1 + x + x^2)^k; OEIS formula: T(n) = Sum_{k=0..n} binomial(n, 2k)*binomial(2k, k)). Its comment reads: 'Apparently a subsequence of A266969.' A266969 lists the integers k such that the Motzkin number A001006(k) is divisible by k (OEIS formula: M(n) = Sum_{k=0..floor(n/2)} binomial(n, 2k)*A000108(k), with A000108 the Catalan numbers). So the claim is: for every positive integer k, if k divides T(k) then k divides M(k).

## Context

Scout probe (experiments/oeis-A372904/claude/probe.py): the claim holds for all k <= 20000, and there the odd terms of A266969 are exactly the terms of A372904 (A372904 up to 3000: 1, 21, 387, 657; A266969: 1, 2, 21, 266, 387, 657, 1314). A short proof idea is in notes/claude.md: termwise, 2*(T(n) - M(n)) = n * Sum_{k>=1} binomial(n-1, 2k-1)*Catalan(k), and T(n) is always odd, so any k dividing T(k) is odd and then also divides M(k). No proof was found in the OEIS history, the literature search or the proof repositories.

## Provenance

- Source: OEIS A372904 (Amiram Eldar, May 16 2024) https://oeis.org/A372904
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: One-reference OEIS 'Apparently' comment from 2024; an elementary termwise binomial identity seems to settle it, and the Lean side only needs finite sums of binomials

## Status history

- 2027-01-02: added, status `untried`.
- 2027-01-02: freshness check: the search of GitHub, unindexed proof repos and Zenodo for A372904 found 1 hit(s) in lefttosolve2/open-math-agents; reviewed: lefttosolve2/open-math-agents: the only hit is proofs/OeisA115257...H1.lean, an irreducibility certificate for A115257 where 372904 occurs only inside hex data; nothing about A372904, trinomial or Motzkin numbers

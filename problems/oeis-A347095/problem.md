---
id: oeis-A347095
title: Pillai's function plus its Dirichlet inverse: are the zeros exactly A030059?
kind: open
status: promising
priority: 7
score_obscurity: 3
score_small: 2
score_speed: 2
score_penalty: 0
source: OEIS A347095
source_url: https://oeis.org/A347095
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA347095
answer:
statement: locked
statement_sha256: 1a7df96ebfd41cf68ba6f3ea88bfe6aae579ca22c0db9bac4823157c723459e5
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-28
---
# Pillai's function plus its Dirichlet inverse: are the zeros exactly A030059?

## The problem in plain English

A347095: 'Sum of Pillai's arithmetical function (A018804) and its Dirichlet inverse.' A018804(n) = Sum_{k=1..n} gcd(k, n); the Dirichlet inverse g (A101035) is g(1) = 1, g(n) = -Sum_{d|n, d<n} A018804(n/d) g(d) (the page's PARI DirInverseCorrect). Data: 2, 0, 0, 9, 0, 30, 0, 21, 25, 54, 0, 35, ... Comments (Antti Karttunen, Aug 2021): 'No negative terms in range 1 .. 2^20.' and 'Apparently, A030059 gives the positions of all zeros.' A030059: 'Numbers that are the product of an odd number of distinct primes.' The claim to settle: for n >= 1, A018804(n) + A101035(n) = 0 if and only if n is a product of an odd number of distinct primes.

## Context

Expected answer: true (and all terms are >= 0). P = A018804 = id * phi is multiplicative with P(p^e) = p^(e-1)((e+1)p - e); its inverse is g = (mu*id) * zeta * (mu*id), multiplicative with g(p) = 1 - 2p = -P(p) and g(p^e) = (p-1)^2 for e >= 2, which is < P(p^e). If n is squarefree with w prime factors, g(n) = (-1)^w P(n), so P(n) + g(n) = (1 + (-1)^w) P(n): zero iff w is odd. Otherwise some exponent is >= 2, so |g(n)| < P(n) and P(n) + g(n) > 0. The sibling entries A347091, A347093, A347239 (Karttunen, same day) carry the same remark and should fall to the same argument. Probe: n <= 30000, plus the prime-power formulas. Probe: experiments/oeis-A347095/claude/probe.py.

## Provenance

- Source: OEIS A347095 https://oeis.org/A347095
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: One reference; Karttunen's 2021 'Apparently' zero set unproved on the page (and on its siblings); not on Left to Solve, TrureTuring, agentic-conjectures, Epoch's list or aiXiv; multiplicativity plus a prime-power comparison proves it, and Mathlib has dirichletInverse

## Status history

- 2026-12-26: added, status `untried`.
- 2026-12-28: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. Drafted Statement.lean for A347095. It defines Pillai's function literally as the gcd sum, the inverse as Mathlib's dirichletInverse (the same recursion as the page's PARI), and A030059 as an odd-size set of primes whose product is n; the Claim is that P n + P^{-1} n = 0 iff n is in A030059, for n >= 1. Set statement: draft in problem.md. Wrote a complete Proof.lean (no sorry, axiom or native_decide) that builds: P = id*phi, P^{-1} = (mu*id)*((mu*id)*zeta), all multiplicative, H(p) = -P(p) and H(p^e) = (1-p)^2 < P(p^e) for e >= 2. check.py gives FAIL only because the statement is not locked ye
- 2026-12-28: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. The formal claim matches OEIS A347095, including its offset, inverse, and zero positions. Statement.lean built in Lean and was locked.

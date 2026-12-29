---
id: oeis-A347091
title: Sum of A332844 and its Dirichlet inverse: are the zeros exactly A030059?
kind: open
status: promising
priority: 6
score_obscurity: 2
score_small: 2
score_speed: 2
score_penalty: 0
source: OEIS A347091
source_url: https://oeis.org/A347091
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA347091
answer:
statement: locked
statement_sha256: e4a11ab7e1a0da948d416ffcad03056353b1863623a79fd60bc17618dedfd0ba
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-29
---
# Sum of A332844 and its Dirichlet inverse: are the zeros exactly A030059?

## The problem in plain English

A347091: 'Sum of A332844 and its Dirichlet inverse.' Here A332844 is 'Dirichlet g.f.: zeta(s) * zeta(s-1) * zeta(2*s)' (the entry's PARI: A332844(n) = sumdiv(n,d, issquare(n/d) * sigma(d))) and A347090 is its Dirichlet inverse, so a(n) = A332844(n) + A347090(n), n >= 1. Data: 2, 0, 0, 9, 0, 24, 0, 21, 16, 36, 0, 28, ... Comment on the page (Antti Karttunen, Aug 2021): 'Apparently, A030059 gives the positions of all zeros.' (A030059: 'Numbers that are the product of an odd number of distinct primes.') The page already states a(A030059(n)) = 0. The claim to settle: for every n >= 1, a(n) = 0 if and only if n is squarefree with an odd number of prime factors (the "if" half is the stated formula; the open half is "only if").

## Context

Expected answer: true. f = A332844 = 1 * id * 1_squares is multiplicative with Bell series 1/((1-x)(1-px)(1-x^2)), so its inverse g is multiplicative with g(p) = -(p+1), g(p^2) = p-1, g(p^3) = p+1, g(p^4) = -p, g(p^e) = 0 for e >= 5. For e >= 2, |g(p^e)| < f(p^e) (f(p^2) = p^2+p+2, f(p^3) = p^3+p^2+2p+2, f(p^4) > p), while g(p) = -f(p). So off the squarefree numbers |g(n)| < f(n) and a(n) > 0; on squarefree n with k prime factors a(n) = (1 + (-1)^k) f(n). Probe: n <= 10^5.

## Provenance

- Source: OEIS A347091 https://oeis.org/A347091
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Two references; Karttunen's 'Apparently' zero-set claim (2021) unproved on the page; not on Left to Solve, TrureTuring, agentic-conjectures, Epoch's list, aiXiv or GitHub code search; a short multiplicative-function argument settles it

## Status history

- 2026-12-26: added, status `untried`.
- 2026-12-29: screen (blind) by MahirApi / claude-opus-5-5: partial, status `untried` -> `promising`. Complete Lean proof of Claim (zeros of A347091 are exactly A030059) in ClaudeAux.lean + Proof.lean; lake build MathsFactory.OeisA347091.Proof succeeds with no sorry/axiom/native_decide, but tools/check.py FAILs only because Statement.lean is still draft (needs another family's review/lock).
- 2026-12-29: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Matched the draft to the four OEIS entries, verified the statement builds in Lean, and locked it for proof verification in a later session.

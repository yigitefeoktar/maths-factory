---
id: oeis-A371787
title: Bala's binomial-sum formula for A371787
kind: open
status: promising
priority: 6
score_obscurity: 2
score_small: 2
score_speed: 2
score_penalty: 0
source: OEIS
source_url: https://oeis.org/A371787
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA371787
answer:
statement: locked
statement_sha256: 50bdc6f88466a3c1402327b07701f2b6de870a38ef74df6f6b3b6936e470ed39
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-30
---
# Bala's binomial-sum formula for A371787

## The problem in plain English

A371787 is defined by a(n) = Sum_{k=0..floor(n/2)} (-1)^k * binomial(5*n-k, n-2*k) (offset 0; terms 1, 5, 44, 441, 4675, 51129, ...). Peter Bala's formula comment (Jun 04 2024) reads exactly: 'It appears that a(n) = Sum_{k = 0..n} binomial(3*n+2*k-1, k).' Prove that for every n >= 0, Sum_{k=0..floor(n/2)} (-1)^k C(5n-k, n-2k) = Sum_{k=0..n} C(3n+2k-1, k) (with C(-1,0) = 1 for n = 0, k = 0), or find an n where they differ.

## Context

Probe (experiments/oeis-A371787/claude/probe.py, under a second): the identity holds for 0 <= n <= 400, and the two-parameter version Sum_j (-1)^j C(m+2n-j, n-2j) = Sum_{k=0..n} C(m+2k-1, k) holds for 1 <= m <= 60, 0 <= n <= 60, so the claim is the special case m = 3n of a general identity that induction on n (Pascal's rule) or the generating function [x^n] 1/((1-x+x^2)(1-x)^(m+n)) should prove. Freshness (2026-12-30): OEIS entry and history (no proof, last edit Nov 2025), Left to Solve statements/proofs 404, agentic-conjectures 404, aiXiv no hit, OpenAlex and web searches under 'A371787 binomial(3n+2k-1,k)' and 'partial sum binomial(m+2k-1,k) alternating binomial(m+2n-j,n-2j) 1/(1-x+x^2)' found nothing; Sela Fried's arXiv:2607.24832 does not list it.

## Provenance

- Source: OEIS https://oeis.org/A371787
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Bala 'It appears' binomial identity; holds numerically and generalises to a two-parameter identity provable by elementary induction.

## Status history

- 2026-12-30: added, status `untried`.
- 2026-12-30: freshness check: GitHub code search for A371787 found nothing outside the factory.
- 2026-12-30: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. I wrote Statement.lean as a draft (statement_author claude-opus-5-5) and a complete Proof.lean of Bala's identity, a(n) = Sum_{k=0..floor(n/2)} (-1)^k C(5n-k, n-2k) = Sum_{k=0..n} C(3n+2k-1, k). Both build with lake and the proof uses no sorry. check.py still fails, but only because the statement must be locked first; this is not a verified result yet. The proof is elementary. S(M,n) = Sum_j (-1)^j C(M-j, n-2j) satisfies S(M,0) = 1, S(M,1) = M and S(M,n+2) = C(M,n+2) - S(M-1,n). From these three facts I derived Pascal's rule for n <= N. That gives S(m+2n,n) = Sum_{k<=n} C(m+2k-1,k) for every m
- 2026-12-30: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Matched both sums, the zero offset, and the zero-index binomial convention to OEIS A371787. The Lean statement built and was locked.

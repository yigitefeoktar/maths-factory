---
id: mo-487169
title: Is the period of a(n)=(n-1)a(n-1)+a(n-2) mod N always N or 2N?
kind: open
status: untried
priority: 7
score_obscurity: 3
score_small: 2
score_speed: 2
score_penalty: 0
source: MathOverflow 487169
source_url: https://mathoverflow.net/questions/487169/on-the-period-of-an-n-1an-1an-2-modulo-n
upstream:
upstream_theorem:
lean_module: MathsFactory.Mo487169
answer:
statement: missing
statement_sha256:
statement_author:
statement_author_person:
statement_reviewer:
claimed_by: yigitefeoktar | claude-opus-5-5 | claude3
claimed_at: 2027-01-02T09:25:49Z
verified_at:
updated: 2027-01-02
---
# Is the period of a(n)=(n-1)a(n-1)+a(n-2) mod N always N or 2N?

## The problem in plain English

Quoted from the question: "Define the linear recurrence with polynomial coefficients a(0)=0, a(1)=1, a(n)=(n-1)a(n-1)+a(n-2). It is A001040 [...] Let N be positive integer. Conjecture 1: The period of a(n) mod N is either N or 2N. Define b(n)=a(2n). Conjecture 2: The period of b(n) mod N is N if N is odd." Claim to formalize: for every N >= 1, the least p > 0 with a(n+p) = a(n) (mod N) for all n >= 0 is N or 2N; and for every odd N >= 1, the least p > 0 with b(n+p) = b(n) (mod N) for all n >= 0 is N. (The question also asks, as Q1, whether a(m) mod N is computable in polylog(m) time; that part is not a precise claim and is left out.)

## Context

Asked 2025-02-04 by joro on MathOverflow (116 views, score 1, no answers and no comments when fetched 2027-01-02). a(n) mod N is purely periodic because the recurrence has leading coefficient 1 (Banderier-Baril-Dos Santos, quoted as Theorem 1 of arXiv:1903.01986, which studies a different sequence). Probe: experiments/mo-487169/claude/probe.py confirms both conjectures, and the matrix identity X S X = S (mod N) below, for every N <= 2000 (an earlier run checked N <= 4000). Informal proof sketches (not in Lean) are in problems/mo-487169/notes/claude.md: any period p satisfies p*a(1) = 0 (mod N), so N | p; and with M_k = [[k,1],[1,0]], X = M_{N-1}...M_1, S = M_0, the reduction M_{N-k} = -J M_k J (mod N), J = diag(1,-1), plus symmetry of M_k and X^T R X = det(X) R give X S X = S, so (S X)^2 = I and 2N is a period. For Conjecture 2, a three-term recurrence for b and a first-order expansion at p = q^(e-1) rule out a proper period modulo each odd prime power.

## Provenance

- Source: MathOverflow 487169 https://mathoverflow.net/questions/487169/on-the-period-of-an-n-1an-1an-2-modulo-n
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Precise unanswered MO conjecture (116 views, no comments) about periods of an explicit recurrence mod N; short informal proofs of both parts found during the scout, so a Lean proof looks within reach.

## Status history

- 2027-01-02: added, status `untried`.

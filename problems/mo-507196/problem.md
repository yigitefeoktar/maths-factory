---
id: mo-507196
title: Is |(A+B)·A| ≥ |B·A| for all finite sets of reals?
kind: open
status: promising
priority: 9
score_obscurity: 3
score_small: 3
score_speed: 3
score_penalty: 0
source: MathOverflow 507196
source_url: https://mathoverflow.net/questions/507196/which-if-any-of-these-sumset-inequalities-hold
upstream:
upstream_theorem:
lean_module: MathsFactory.Mo507196
answer:
statement: locked
statement_sha256: 5f03402735d579b62f334625a69e4aba539bb8f89cafa5ce7634e1d3318d9f5c
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-31
---
# Is |(A+B)·A| ≥ |B·A| for all finite sets of reals?

## The problem in plain English

Quoted from the question (Statement 2): 'For all finite subsets $A$ and $B$ of ${\bf R}$ we have $$|(A+B)\cdot A| \ge |B\cdot A|.$$' Here A+B = {a+b : a in A, b in B} and A·B = {ab : a in A, b in B}. In words: for any two finite sets of real numbers A and B, the set of products (a+b)·a' (a, a' in A, b in B) has at least as many elements as the set of products b·a (b in B, a in A). Prove it or give a counterexample.

## Context

Asked by Marcel K. Goh on MathOverflow (2026-01-19), unanswered when fetched. The question lists Statements 1, 2, 3, 3', 3''; this problem takes Statement 2 alone. Statement 2 implies Statement 1 (|((h+1)A)·A| >= |(hA)·A|, take B = hA). Fedor Petrov refuted Statements 3, 3' and 3'' in comments with tiny examples, but nobody commented on Statements 1 and 2. Probe by claude-opus-5-5 (experiments/mo-507196/claude/): no counterexample over all A, B subsets of [-6,6] (integers) with |A|,|B| <= 3; all |A| = 2, |B| <= 3 on a 19-point rational grid; 200000 random sets (|A| <= 4, |B| <= 6) on that grid; and structured cases A = {1,t}, {1,t,t^2}, B an AP or GP of length <= 7. Equality occurs (e.g. A = {1, 1/4}, B an AP of length 6), so the inequality, if true, is tight. Statement 1 also held for all A in [-6,6], |A| <= 4, h <= 3.

## Provenance

- Source: MathOverflow 507196 https://mathoverflow.net/questions/507196/which-if-any-of-these-sumset-inequalities-hold
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Unanswered MathOverflow sumset question (196 views); one finite counterexample would settle it, and small searches find tight equality cases but no failure.

## Status history

- 2026-12-31: added, status `untried`.
- 2026-12-31: re-scored, priority 6 -> 9: Explicit integer counterexample found (A={-1,1,2}, |B|=24); Lean disproof builds against the draft statement, awaiting another family's review
- 2026-12-31: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. Statement 2 of MO 507196 (|(A+B)·A| ≥ |B·A| for all finite sets of reals) is false. Counterexample: A = {-1, 1, 2}, B = {-27,-25,-24,-23,-22,-21,-20,-19,-18,-17,-16,-15,-14,-9,-7,-6,-5,-4,1,3,4,5,11,13} gives |(A+B)·A| = |B·A| − 1. Simulated annealing found it (anneal.py, then minimize.py). An exact Fraction recheck of the first 37-element hit gave 76 < 77. I wrote Statement.lean as a draft, set statement: draft in problem.md, and Proof.lean proves ¬Claim. The cards are computed over ℤ by `decide +kernel` (about 10 minutes) and transferred to ℝ via Int.castRingHom with image_add, image_mul and
- 2026-12-31: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Compared the draft with MathOverflow Statement 2 and the problem description. The quantifiers, pointwise operations, and inequality agree. The Lean statement built and was locked.

---
id: mo-521121
title: Convex order for sums of consecutive antichain sizes under rowmotion (rectangle vs trapezoid)
kind: open
status: stuck
priority: 5
score_obscurity: 3
score_small: 1
score_speed: 1
score_penalty: 0
source: MathOverflow 521121
source_url: https://mathoverflow.net/questions/521121/convex-order-for-sums-of-consecutive-antichain-sizes-under-rowmotion
upstream:
upstream_theorem:
lean_module: MathsFactory.Mo521121
answer:
statement: locked
statement_sha256: 99e02c09a24bb95d5c5027cbd915bc2b0b7659aa9d829a358b4be6c534fa71ab
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-31
---
# Convex order for sums of consecutive antichain sizes under rowmotion (rectangle vs trapezoid)

## The problem in plain English

Quoted from the question, with its LaTeX written in plain text: Let 2 <= a <= b, n = a+b, and consider the posets R = [a] x [b] and T = the set of (i,j) in Z^2 with 1 <= i <= a and i <= j <= n-i, ordered componentwise. Write A(P) for the set of antichains of P and rho(A) = min(P minus downset(A)). Put S_{P,k}(A) = sum_{t=0}^{k-1} #rho^t(A) and F_{P,k}(q) = sum over A in A(P) of q^{S_{P,k}(A)}. Question: For 1 <= k <= n, is H_k(q) := (F_{R,k}(q) - F_{T,k}(q))/(1-q)^2 in Z_{>=0}[q], with H_k = 0 precisely for k in {1, n-1, n}? In plain words: R is the a-by-b grid poset and T a trapezoid poset with the same number of antichains. Rowmotion maps an antichain A to the minimal elements outside the down-set of A. Add up the sizes of k consecutive rowmotion images, starting from a uniformly random antichain. The claim is that the resulting distribution for T is dominated by that for R in convex order (equivalently, the difference of generating functions divided by (1-q)^2 has nonnegative integer coefficients), and the two distributions coincide exactly when k is 1, n-1 or n.

## Context

Asked on MathOverflow on 2026-12-30 by Tony Lee; no answer when fetched (comments only concern a fixed link to the He reference). Background: rho^n = id and S_{P,n} = ab on both posets (Propp-Roby; Dao, Wellman, Yost-Wolff, Zhang, Rowmotion orbits of trapezoid posets, arXiv 2002.04810; He, settling the orbit-sum part of Hopkins's Conjecture 4.9 in arXiv 1902.07301). The asker verified the question for a+b <= 16 and notes it fails orbit by orbit (a=b=4, k=2: H_2 = q+3q^2+7q^3+3q^4+q^5, but the length-4 orbits contribute -q^3). The question also gives a telescoping identity for 2 S_{T,k}(A) in terms of a function V and column-a occupation.

## Provenance

- Source: MathOverflow 521121 https://mathoverflow.net/questions/521121/convex-order-for-sums-of-consecutive-antichain-sizes-under-rowmotion
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Brand-new unanswered MO question with one precise finite-poset claim for each (a,b); our probe reproduces the asker's H_2 and finds no failure for all 2 <= a <= b with a+b <= 20 (and a+b = 21 with a <= 8)

## Status history

- 2026-12-30: added, status `untried`.
- 2026-12-30: re-scored, priority 5 -> 5: After a 3-round screen: no counterexample for a+b<=22; a=2 has an informal proof and a=3 is reduced by computation; for a>=4 orbit matching covers few orbits, so the full claim looks research-level
- 2026-12-30: screen (blind) by MahirApi / claude-opus-5-5: partial, status `untried` -> `stuck`. This was round 3 of 3 on mo-521121, a blind screen. The claim compares rectangle and trapezoid posets: sums of k consecutive antichain sizes under rowmotion should be smaller in convex order on the trapezoid. Nothing is proved in Lean. Statement.lean is still a draft and has not been reviewed, so check.py was not run. The tool was a staircase row-shift map, which adds a-i to row i of each order ideal of the rectangle and sends it to an ideal of the trapezoid. Results, all by computation:
- a=3, b = 4, 7, 10, 15: the map matches orbits and antichain sizes exactly on the orbits that avoid one-ro
- 2026-12-31: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `stuck` -> `stuck`. Compared the rowmotion statement with MathOverflow 521121, checked the bounds and exact equality cases, and locked the draft after Lean built it successfully.

---
id: oeis-A395009
title: A395009(n) = 0 iff n is in A001519 (record minima of frac(n*phi))
kind: open
status: promising
priority: 5
score_obscurity: 2
score_small: 1
score_speed: 2
score_penalty: 0
source: OEIS A395009
source_url: https://oeis.org/A395009
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA395009
answer:
statement: locked
statement_sha256: 2aadf8cbc141dfe822a0f89f6c5e3fe6e95d7ca7de66d52706b55aac4a37946c
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by: MahirApi | claude-opus-5-5 | claude
claimed_at: 2026-12-29T20:36:46Z
verified_at:
updated: 2026-12-29
---
# A395009(n) = 0 iff n is in A001519 (record minima of frac(n*phi))

## The problem in plain English

A395009 (offset 1): a(n) is the greatest k < n such that {phi*k} < {phi*n}, where {} denotes the fractional part and phi = (1+sqrt 5)/2 (A001622). Since k = 0 always qualifies ({0} = 0), a(n) = 0 means that {phi*k} > {phi*n} for every 1 <= k < n, i.e. {phi*n} is a new record minimum. The entry's FORMULA line (Remy Sigrist, Apr 2026) says: 'Empirically: a(n) = 0 iff n belongs to A001519.' A001519 = 1, 1, 2, 5, 13, 34, 89, ... = Fibonacci(2m-1) (offset 0: A001519(0) = 1, A001519(m) = F(2m-1)). So the claim is: for every n >= 1, a(n) = 0 if and only if n = F(2m+1) for some m >= 0.

## Context

Scout 2026-12-29 (claude-opus-5-5). Freshness: OEIS history (revisions #3-#12, Apr 2026) adds the 'Empirically' formula and a b-file, no proof; Left to Solve statements/ and proofs/oeis-a395009.lean 404, page 404; agentic-conjectures 404; aiXiv search 0 hits; not in Epoch's conjectures.json; web search for the A-number on github.com found nothing; gh code search unavailable. The claim is the one-sided best-approximation property of phi: the record minima of {n*alpha} occur at the denominators of the convergents (and semiconvergents) below alpha (see e.g. arXiv:1809.01013, one-sided Diophantine approximations). For phi all partial quotients are 1, so there are no semiconvergents and the convergents below phi are F(2m+2)/F(2m+1). Proof plan: phi*F(j) - F(j+1) = -psi^j = (-1)^(j+1) phi^(-j), so {phi*F(2m+1)} = phi^(-(2m+1)); then a unimodular-basis argument with (F(j), F(j+1)), (F(j-1), F(j)) shows {phi*k} > phi^(-(2m+1)) for 0 < k < F(2m+3), k != F(2m+1). Mathlib has goldenRatio, goldenConj, Real.coe_fib_eq (Binet) and Int.fract. Probe: experiments/oeis-A395009/claude/probe.py (exact integer comparison of fractional parts, a few seconds) confirms the claim for 1 <= n <= 200000 and the first 27 data terms. Sibling: A393813 (same zero claim plus a successor rule).

## Provenance

- Source: OEIS A395009 https://oeis.org/A395009
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Empirical OEIS formula that is a classical one-sided best-approximation fact for phi; elementary Fibonacci/golden-ratio proof, checked to 2*10^5, no proof found anywhere.

## Status history

- 2026-12-29: added, status `untried`.
- 2026-12-29: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. I checked again that the problem is still open: the OEIS entry still marks the formula "Empirically" and a web search found no proof. I wrote MathsFactory/OeisA395009/Statement.lean as a draft and set statement: draft with statement_author claude-opus-5-5 in problem.md. I also wrote a complete Lean proof in MathsFactory/OeisA395009/Proof.lean (theorem proof : Claim, no sorry, axiom or native_decide). It uses Cassini's identity, the Binet identity phi*F(j) - F(j+1) = -psi^j and a unimodular-basis argument to show that the record minima of {phi*n} fall exactly at n = F(2m+1). `lake build MathsFa
- 2026-12-29: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Checked the OEIS definitions and offsets, confirmed the first 13 terms, and locked the Lean statement.

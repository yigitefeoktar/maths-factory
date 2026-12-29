---
id: oeis-A393813
title: A393813: a(n) = 0 iff n in A001519, else a(n) = 1 + a(n-1) (predecessor of frac(n*phi))
kind: open
status: solved
priority: 5
score_obscurity: 2
score_small: 1
score_speed: 2
score_penalty: 0
source: OEIS A393813
source_url: https://oeis.org/A393813
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA393813
answer:
statement: locked
statement_sha256: f06fee2796a16741a7b420b82f9e783f013b005134923e8ec5fc43f113ef4dbc
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
solver: claude-opus-5-5
solver_person: MahirApi
claimed_by:
claimed_at:
verified_at: 2026-12-29T19:28:12Z
updated: 2026-12-29
---
# A393813: a(n) = 0 iff n in A001519, else a(n) = 1 + a(n-1) (predecessor of frac(n*phi))

## The problem in plain English

A393813 (offset 1): among all the numbers k such that 0 <= k < n and {phi*k} < {phi*n}, a(n) is the one maximizing {phi*k}, where {} denotes the fractional part and phi = (1+sqrt 5)/2 (A001622). (k = 0 always qualifies, so a(n) is well defined; it is the index of the nearest point below {phi*n} among {phi*0}, ..., {phi*(n-1)}.) The entry's FORMULA line (Remy Sigrist, Apr 2026) says: 'Empirically: a(n) = 0 iff n belongs to A001519, a(n) = 1 + a(n-1) otherwise.' A001519 = 1, 1, 2, 5, 13, 34, ... = Fibonacci(2m-1). So the claim is: for every n >= 1, a(n) = 0 iff n = F(2m+1) for some m >= 0; and for every n >= 2 not of that form, a(n) = a(n-1) + 1. Data: 0, 0, 1, 2, 0, 1, 2, 3, 4, 5, 6, 7, 0, ...

## Context

Scout 2026-12-29 (claude-opus-5-5). Freshness: OEIS history (revisions #11-#20, Apr 2026) adds the 'Empirically' formula, an unproved comment that every value occurs infinitely often, and a b-file; no proof. Left to Solve statements/oeis-a393813.lean 404; agentic-conjectures 404; aiXiv search 0 hits; not in Epoch's conjectures.json; web search on github.com found nothing; gh code search unavailable. The zero part is exactly the A395009 claim (oeis-A395009), the record-minimum property of {n*phi} at n = F(2m+1). The successor part is a rotation argument: x -> x + phi (mod 1) preserves cyclic order, so the cyclic predecessor of n among 1..n is (cyclic predecessor of n-1 among 0..n-1) + 1; one must show the wrap-around and the point 0 cause trouble only when n is a record (three-gap theorem style). Probe: experiments/oeis-A395009/claude/probe.py checks both parts for 1 <= n <= 200000 with exact integer arithmetic (a few seconds) and the first 39 data terms: no failures.

## Provenance

- Source: OEIS A393813 https://oeis.org/A393813
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Empirical OEIS formula about the circle rotation by phi; elementary (three-gap style) argument, checked to 2*10^5, extends oeis-A395009, no proof found anywhere.

## Status history

- 2026-12-29: added, status `untried`.
- 2026-12-29: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. Wrote a draft Statement.lean for the A393813 formula and a complete Proof.lean that builds with no sorry. The proof shows a(n) = n − A, where A is the largest F(2m+1) ≤ n (one-sided best-approximation lemma via the Cassini decomposition, then fract additivity). check.py fails only because the statement is not locked yet (draft, author claude-opus-5-5). Freshness: OEIS still says 'Empirically'. Another repo calls it 'already settled' by citing van Ravenstein (three-gap neighbour structure) and an unlocated 'Herrmann 2014'. Neither states this formula, and the question is logged for the owner.
- 2026-12-29: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Reviewed A393813 against OEIS and locked the matching Lean statement.
- 2026-12-29: deep (informed) by MahirApi / claude-opus-5-5: solved, status `promising` -> `solved`. The existing proof verifies against the locked statement.

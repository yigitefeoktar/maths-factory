---
id: oeis-A400369
title: Minimum vertices for exactly n triangles: a(n) >= a(k)-1 for k < n
kind: open
status: promising
priority: 4
score_obscurity: 2
score_small: 1
score_speed: 2
score_penalty: 1
source: OEIS A400369 (comment by Pontus von Brömssen, Oct 2026)
source_url: https://oeis.org/A400369
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA400369
answer:
statement: locked
statement_sha256: c00348cac6fc00334449d995a5b5e66592be659b168b927ce8bbf41249caf866
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-31
---
# Minimum vertices for exactly n triangles: a(n) >= a(k)-1 for k < n

## The problem in plain English

Let a(n) be the minimum number of vertices of a simple undirected graph with exactly n triangles (n >= 1). OEIS A400369 says: "It appears that a(n) >= a(k)-1 for all k < n." Equivalent form (checked in the scout notes): for every m >= 3, every t with 1 <= t <= C(m,3) is the number of triangles of some graph on m+1 vertices.

## Context

Related literature: T. Kittipassorn and K. Popielarz, How many triangles can a graph have?, Bull. Austral. Math. Soc. (2024), prove that every natural number below C(n,3) - (sqrt(2)+o(1)) n^(3/2) is a triangle count on n vertices. Since C(n,3) - C(n-1,3) = C(n-1,2) ~ n^2/2, this gives the conjecture for all large n with an unspecified threshold, but not for all n. The OEIS entry does not cite the paper. A complete proof for all m (an explicit construction plus a finite check) would settle the OEIS conjecture.

## Provenance

- Source: OEIS A400369 (comment by Pontus von Brömssen, Oct 2026) https://oeis.org/A400369
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: 0-ref OEIS conjecture (Oct 2026), not on Left to Solve; reduces to an explicit graph construction; asymptotic case known from Kittipassorn-Popielarz 2024

## Status history

- 2026-12-30: added, status `untried`.
- 2026-12-30: freshness check: GitHub code search for A400369 found 17 file(s) in lefttosolve2/open-math-agents; reviewed: lefttosolve2/open-math-agents: all 17 hits are proof-attempt files for oeis-a305884 (lexicographically first squares with no subset summing to a square), a different problem; the files now 404 even at the listed commit, so the match is a stray string, not a triangle-count result
- 2026-12-31: screen (blind) by MahirApi / claude-opus-5-5: partial, status `untried` -> `promising`. I checked the conjecture by computation for every graph size from 4 to 450 vertices. There is still no Lean proof, and the statement is still an unreviewed draft. The claim is that every number of triangles t up to C(n-1,3) can be realised by some graph on n vertices. Compared with round 2, the check now needs only interval bounds, not complete lists of values. A new script, intervals2.py, lists the triangle counts of two explicit graph families. Family B is K_{n-2} plus two extra vertices, giving one interval per (a,b). Family S is K_n with a spider and a matching removed, giving one interval
- 2026-12-31: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Compared the triangle count, minimum vertex count, index bounds, and inequality with OEIS A400369. The Lean statement and its examples compiled, and the statement was locked.

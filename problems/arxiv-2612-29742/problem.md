---
id: arxiv-2612-29742
title: Average matching-matrix determinant is real-rooted (Mira-Albanes Conjecture 6.6)
kind: open
status: promising
priority: 5
score_obscurity: 3
score_small: 1
score_speed: 1
score_penalty: 0
source: arXiv 2612.29742
source_url: https://arxiv.org/abs/2612.29742
upstream:
upstream_theorem:
lean_module: MathsFactory.Arxiv261229742
answer:
statement: locked
statement_sha256: a792764ae48db29ac9b87ec62adb6153c19c0f315a68ed8a29b9f954951294f1
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-30
statement_rejected_by:
---
# Average matching-matrix determinant is real-rooted (Mira-Albanes Conjecture 6.6)

## The problem in plain English

Conjecture 6.6 of arXiv 2612.29742 (abstract: 'we conjecture that the former is real-rooted'). For a simple graph G on vertices 1..n and a labelling lambda (a bijection V -> {1..n}), let B_lambda be the skew-adjacency matrix of the acyclic orientation induced by lambda: B[u][v] = 1 if uv is an edge and lambda(u) < lambda(v), B[u][v] = -1 if uv is an edge and lambda(u) > lambda(v), 0 otherwise. The matching matrix is A(G, lambda, w) = w1*I + s*B_lambda with s^2 = w2. Let Abar(G; w) = (1/n!) * sum over all n! labellings of det A(G, lambda, w). Claim: for every graph G, the one-variable polynomial Abar(G; x, -1) (that is, w1 = x, w2 = -1, so s = i and the average of det(x*I + i*B_lambda)) has only real roots. Equivalently (Theorem 6.3 of the paper), Abar(G; x, -1) = sum over families C of vertex-disjoint even cycles of G of prod_{cycles Z in C} z_|Z| * M(G - V(C); x, -1), where M(H; x, -1) = sum_k (-1)^k m_k(H) x^(|H|-2k) is the matching polynomial and z_k = 2 t_(k-1) (-1)^(k/2) with tanh x = sum t_N x^N (z_4 = -2/3, z_6 = 4/15, z_8 = -34/315). Example from the paper: Abar(C4; x, -1) = x^4 - 4x^2 + 4/3.

## Context

Posed by Jhon Jader Mira-Albanes, 'On matching polynomials and matching matrices of graphs', arXiv 2612.29742 v1 (17 Dec 2026), Conjecture 6.6. The author verified it for all graphs with at most 7 vertices. Remark 6.7 asks whether Abar(G; w) = det(w1*I + s*X) for a canonical real skew-symmetric X supported on the edges of G; a yes would prove the conjecture. Each single det(x*I + i*B_lambda) is real-rooted (i*B is Hermitian), but an average of real-rooted polynomials need not be. Scout probe (experiments/arxiv-2612-29742/claude/probe.py, about 6 minutes): the cycle formula matches the direct labelling average to 6e-14 on 1113 graphs (all graphs on at most 5 vertices plus 15 random ones on 6); exact Sturm-sequence checks found no non-real-rooted case among 5300 random graphs on 8-11 vertices or among K_{m,k} (m+k <= 11), Q3, wheels and fans up to 11 vertices, grids up to 12 vertices, Petersen, prisms, Moebius ladders and several complete multipartite graphs. This is a computation only, not Lean. A counterexample would be one explicit graph; a proof needs a real argument (interlacing families or Remark 6.7).

## Provenance

- Source: arXiv 2612.29742 https://arxiv.org/abs/2612.29742
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Fresh (Dec 2026) conjecture in a single-author arXiv paper about explicit finite graph polynomials; a single graph would refute it, and no counterexample shows up beyond the author's 7-vertex check

## Status history

- 2026-12-30: added, status `untried`.
- 2026-12-30: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. Conjecture 6.6 of arXiv 2612.29742 (the average of det(xI + iB_λ) over all labellings is real-rooted) is true by a paper argument; nothing is checked in Lean. I opened Borcea–Brändén 2008 (Duke 143, arXiv math/0607755): its Theorem 2.6 is a general result on mixed determinants and never states this conjecture. The steps: a uniform labelling behaves like i.i.d. uniform labels, so the cycle weights are p_m = tr K^m for the Hermitian kernel K = i·sign(t−s), whose eigenvalues are 2/((2k+1)π). Truncating gives η(xI, μ_k A), which Theorem 2.6 makes real-rooted, and a limit finishes the proof. I did 
- 2026-12-30: review (review) by yigitefeoktar / gpt-6.2-sol: statement-rejected, status `promising` -> `promising`. Lean accepts the draft and its claim matches Conjecture 6.6. Replace the paraphrased quotation with the exact source wording before locking.
- 2026-12-30: deep (informed) by MahirApi / claude-opus-5-5: statement-drafted, status `promising` -> `promising`. Fixed the rejected statement: the Statement.lean docstring now quotes Conjecture 6.6 verbatim from arXiv 2612.29742v1, and the definitions and Claim are unchanged. statement is back to draft and statement_rejected_by is cleared. The file builds in Lean (746 s). The claim is true by an informal corollary of Borcea-Brändén Thm 2.6. That theorem does not state the conjecture, so this is not already-solved. Nothing is proved in Lean, and a Lean proof would need multivariate real stability (not in Mathlib).
- 2026-12-30: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. The revised draft quotes Conjecture 6.6 verbatim and formalizes the determinant average and its real-root condition. The Lean statement built successfully and was locked.

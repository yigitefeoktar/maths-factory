---
id: oeis-A319478
title: Carry-free squaring base: is it also the least base with s_b(n)^2 = s_b(n^2)?
kind: open
status: promising
priority: 6
score_obscurity: 2
score_small: 2
score_speed: 2
score_penalty: 0
source: OEIS A319478
source_url: https://oeis.org/A319478
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA319478
answer:
statement: locked
statement_sha256: f5fbda95989c37137aca952c71f9a4f634c8265613e84f05c64d67a1d8dfbc75
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-29
---
# Carry-free squaring base: is it also the least base with s_b(n)^2 = s_b(n^2)?

## The problem in plain English

A319478: 'a(n) is the least base b > 1 such that the product n * n can be computed without carry by long multiplication.' Data: 2, 2, 2, 3, 2, 4, 5, 5, 2, 3, 3, 5, ... (offset 0). The PARI program on the page makes 'without carry' precise: with d = digits(n, b), it requires vecmax(d)^2 < b and that adding the shifted partial products d[i]*n one by one never carries (checked by sumdigits(s+t) == sumdigits(s) + sumdigits(t)). Comment (Remy Sigrist, Nov 2018): 'Apparently, a(n) is also the least base b > 1 where the square of the digital sum of n equals the digital sum of the square of n.' The claim to settle: for every n >= 0, a(n) equals the least b > 1 with s_b(n)^2 = s_b(n^2), where s_b is the base-b digit sum.

## Context

Expected answer: true, even base by base: for every b > 1, n*n is carry-free in base b iff s_b(n^2) = s_b(n)^2. Write n = sum d_i b^i and c_k = sum_{i+j=k} d_i d_j, so n^2 = sum c_k b^k and sum c_k = s_b(n)^2. The PARI condition is equivalent to all c_k < b (the accumulated digits are partial column sums). If all c_k < b they are the digits of n^2, so s_b(n^2) = s_b(n)^2. If some c_k >= b, normalising (replace c_k by c_k - b and c_{k+1} by c_{k+1} + 1) lowers the coefficient sum by b - 1 each time and ends at the base-b digits, so s_b(n^2) <= s_b(n)^2 - (b - 1) < s_b(n)^2. Probe: n <= 20000, all bases up to max(a(n), 40) + 5, literal PARI transcription vs column sums vs digit sums. Probe: experiments/oeis-A319478/claude/probe.py.

## Provenance

- Source: OEIS A319478 https://oeis.org/A319478
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Three references; Sigrist's 2018 'Apparently' unproved on the page; not on Left to Solve, TrureTuring, agentic-conjectures, Epoch's list or aiXiv; the classical carry/digit-sum argument proves it base by base

## Status history

- 2026-12-26: added, status `untried`.
- 2026-12-29: screen (blind) by MahirApi / claude-opus-5-5: partial, status `untried` -> `promising`. Full Lean proof of the A319478 comment against the draft statement. Proof.lean proves `theorem proof : Claim` and shows, for every base b > 1, that the literal PARI carry test is equivalent to s_b(n)^2 = s_b(n^2). The key inequality is S(n^2) ≤ Σ_i S(d_i n) ≤ S(n)^2: the first step is an equality exactly when the loop passes, the second exactly when every d_i^2 < b. `lake build MathsFactory.OeisA319478.Proof` succeeds (481 s, only the generic module-system warning). `tools/check.py` cannot pass yet: it reports 'statement is draft, must be locked'. It is not solved until a non-claude family rev
- 2026-12-29: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Reviewed the draft against OEIS A319478 and its PARI program. Lean built the statement successfully, and the statement was locked.

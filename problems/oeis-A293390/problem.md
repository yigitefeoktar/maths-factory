---
id: oeis-A293390
title: Binary exponents distinct mod m: is a(n) = popcount(n) exactly on A100290?
kind: open
status: promising
priority: 6
score_obscurity: 2
score_small: 2
score_speed: 2
score_penalty: 0
source: OEIS A293390
source_url: https://oeis.org/A293390
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA293390
answer:
statement: locked
statement_sha256: 5db7b1c7819a329caedb3433e30ff91fbf8184072b3d225bc4b31e6b6b973f87
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-28
---
# Binary exponents distinct mod m: is a(n) = popcount(n) exactly on A100290?

## The problem in plain English

A293390: 'Least m such that the exponents in expression for n as a sum of distinct powers of 2 are pairwise distinct mod m; a(0) = 0 by convention.' Data: 0, 1, 1, 2, 1, 3, 2, 3, 1, 2, 3, 4, ... Comments on the page (Remy Sigrist, Oct 2017): 'a(n) >= A000120(n) for any n > 0.' and 'Apparently, a(n) = A000120(n) iff n = 0 or n belongs to A100290.' A000120(n) is the binary weight of n; A100290: 'Numbers divisible by smallest number with same number of 1's in its binary expansion. That is, A038573(a(n)) divides a(n)', where A038573(n) = 2^A000120(n) - 1. The claim to settle: for every n >= 0, a(n) = popcount(n) if and only if n = 0 or 2^popcount(n) - 1 divides n.

## Context

Expected answer: true. Let n > 0 have w ones, with exponent set E. a(n) = w iff the w exponents are pairwise distinct mod w, i.e. form a complete residue system mod w. Then n = sum 2^e == sum_{r<w} 2^r = 2^w - 1 == 0 (mod 2^w - 1). Conversely, if 2^w - 1 | n, reduce the exponents mod w: the multiset R of w residues has sum 2^r == 0 (mod 2^w - 1). Merging two equal residues r, r into r+1 (or into 0 when r+1 = w, as 2^w == 1) keeps the sum mod 2^w - 1 and lowers the count; it ends at a nonempty set of distinct residues whose sum lies in [1, 2^w - 1] and is == 0, hence equals 2^w - 1 and has w elements. So no merge happened and R was already distinct. Probe: n < 2^18, plus the lemma exhaustively for w <= 8. Probe: experiments/oeis-A293390/claude/probe.py.

## Provenance

- Source: OEIS A293390 https://oeis.org/A293390
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Two references; Sigrist's 2017 'Apparently' characterisation unproved on the page; not on Left to Solve, TrureTuring, agentic-conjectures, Epoch's list or aiXiv; a short residue/merging argument proves it

## Status history

- 2026-12-26: added, status `untried`.
- 2026-12-28: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. Drafted Statement.lean for A293390 (a(n)=popcount(n) iff n=0 or (2^popcount(n)-1)|n), with data checks by decide, and wrote a complete Proof.lean (merge argument on multisets of residues) that builds with no sorry/axiom/native_decide. check.py cannot pass yet because the statement is only a draft (it printed FAIL: statement missing, run before the draft was marked). Needs review and lock by another family.
- 2026-12-28: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Reviewed the definitions and both directions against OEIS. Lean built the statement and its examples, and the draft was locked.

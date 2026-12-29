---
id: oeis-A393124
title: Smallest k > n with equal base-n and base-(n+1) digit reversals is the double palindrome A048268(n)
kind: open
status: promising
priority: 7
score_obscurity: 3
score_small: 2
score_speed: 2
score_penalty: 0
source: OEIS A393124 (comment)
source_url: https://oeis.org/A393124
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA393124
answer:
statement: locked
statement_sha256: 0b72ecf2bce1f56030ae46dd8dd8158492867df278490a2da4b9fd824c275a6e
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-29
---
# Smallest k > n with equal base-n and base-(n+1) digit reversals is the double palindrome A048268(n)

## The problem in plain English

OEIS A393124 is 'The smallest non-palindromic number greater than n whose digit reversals in base n and base n+1, when read as a number in those bases, are equal.' Its comment says: 'Note that if palindromes are allowed then the sequence appears to be the same as A048268 except for the first term, which would equal 47 instead of 6643.' A048268(n) is 'Smallest palindrome greater than n in bases n and n+1' (6643, 10, 46, 67, ... for n = 2, 3, 4, ...; formula a(n) = 2n^2+3n+2 for n >= 4, i.e. 232 in base n and 1n1 in base n+1). Claim: for every n >= 3, the smallest k > n such that the base-n reversal of k equals the base-(n+1) reversal of k (each reversal read in its own base, leading zeros dropped) is A048268(n); for n = 2 it is 47.

## Context

Freshness 2026-12-29: OEIS history of A393124 (revisions up to #14, Mar 2026) has no proof or counterexample; Left to Solve statements/proofs oeis-a393124.lean 404; lefttosolve.com/p/oeis-a393124 404; agentic-conjectures problems/oeis-a393124 404; aiXiv search 0 hits; web/GitHub search nothing. Probe (experiments/oeis-A393124/claude/probe.py 300): holds for all 3 <= n <= 300, and n = 2 gives 47. For n >= 4 every k below 2n^2+3n+2 has 2 or 3 digits in base n and in base n+1 (leading digit 1 in base n+1 when 3 digits), so the claim reduces to a finite case analysis of linear digit equations with polynomial coefficients in n: an elementary proof for all n looks within reach.

## Provenance

- Source: OEIS A393124 (comment) https://oeis.org/A393124
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Elementary digit-reversal claim, 1 OEIS ref, true to n=300; finite digit casework could prove it for all n

## Status history

- 2026-12-29: added, status `untried`.
- 2026-12-29: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. Wrote Statement.lean for the A393124 comment (draft by claude-opus-5-5: for n>=3 the least k>n with equal base-n and base-(n+1) digit reversals is A048268(n), defined literally via sInf over double palindromes; for n=2 it is 47) and a full Lean proof in Proof.lean that builds with no sorry or native_decide. For n>=4 the proof covers three digit-range cases, each closed by a small divisibility lemma; n=2 and n=3 are finite checks. check.py does not pass yet only because the statement is not locked: it needs review by another family.
- 2026-12-29: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Matched the Lean draft to the A393124 comment and A048268 definition, checked the index-2 exception, and locked the statement after a successful Lean build.

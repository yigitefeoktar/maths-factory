---
id: oeis-A358016
title: Terms > 1 of A358016 (largest k <= n-2 with k^2 == 1 mod n) comprise A277777
kind: open
status: promising
priority: 6
score_obscurity: 2
score_small: 2
score_speed: 2
score_penalty: 0
source: OEIS A358016
source_url: https://oeis.org/A358016
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA358016
answer:
statement: locked
statement_sha256: cfe26f35587fc4db1264e08a92f9514bd38529d19ee27aa771784d7544367b00
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-29
---
# Terms > 1 of A358016 (largest k <= n-2 with k^2 == 1 mod n) comprise A277777

## The problem in plain English

A358016: for n >= 3, a(n) is the largest k <= n-2 such that k^2 == 1 (mod n). The entry's comment (unsigned) says: "It appears that the terms > 1 comprise the sequence A277777." A277777(m) is the largest nontrivial square root of unity modulo A033949(m), the m-th positive integer that does not have a primitive root. So the claim is: listing a(n) for n = 3, 4, 5, ... and keeping only the terms > 1 gives exactly A277777. Equivalently, for every n >= 3: a(n) > 1 if and only if n has no primitive root (and then a(n) is, by definition, the largest nontrivial square root of 1 mod n).

## Context

Scout 2026-12-29 (claude-opus-5-5). Freshness: OEIS history (56 revisions, last content change 2023) has no proof note; Left to Solve has no statements/oeis-a358016.lean (404) and its problem page 404s; agentic-conjectures 404; aiXiv search has 0 hits; Epoch's conjectures.json does not list it; a web search limited to github.com found nothing. No gh code search was possible. The claim follows from classical facts: for n >= 3, x^2 == 1 (mod n) has only the solutions +-1 exactly when (Z/n)^* is cyclic. Mathlib has ZMod.isCyclic_units_iff (Mathlib/RingTheory/ZMod/UnitsCyclic.lean). Proof plan: (cyclic -> only +-1) a cyclic group has at most 2 solutions of x^2 = 1 (IsCyclic.card_pow_eq_one_le); (not cyclic -> nontrivial root) if 4 | n and n >= 8, take n/2 + 1; otherwise n = A*B with gcd(A,B) = 1 and A, B >= 3, and the CRT root x == 1 (mod A), x == -1 (mod B) works. Probe: experiments/oeis-A358016/claude/probe.py checks the OEIS data (n = 3..78), the equivalence with brute-force cyclicity for n <= 3000, with the characterization for n <= 20000, the first 66 terms of A277777, and the explicit witnesses for n <= 20000 (7 s, no failures).

## Provenance

- Source: OEIS A358016 https://oeis.org/A358016
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Unsigned 'It appears' comment that reduces to a classical primitive-root fact which Mathlib already has (ZMod.isCyclic_units_iff); clean Lean target, no proof found anywhere.

## Status history

- 2026-12-29: added, status `untried`.
- 2026-12-29: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. I wrote a draft MathsFactory/OeisA358016/Statement.lean and set statement: draft with statement_author: claude-opus-5-5. It says: the terms > 1 of A358016, taken in order of n, form A277777 term by term, and there are infinitely many of them. A033949 is defined as the n > 0 whose unit group (ZMod n)ˣ is not cyclic. Its decide examples match the OEIS data. One correction: the scout's suggested example a(12) = 11 was wrong; the correct value is a(12) = 7. A complete Proof.lean (theorem proof : Claim, no sorry or native_decide) builds with lake build. It shows that for n ≥ 3, a(n) > 1 exactly whe
- 2026-12-29: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. Matched the OEIS definitions, offsets, and term order, then built and locked the Lean statement.

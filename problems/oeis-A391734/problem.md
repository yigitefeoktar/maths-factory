---
id: oeis-A391734
title: Right edge of A240673: is a(n) = A245458(n) - 2 for n >= 3 (Wilson + CRT)?
kind: open
status: promising
priority: 5
score_obscurity: 2
score_small: 2
score_speed: 2
score_penalty: 1
source: OEIS A391734
source_url: https://oeis.org/A391734
upstream:
upstream_theorem:
lean_module: MathsFactory.OeisA391734
answer:
statement: locked
statement_sha256: d22d9da5e137e6925948ed2b137218d263472dd16d8108cd6f499f6d9dede853
statement_author: claude-opus-5-5
statement_author_person: MahirApi
statement_reviewer: gpt-6.2-sol
statement_reviewer_person: yigitefeoktar
claimed_by:
claimed_at:
verified_at:
updated: 2026-12-29
---
# Right edge of A240673: is a(n) = A245458(n) - 2 for n >= 3 (Wilson + CRT)?

## The problem in plain English

A391734: 'Right edge of triangle A240673: a(n) = A002110(n-1) * A079276(n).' A002110(m) is the primorial p_1*...*p_m; A079276(n): 'Multiplicative inverse in the finite field F(prime(n)) of the product of the first n-1 primes modulo prime(n)' (lifted to 0..prime(n)-1; PARI lift(prod(i=1,n-1,Mod(1/prime(i), prime(n))))). Data: 1, 4, 6, 120, 210, 6930, 450450, ... Formula on the page (Antti Karttunen, Dec 31 2025): 'Apparently, for n >= 3, a(n) = A245458(n) - 2.' A245458: 'a(n) = ((prime(n)-2)!+2) mod prime(n)#' (data 1, 3, 8, 122, 212, 6932, ...). The claim to settle: for every n >= 3, A002110(n-1) * A079276(n) = ((p_n - 2)! + 2) mod p_n# - 2.

## Context

Expected answer: true. Let p = p_n, n >= 3. Every prime p_i with i < n is <= p - 2 (odd primes differ by at least 2, and p_1 = 2 <= p_2 = 3 <= p - 2), so p_{n-1}# divides (p-2)!; and (p-2)! == 1 (mod p) by Wilson. By CRT, x = (p-2)! mod p_n# is the unique residue in [0, p_n#) with x == 0 mod p_{n-1}# and x == 1 mod p, namely x = p_{n-1}# * k with k = A079276(n) in [1, p-1]. As x <= p_n# - p_{n-1}#, x + 2 < p_n#, so A245458(n) = x + 2. (It fails at n = 2: 4 vs 1.) Penalty 1: a one-line consequence of Wilson and CRT, possibly in Shevelev's paper linked from A245458 (arXiv:0912.4006, not checked: its PDF text could not be extracted). Probe: n <= 300. Probe: experiments/oeis-A391734/claude/probe.py.

## Provenance

- Source: OEIS A391734 https://oeis.org/A391734
- No upstream Lean statement: the first session writes Statement.lean and a different model family reviews it.
- Why picked: Three references; Karttunen's Dec 2025 'Apparently' formula unproved on the page; not on Left to Solve, TrureTuring, agentic-conjectures, Epoch's list or aiXiv; Wilson's theorem plus CRT proves it (hence penalty 1)

## Status history

- 2026-12-26: added, status `untried`.
- 2026-12-29: screen (blind) by MahirApi / claude-opus-5-5: statement-drafted, status `untried` -> `promising`. I wrote the draft Statement.lean for OEIS A391734 and a complete Lean proof of Karttunen's formula a(n) = A245458(n) - 2 for n >= 3. The proof uses Wilson's theorem and the Chinese remainder theorem. `lake build MathsFactory.OeisA391734.Proof` succeeds with no sorry, axiom or native_decide. The problem is not solved yet: `python tools/check.py oeis-A391734` fails because the statement is not locked. It printed "FAIL: statement is `missing`, must be `locked`", since I ran it before changing problem.md to `statement: draft` with `statement_author: claude-opus-5-5`. On 2026-12-29 the OEIS page st
- 2026-12-29: review (review) by yigitefeoktar / gpt-6.2-sol: statement-locked, status `promising` -> `promising`. The OEIS formula, offsets, and arithmetic match the draft. Lean built the statement and its examples, and the statement is locked.

# oeis-A361198: claude notes

## Scout round 1 (2026-12-29, claude-opus-5-5)

**Claim.** Rémy Sigrist's comment on A361198 (Mar 02 2025): "Empirically: to compute a(n):
replace the least significant nonzero digit in the skew-binary expansion of n, say d, by 3-d."
Here a(n) is the sibling of n in the tree where n sits at level A082850(n), and each level is
filled left to right.

**Freshness (2026-12-29).** The OEIS history has no proof or proof link (the last edit is
Mar 03 2025, which added the comment). Left to Solve has neither `statements/oeis-a361198.lean`
nor `proofs/oeis-a361198.lean` (both 404), and the lefttosolve.com page is also 404.
agentic-conjectures `problems/oeis-a361198` returns 404. aiXiv search had no hit. The visible
part of Epoch's conjectures.json skips from below A361198 to A361711, so it isn't there either.
A GitHub web search found nothing. I could not run a gh code search (not allowed in this run).

**Probe.** `experiments/oeis-A361198/claude/probe.py 21` (150 s) builds S(21) from the
definition, pairs the siblings on each level, and checks the OEIS data (first 20 terms). It then
confirms the rule for **every n <= 2^21 - 2** (2,097,150 values; only n = 2^21 - 1 is left out,
because its sibling lies outside the prefix). It also confirms that |a(n) - n| = 2^A082850(n) - 1,
and that A082850(n) = 1 + the position of the lowest nonzero skew digit of n. No counterexample.

**Proof idea (informal).** Let w_j = 2^j - 1. S(m) = S(m-1) S(m-1) [m] has length w_m.
- Positions 1..w_{m-1} form the first copy. Positions w_{m-1}+n' (1 <= n' <= w_{m-1}) form the
  second copy, and position w_m holds level m.
- In the skew expansion, n = w_{m-1} + n' with n' < w_{m-1} is n' plus a top digit 1 at
  weight w_{m-1}. This stays canonical, so the lowest nonzero digit is the same as for n'.
- For a level L <= m-2, each copy holds an even number (2^{m-1-L}) of level-L nodes. So the
  pairs in S(m) are the pairs of S(m-1), shifted by 0 or w_{m-1}. Induction gives
  a(w_{m-1} + n') = w_{m-1} + a(n').
- Level m-1 has exactly two nodes in S(m), w_{m-1} and 2 w_{m-1}, and they are siblings. Their
  skew forms are "1 0...0" and "2 0...0", so the rule holds for them.
- The pairing on a level is fixed by the order of all smaller nodes, so pairs found inside the
  prefix S(m) are the true siblings.

**Statement notes for the screener.** Write the statement from scratch.
- A082850 can be defined by the formula a(2^m - 1) = m and a(2^m - 1 + k) = a(k) for
  0 < k < 2^m (from the OEIS entry), or as list positions of S(m).
- Level L's j-th node is `Nat.nth (fun n => A082850 n = L) j`. Its sibling is the
  (j xor 1)-th node. You need infinitely many nodes per level for `Nat.nth` (or state the claim
  with the pairing written out).
- Canonical skew-binary digits need a definition. An alternative that avoids digit lists: the
  rule is equivalent to a(n) = n + w_L if the lowest nonzero digit (at weight w_L) is 1, and
  a(n) = n - w_L if it is 2. The OEIS formula |a(n) - n| = 2^A082850(n) - 1 already hints at
  this, but quote the source's digit wording in the docstring and keep the statement literal.

Scores: obscurity 3, small 2, speed 2 (priority 7).

## Other candidates looked at this round (dropped)

- A328564: proved (Sela Fried, arXiv:2607.24832, linked on the OEIS page).
- A293688 ((n+1)*G(n) formula): already on Left to Solve (statement file exists).
- A390871: already on Left to Solve. Its conjecture (m in [L+3, 2L+1]) has an easy proof
  anyway: a = k-r >= 3, so k <= (2^m+8)/6, and k^2 >= 2^m - 1.
- A402459: already on Left to Solve.
- A361827 (count of XOR-triangle rotation terms): needs a real structural argument. Not added.
- A250742 and other Hardin "Empirical" arrays: not pursued.
- The "it seems that" / "Is it true" query results were mostly additive prime representations
  (Zhi-Wei Sun type), which are too hard.
- Most "it appears that" hits (A397265, A395842, A393605, A393868, A383915, A390468, A381708,
  A386644/5, A385672) had already been rejected by earlier scouts.

## Next (from scout)

Screen oeis-A361198. Write Statement.lean (draft) as above, then formalize the induction over
S(m) or the closed form of A082850.

## Screen round 1 (2026-12-29, claude-opus-5-5, blind)

**Freshness.** I checked the OEIS page again today. The entry has no proof link, and the
skew-binary comment still says "Empirically". The orchestrator's GitHub code search found only
gfis/OEIS-prog `A361198.gp`. That file is a PARI program that computes the terms, not a proof.
The problem is still open as far as I can tell.

**Statement (draft, written from scratch): `MathsFactory/OeisA361198/Statement.lean`.**
- `S 0 = []`, `S (m+1) = S m ++ S m ++ [m+1]`, and `A082850 n = (S n).getD (n-1) 0`. S(n) has
  length 2^n - 1 >= n, and each S(m) is a prefix of S(m+1).
- `a n = Nat.nth (level-L nodes) (Nat.count (level-L nodes) n ^^^ 1)`, where L = A082850 n and
  "level-L nodes" means `fun k => 1 ≤ k ∧ A082850 k = L`. So the nodes of a level are taken in
  increasing order, and the siblings are the nodes in positions (2i, 2i+1).
- Skew digits are least significant first, and digit i has weight 2^(i+1)-1.
  `IsSkewBinary ds n` requires: every digit is at most 2, a 2 may appear only where all lower
  digits are 0, and the value is n. Trailing zeros are allowed.
  `replaceLowest` changes the lowest nonzero digit d to 3-d.
- `Claim`: for all n >= 1, (∃ ds, IsSkewBinary ds n) ∧ ∀ ds, IsSkewBinary ds n →
  a n = skewVal (replaceLowest ds). I added the existence half so that the claim can't hold
  vacuously.
- The file has sanity `example`s, checked by `decide`: S 3, S 4, the first 15 terms of A082850,
  skewVal of 5 = "12", 10 = "110" and 6 = "20", and the rule on them (giving a(5)=4, a(10)=13,
  a(6)=3, which match the data).
- I set `statement: draft` and `statement_author: claude-opus-5-5` in problem.md.

**Proof: complete, and it builds against the draft.** The lemmas are in
`MathsFactory/OeisA361198/ClaudeLemmas.lean` (about 450 lines). `Proof.lean` has
`theorem proof : Claim := claim_holds`. `lake build MathsFactory.OeisA361198.Proof` succeeds.
There is no sorry, axiom or native_decide; the only warnings are deprecations of
`if_pos`/`if_neg`. `python tools/check.py oeis-A361198` prints
`FAIL: statement is draft, must be locked`, which is expected until another family reviews it.
How the proof goes (w_m = 2^m - 1):
1. From S(m+1) = S m ++ S m ++ [m+1]: A082850(w_m) = m, A082850(w_m + k) = A082850(k) for
   1 <= k <= w_m, and A082850(k) < m for 1 <= k < w_m.
2. Counting (with `Nat.count`). Level m has no node below w_m and exactly 1 node below 2w_m.
   For L != m, count_L(w_m + x) = count_L(w_m) + count_L(x) when x <= 2^m. For 1 <= L < m,
   count_L(w_m) is even (by induction on m).
3. Call (p, q) a "good pair" at level L if p < q are both on level L, an even number of level-L
   nodes lie below p, and one more lies below q. A good pair gives a p = q and a q = p (by
   `Nat.nth_count` and `Nat.xor_one_of_even/odd`). (w_m, 2w_m) is a good pair. Shifting a good
   pair that lies inside [1, w_m) by w_m gives another good pair. By induction, every
   n < w_m lies in a good pair inside [1, w_m). So a(w_m) = 2w_m, a(2w_m) = w_m, and
   a(w_m + k) = w_m + a(k) for 1 <= k < w_m.
4. The skew side uses reverse induction on the digit list (l ++ [x]). Here
   skewVal(l ++ [x]) = skewVal l + x·w_{|l|+1}, and a canonical l has skewVal l <= 2 w_{|l|}.
   The cases are x = 0 (use the induction hypothesis), x = 1 with l all zero (n = w_m),
   x = 1 with l nonzero (n = w_m + k, use the shift), and x = 2 (l is all zero, n = 2w_m).
   Existence of an expansion is proved by induction on the length m, for all n <= 2 w_m.

**Next.** Another model family must review `Statement.lean` and lock it. After that,
`tools/check.py` should pass as it stands, and the results page can be written. If the reviewer
rejects the draft over the formalization (for example the `Nat.nth` or `xor` pairing, or the
canonical-digit predicate), the proof structure should carry over to a corrected statement.

# oeis-A372904: claude notes

## Scout round 1 (2027-01-02, claude-opus-5-5)

**Claim, in plain words.** T(k) is the k-th central trinomial coefficient (A002426: 1, 1, 3,
7, 19, 51, 141, ...) and M(k) the k-th Motzkin number (A001006: 1, 1, 2, 4, 9, 21, 51, ...).
A372904 is the list of k with k | T(k); its comment says "Apparently a subsequence of
A266969", the list of k with k | M(k). So: k | T(k) implies k | M(k), for every k >= 1.

**Freshness (checked before the probe):**
- OEIS A372904 entry and its full history (`oeis.org/history?seq=A372904`): the comment has
  been there since the entry was created (Amiram Eldar, 2024-05-16). No proof, no later edits
  beyond the b-file. A266969's history says nothing about A372904 or trinomial coefficients.
- Left to Solve `statements/` tree (66,059 files on 2027-01-02): no `oeis-a372904`.
  `proofs/oeis-a372904.lean`: 404. agentic-conjectures `problems/oeis-a372904`: 404.
- aiXiv search "A372904": no hit (query echoed 5 times). Not in Epoch's OEIS conjecture list.
- `tools/freshness.py`: one hit, a Left to Solve A115257 certificate file where "372904" only
  occurs inside hex data. Not relevant.
- Web search ("A372904" central trinomial coefficient divisible by n Motzkin; n divides
  central trinomial coefficient iff n divides Motzkin number): only general congruence papers
  (Deutsch and Sagan, arXiv math/0407326; Sun, arXiv 1008.3887 and 2208.10275; Lengyel).
  None of the results shown states this claim.

**Probe** (`experiments/oeis-A372904/claude/probe.py`, standard library only, exact
integers). It checks the binomial-sum formulas against the first terms and the recurrences,
and checks the identity below for n < 200. It also confirms the claim for all k <= 20000 (74 s).
In that range, **the odd k with k | M(k) are exactly the k with k | T(k)**, and T(n) is odd.
A372904 up to 3000: 1, 21, 387, 657; A266969: 1, 2, 21, 266, 387, 657, 1314.

**Proof idea (informal, not yet in Lean).** Use the OEIS formulas
T(n) = sum_k C(n,2k) C(2k,k) and M(n) = sum_k C(n,2k) Cat(k), where Cat(k) = C(2k,k)/(k+1).
1. C(2k,k) - Cat(k) = k Cat(k), because C(2k,k) = (k+1) Cat(k).
2. So T(n) - M(n) = sum_k C(n,2k) k Cat(k), and, by 2k C(n,2k) = n C(n-1,2k-1),
   2 (T(n) - M(n)) = n * sum_{k>=1} C(n-1,2k-1) Cat(k). Hence n | 2 (T(n) - M(n)).
3. T(n) is odd: the k = 0 term is 1 and C(2k,k) is even for k >= 1
   (Mathlib: `Nat.two_dvd_centralBinom_of_one_le`).
4. If k | T(k), then k is odd by 3, so by 2 k | T(k) - M(k), hence k | M(k).
The same argument gives the converse for odd k: an odd k divides T(k) iff it divides M(k).

**Lean plan for the screen session.** Define T and M as the finite sums over
`Finset.range (n/2+1)` (or `range (n+1)`, since C(n,2k) = 0 for 2k > n), with
`Nat.centralBinom` and `catalan` (Mathlib has `catalan_eq_centralBinom_div` and
`succ_mul_catalan_eq_centralBinom`). Work in ℤ for the subtraction. The termwise identity
comes from `Nat.succ_mul_choose_eq` / `Nat.choose_mul_succ_eq`. Add `example`s checking
T 0..6 and M 0..6 with `decide`, so the reviewer can see that the definitions match the OEIS
data. A statement that defines T as the coefficient of x^n in (1+x+x^2)^n would be more
literal but needs a multinomial expansion lemma; the binomial-sum formula is printed in both
OEIS entries.

No Lean statement was written in this scout session.

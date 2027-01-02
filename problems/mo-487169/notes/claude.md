# mo-487169: claude notes

## Scout round 1 (2027-01-02, claude-opus-5-5, worker claude3)

**Source.** MathOverflow 487169, asked 2025-02-04 by joro:
https://mathoverflow.net/questions/487169/on-the-period-of-an-n-1an-1an-2-modulo-n
When fetched through the Stack Exchange API on 2027-01-02 it had 116 views, score 1, no answers
and no comments.

Sequence: a(0)=0, a(1)=1, a(n) = (n-1)a(n-1) + a(n-2) (OEIS A001040: 0, 1, 1, 3, 10, 43, 225, ...).
In the OEIS indexing this is a(m+1) = m a(m) + a(m-1). Also b(n) = a(2n) (0, 1, 10, 225, 9976, ...).

- Conjecture 1: the period of a(n) mod N is N or 2N.
- Conjecture 2: the period of b(n) mod N is N when N is odd.
- Q1 (polylog-time computation of a(m) mod N) is not a precise claim, so I left it out.

**How I found it.** `tools/oeis_scout.py` (default queries plus "Apparently", "It seems", "Is there",
"Are there" and `keyword:tabl` queries) gave about 400 candidates. Nearly all were already handled:
in earlier scout sessions here, in the Left to Solve `statements/` tree (66,059 files on
2027-01-02, including 39,890 MathOverflow ids), or proved on the OEIS page itself. One example of the
last kind is A374258, proved by Max Alekseyev in a comment, which the scout tool's "resolved" filter
misses because the comment says "Proof of the conjecture". So I turned to the Stack Exchange API,
listing unanswered MathOverflow questions tagged `oeis`. Only 487169, 516465 (unbounded diagonal
of a 2-D city-building array: hard), 230714 and 498109 (reference requests) are not in the Left to
Solve tree. 487169 is the only precise claim among them.

**Freshness (2027-01-02).**
- Left to Solve: `statements/mo-487169.lean` and `proofs/mo-487169.lean` both return 404. The id is
  not in the statements tree, and not in the listed part of the proofs tree (which is truncated).
- agentic-conjectures `problems/mo-487169`: 404. aiXiv search for "487169" and for "A001040": 5
  echoes, which means no hit.
- GitHub code search for "487169", "mathoverflow 487169", "questions/487169", "A001040 period",
  "A001040 lean" and "A001040 mod" found nothing relevant (only unrelated data files). TrureTuring's
  hits for 487169 are numbers inside unrelated data files.
- `tools/freshness.py mo-487169` says it has no automated search for non-OEIS ids.
- Web searches ("period of a(n)=(n-1)a(n-1)+a(n-2) modulo N", "A001040 continuant periodic modulo m
  period 2m", "n a(n) + a(n-1) periodic modulo m ...") found nothing on this sequence. The closest
  was Banderier & Luca, arXiv:1903.01986, "On the period mod m of polynomially-recursive sequences:
  a case study". It studies b_{n+2} = 2n b_{n+1} + (1+n-n^2) b_n (A265165), a different sequence.
  Its Theorem 1 (quoted from Banderier-Baril-Dos Santos) only gives periodicity, with period at most m^4.
- The OEIS entry A001040 (revision of 2026-11-05) says nothing about periods mod N.

**Probe.** `python experiments/mo-487169/claude/probe.py 2000` (about 18 s) confirms, for every
N <= 2000, that the least period of a mod N is N or 2N, and that for odd N the least period of b mod
N is exactly N. It also confirms the reflection lemma a(N+n) = a(N-n) (mod N) for 0 <= n <= N and the matrix identity X S X = S (mod N) below. An earlier throwaway
run checked both conjectures for N <= 4000. The period is exactly N for N = 1, 3, 7, 8, 16, 21, 24, 32,
40, ..., 151, ... (all multiples of 8 up to 200, plus a few odd N), and 2N otherwise.

## Informal proofs (not checked in Lean)

Write the recurrence as a(m+1) = m a(m) + a(m-1) (m >= 1). All congruences are mod N.

### Conjecture 1

*(i) Every period is a multiple of N.* Suppose a(n+p) = a(n) for all n >= 0, with p > 0. Then
a(p+2) = (p+1) a(p+1) + a(p) = (p+1) a(1) + a(0) = p + 1, while a(p+2) = a(2) = 1. So p = 0 mod N.

*(ii) 2N is a period. This is the simplest proof, and the one to formalize.* Both
g(n) = a(N+n) and f(n) = a(N-n) (for 0 <= n <= N) satisfy h(n+1) = n h(n) + h(n-1) mod N:
- for g, because N+n = n mod N;
- for f, rewrite a(N-n+1) = (N-n) a(N-n) + a(N-n-1) as a(N-n-1) = a(N-n+1) + (n-N) a(N-n).

They agree at n = 0 (both are a(N)) and at n = 1, because a(N+1) = N a(N) + a(N-1) = a(N-1).
So by two-step induction **a(N+n) = a(N-n) (mod N) for 0 <= n <= N**. In particular
a(2N) = a(0) = 0 and a(2N-1) = a(1) = 1, so a(2N+1) = 2N a(2N) + a(2N-1) = 1. The pair
(a(2N), a(2N+1)) equals (a(0), a(1)), and the recurrence coefficient at index m+2N is m mod N. By
induction, a(m+2N) = a(m) for all m.

From (i) and (ii), the least period divides 2N and is a multiple of N, so it is N or 2N.

(An alternative matrix proof: M_k = [[k,1],[1,0]], X = M_{N-1}...M_1, S = M_0, J = diag(1,-1),
R = JS. Then M_{-k} = -J M_k J and the M_k are symmetric, so X = (-1)^(N-1) J X^T J mod N. Since
X^T R X = det(X) R and det X = (-1)^(N-1), we get X S X = S. So (S X)^2 = I, and S X is the
monodromy W(N) = M_N...M_1 mod N. The probe checks X S X = S numerically.)

### Conjecture 2 (N odd)

By (ii), b(n+N) = a(2n+2N) = b(n), so the least period p_b of b mod N divides N. Suppose
p_b < N. Then some prime q has v_q(p_b) < v_q(N) = e, and q is odd. Modulo q^e, b has the periods
p_b and q^e (by (ii) for the modulus q^e). So it has period gcd(p_b, q^e), which divides q^(e-1),
and hence also period p := q^(e-1). (For a purely periodic sequence on N, the gcd of two periods is
a period.)

- e = 1: then p = 1, so b is constant mod q. But b(0) = 0 and b(1) = 1, a contradiction.
- e >= 2: write o(n) = a(2n+1). Then b(n+1) - b(n) = (2n+1) o(n) and
  o(n+1) - o(n) = (2n+2) b(n+1). Eliminating o without division gives the integer identity
  (checked numerically for n < 37):

      (2n+1) b(n+2) = C(n) b(n+1) - (2n+3) b(n),   C(n) = 4n+4+F(n),  F(n) = (2n+1)(2n+2)(2n+3).

  Shift n to n+p, use b(n+p+j) = b(n+j) mod q^e, and subtract. This gives
  p [2 b(n+2) - (4 + H(n)) b(n+1) + 2 b(n)] = 0 mod q^e, where
  H(n) = (F(n+p) - F(n))/p = 24n^2 + 24np + 8p^2 + 48n + 24p + 22. Since p = q^(e-1) and q | p:

      b(n+2) = (12n^2 + 24n + 13) b(n+1) - b(n)   (mod q)   for all n.

  Multiply this by (2n+1) and compare with the true recurrence mod q:
  (16n^3 + 36n^2 + 24n + 3) b(n+1) = -2 b(n) (mod q).
  At n = 0 this says 3 = 0 mod q, so q = 3. At n = 2 it says 323·b(3) = -2·b(2) mod 3, with
  b(3) = 225 = 0 and b(2) = 10 = 1 mod 3, so 0 = 1 mod 3. That is a contradiction.

So p_b = N.

## Suggested Lean route (for the screen session)

- Statement: `def a : ℕ → ℕ | 0 => 0 | 1 => 1 | (n+2) => (n+1) * a (n+1) + a n`, with `b n = a (2n)`.
  The claim says, for every N >= 1, that the least p > 0 with ∀ n, a (n+p) ≡ a n [MOD N] is N or 2N,
  and for every odd N >= 1 the same for b with value N. Stating "least" as `IsLeast {p | 0 < p ∧ ∀ n, ...}`
  or via `Nat.find` is for the statement author to decide. Add `example`s for small terms.
- Proof of C1: the reflection lemma a(N+n) ≡ a(N-n) [ZMOD N] for n <= N, by two-step induction
  (work in ZMod N or ℤ to avoid natural subtraction). Then a(m+2N) ≡ a(m) by two-step induction,
  and the one-line lower bound (i).
- Proof of C2: the gcd-of-periods lemma, the prime-power reduction, the integer three-term recurrence
  for b, and the two small evaluations above. This is all elementary, but longer.

## Scores

obscurity 3 (unanswered MO question with 116 views and no comments, not in Left to Solve),
small 2 (identities about an explicit sequence, and short proofs of both parts are already sketched),
speed 2 (instant computer checks; the Lean proof needs induction and modular arithmetic, with no
deep library). Penalty 0. Priority 7.

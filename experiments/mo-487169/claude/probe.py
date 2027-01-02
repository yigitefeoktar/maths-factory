"""Probe for MathOverflow 487169 (joro, 2025-02-04).

a(0)=0, a(1)=1, a(n) = (n-1)a(n-1) + a(n-2)   (OEIS A001040), b(n) = a(2n).
Conjecture 1: the period of a(n) mod N is N or 2N.
Conjecture 2: the period of b(n) mod N is N when N is odd.

Checks, for every N <= LIMIT (default 2000):
  * C1: the least period p of (a(n) mod N) is N or 2N (p is found by testing every
    divisor of 2N; a(n+2N) == a(n) is checked for n < 4N, which suffices because the
    state (n mod N, a(n), a(n-1)) determines the future and returns after 2N steps).
  * the matrix identity behind the informal proof of C1:
    X = M_{N-1} ... M_1 with M_k = [[k,1],[1,0]] satisfies X S X == S (mod N), S = [[0,1],[1,0]],
    hence (S X)^2 == I, i.e. W(N)^2 == I where W(n) = M_n ... M_1.
  * the reflection lemma behind the simplest proof of C1: a(N+n) == a(N-n) (mod N), 0 <= n <= N.
  * C2 (odd N): the least period of (b(n) mod N) is exactly N.
Usage: python experiments/mo-487169/claude/probe.py [LIMIT]
Runtime: about 18 s for LIMIT = 2000 on the author's PC.
"""
import sys


def seq_mod(N, length):
    a = [0 % N, 1 % N]
    for n in range(2, length):
        a.append(((n - 1) * a[n - 1] + a[n - 2]) % N)
    return a


def least_period(s, cands, span):
    for p in sorted(cands):
        if all(s[i] == s[i + p] for i in range(span)):
            return p
    return None


def divisors(m):
    return [d for d in range(1, m + 1) if m % d == 0]


def mat_mul(A, B, N):
    return [[(A[0][0] * B[0][0] + A[0][1] * B[1][0]) % N, (A[0][0] * B[0][1] + A[0][1] * B[1][1]) % N],
            [(A[1][0] * B[0][0] + A[1][1] * B[1][0]) % N, (A[1][0] * B[0][1] + A[1][1] * B[1][1]) % N]]


def main():
    limit = int(sys.argv[1]) if len(sys.argv) > 1 else 2000
    exactly_N = []
    for N in range(1, limit + 1):
        a = seq_mod(N, 8 * N + 4)
        p = least_period(a, divisors(2 * N), 4 * N)
        assert p in (N, 2 * N), (N, p)
        if p == N:
            exactly_N.append(N)
        assert all(a[N + n] == a[N - n] for n in range(N + 1)), N
        # matrix identity X S X == S (mod N)
        X = [[1 % N, 0], [0, 1 % N]]
        for k in range(1, N):
            X = mat_mul([[k % N, 1 % N], [1 % N, 0]], X, N)
        S = [[0, 1 % N], [1 % N, 0]]
        assert mat_mul(mat_mul(X, S, N), X, N) == S, N
        if N % 2 == 1:
            b = [a[2 * n] for n in range(4 * N)]
            q = least_period(b, divisors(N), 2 * N)
            assert q == N, (N, q)
    print(f"C1, C2, the reflection lemma and X S X == S (mod N) hold for every N <= {limit}.")
    print("N with period exactly N (first 30):", exactly_N[:30])


if __name__ == "__main__":
    main()

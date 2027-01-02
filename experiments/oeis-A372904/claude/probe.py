"""Probe for OEIS A372904: numbers k with k | T(k) (central trinomial, A002426)
are apparently a subsequence of A266969 (k | M(k), Motzkin numbers A001006).

Checks, with exact integers:
  1. T(n) = sum_k C(n,2k) C(2k,k) and M(n) = sum_k C(n,2k) Cat(k) match the first terms.
  2. The termwise identity 2*(T(n) - M(n)) = n * sum_{k>=1} C(n-1,2k-1) Cat(k).
  3. T(n) is odd.
  4. Every k <= N with k | T(k) also has k | M(k); and the odd k with k | M(k) are
     exactly the k with k | T(k).
Standard library only. Usage: python probe.py [N]   (N = 3000 takes ~1 minute)
"""
import sys
import time
from math import comb


def main():
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 3000
    t0 = time.time()
    # recurrences for speed: (n+1) T(n+1) = (2n+1) T(n) + 3n T(n-1);
    # (n+3) M(n+1) = (2n+3) M(n) + 3n M(n-1)
    T = [1, 1]
    M = [1, 1]
    for n in range(1, N + 1):
        T.append(((2 * n + 1) * T[n] + 3 * n * T[n - 1]) // (n + 1))
        M.append(((2 * n + 3) * M[n] + 3 * n * M[n - 1]) // (n + 3))
    cat = [comb(2 * k, k) // (k + 1) for k in range(N // 2 + 2)]
    for n in range(0, 200):
        t = sum(comb(n, 2 * k) * comb(2 * k, k) for k in range(n // 2 + 1))
        m = sum(comb(n, 2 * k) * cat[k] for k in range(n // 2 + 1))
        assert t == T[n] and m == M[n], n
        s = sum(comb(n - 1, 2 * k - 1) * cat[k] for k in range(1, n // 2 + 1)) if n else 0
        assert 2 * (t - m) == n * s, n
    assert T[:10] == [1, 1, 3, 7, 19, 51, 141, 393, 1107, 3139]
    assert M[:10] == [1, 1, 2, 4, 9, 21, 51, 127, 323, 835]
    a372904 = [k for k in range(1, N + 1) if T[k] % k == 0]
    a266969 = [k for k in range(1, N + 1) if M[k] % k == 0]
    assert all(T[n] % 2 == 1 for n in range(N + 1))
    assert set(a372904) <= set(a266969)
    assert set(a372904) == {k for k in a266969 if k % 2 == 1}
    print("A372904 <=", N, ":", a372904)
    print("A266969 <=", N, ":", a266969)
    print(f"all checks passed up to N = {N} ({time.time() - t0:.1f} s)")


if __name__ == "__main__":
    main()

import Mathlib

/-!
# OEIS A361198

Source: https://oeis.org/A361198 (offset 1, author Rémy Sigrist, Mar 04 2023).

Name of the entry: "Consider a perfect infinite binary tree with nodes labeled with distinct
positive integers where n appears at level A082850(n) and each level is filled from left to
right; a(n) is the sibling of n in this tree."

COMMENT of the entry (Rémy Sigrist, Mar 02 2025): "Empirically: to compute a(n): replace the
least significant nonzero digit in the skew-binary expansion of n, say d, by 3-d."

EXAMPLE of the entry: "So a(1) = 2 and a(2) = 1, a(4) = 5 and a(5) = 4, etc."

Data (n = 1..20): 2, 1, 6, 5, 4, 3, 14, 9, 8, 13, 12, 11, 10, 7, 30, 17, 16, 21, 20, 19.

A082850 (https://oeis.org/A082850, offset 1): "S(0) = {}, S(n) = {S(n-1), S(n-1), n}, sequence
gives S(infinity)." Data: 1, 1, 2, 1, 1, 2, 3, 1, 1, 2, 1, 1, 2, 3, 4, ...

Formalization.
* `S m` is the list S(m). It has length 2^m - 1, and S(m) is a prefix of S(m+1), so
  S(infinity) is well defined; its n-th term (n >= 1) is `A082850 n = (S n).getD (n - 1) 0`
  (S(n) already has length 2^n - 1 >= n). `A082850 0 = 0` is a junk value, never a level.
* Level `L` consists of the positive integers `k` with `A082850 k = L`, listed left to right in
  increasing order: its `j`-th node (0-based) is `Nat.nth (fun k => 1 <= k ∧ A082850 k = L) j`.
  In a perfect binary tree whose levels are filled left to right, the siblings on a level are
  the nodes in positions (0, 1), (2, 3), (4, 5), ... So if `n` is the `j`-th node of its level,
  with `j = Nat.count (fun k => 1 <= k ∧ A082850 k = A082850 n) n` (the number of smaller nodes
  of that level), its sibling is the `(j xor 1)`-th node. This is `a n`.
* Skew-binary: digit lists are least significant digit first; digit `i` has weight
  `2^(i+1) - 1` (1, 3, 7, 15, ...). The canonical skew-binary expansion uses digits 0, 1, 2,
  where a 2 may only be the least significant nonzero digit (`IsSkewBinary ds n`). Leading
  zeros (zeros at the end of the list) are harmless. `replaceLowest ds` replaces the least
  significant nonzero digit `d` by `3 - d`.
* `Claim`: for every `n >= 1`, `n` has a canonical skew-binary expansion, and for every such
  expansion `ds`, `a n` is the value of `replaceLowest ds`.
-/

namespace MathsFactory.OeisA361198

/-- S(0) = [], S(m) = S(m-1) ++ S(m-1) ++ [m]. -/
def S : ℕ → List ℕ
  | 0 => []
  | m + 1 => S m ++ S m ++ [m + 1]

/-- A082850(n) for n >= 1: the n-th term (1-based) of S(infinity), read off from S(n). -/
def A082850 (n : ℕ) : ℕ := (S n).getD (n - 1) 0

/-- `a n`: the sibling of `n` in the tree where level `L` holds the `k >= 1` with
`A082850 k = L` in increasing order, and siblings are the nodes in positions 2i and 2i+1. -/
noncomputable def a (n : ℕ) : ℕ :=
  Nat.nth (fun k => 1 ≤ k ∧ A082850 k = A082850 n)
    (Nat.count (fun k => 1 ≤ k ∧ A082850 k = A082850 n) n ^^^ 1)

/-- Value of a skew-binary digit list whose first digit has index `i` (weight 2^(i+1)-1). -/
def skewValFrom : ℕ → List ℕ → ℕ
  | _, [] => 0
  | i, d :: ds => d * (2 ^ (i + 1) - 1) + skewValFrom (i + 1) ds

/-- Value of a skew-binary digit list, least significant digit first: `∑ ds[i] * (2^(i+1)-1)`. -/
def skewVal (ds : List ℕ) : ℕ := skewValFrom 0 ds

/-- `ds` is a canonical skew-binary expansion of `n`: all digits are 0, 1 or 2, a digit 2 may
only be the least significant nonzero digit, and the value is `n`. -/
def IsSkewBinary (ds : List ℕ) (n : ℕ) : Prop :=
  (∀ i, ds.getD i 0 ≤ 2) ∧
  (∀ i j, j < i → ds.getD i 0 = 2 → ds.getD j 0 = 0) ∧
  skewVal ds = n

/-- Replace the least significant nonzero digit `d` by `3 - d`. -/
def replaceLowest : List ℕ → List ℕ
  | [] => []
  | 0 :: ds => 0 :: replaceLowest ds
  | (d + 1) :: ds => (3 - (d + 1)) :: ds

/-- Sigrist's empirical rule for A361198. -/
def Claim : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (∃ ds, IsSkewBinary ds n) ∧
    ∀ ds, IsSkewBinary ds n → a n = skewVal (replaceLowest ds)

/-! Sanity checks. -/

example : S 3 = [1, 1, 2, 1, 1, 2, 3] := by decide
example : S 4 = [1, 1, 2, 1, 1, 2, 3, 1, 1, 2, 1, 1, 2, 3, 4] := by decide
example : (List.range 15).map (fun n => A082850 (n + 1)) =
    [1, 1, 2, 1, 1, 2, 3, 1, 1, 2, 1, 1, 2, 3, 4] := by decide
-- skew-binary: 5 = 2*1 + 1*3 ("12"), 10 = 0*1 + 1*3 + 1*7 ("110"), 6 = 2*3 ("20")
example : skewVal [2, 1] = 5 := by decide
example : skewVal [0, 1, 1] = 10 := by decide
example : skewVal [0, 2] = 6 := by decide
-- the rule: 5 = "12" -> "11" = 4 = a(5); 10 = "110" -> "120" = 13 = a(10); 6 = "20" -> "10" = 3
example : skewVal (replaceLowest [2, 1]) = 4 := by decide
example : skewVal (replaceLowest [0, 1, 1]) = 13 := by decide
example : skewVal (replaceLowest [0, 2]) = 3 := by decide

end MathsFactory.OeisA361198

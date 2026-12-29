import Mathlib
import MathsFactory.OeisA361198.Statement

/-!
# Helper lemmas for OEIS A361198 (claude)

Plan (w_m = 2^m - 1):
* `S (m+1) = S m ++ S m ++ [m+1]` gives A082850(w_m) = m, A082850(w_m + k) = A082850(k) for
  1 <= k <= w_m, and A082850(k) < m for 1 <= k < w_m.
* A "good pair" at level L is p < q, both at level L, with an even number of level-L nodes
  below p and exactly one more below q. Then `a p = q` and `a q = p`.
* (w_m, 2 w_m) is a good pair at level m; shifting a good pair inside [1, w_m) by w_m gives a
  good pair. So a(w_m) = 2 w_m, a(2 w_m) = w_m and a(w_m + k) = w_m + a(k) for 1 <= k < w_m.
* Skew-binary side: reverse induction on the digit list (top digit last).
-/

namespace MathsFactory.OeisA361198

theorem one_le_pow2 (m : ℕ) : 1 ≤ 2 ^ m := Nat.one_le_two_pow

theorem two_le_pow2 (m : ℕ) (hm : 1 ≤ m) : 2 ≤ 2 ^ m :=
  calc 2 = 2 ^ 1 := rfl
    _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) hm

theorem lt_two_pow' (n : ℕ) : n < 2 ^ n := by
  induction n with
  | zero => norm_num
  | succ n ih => rw [pow_succ]; omega

/-! ## The list S(m) and A082850 -/

theorem S_succ (m : ℕ) : S (m + 1) = S m ++ S m ++ [m + 1] := rfl

theorem S_length (m : ℕ) : (S m).length = 2 ^ m - 1 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [S_succ, List.length_append, List.length_append, ih, List.length_singleton, pow_succ]
    have := one_le_pow2 m
    omega

theorem S_mem (m : ℕ) : ∀ x ∈ S m, 1 ≤ x ∧ x ≤ m := by
  induction m with
  | zero => simp [S]
  | succ m ih =>
    intro x hx
    rw [S_succ] at hx
    simp only [List.mem_append, List.mem_singleton] at hx
    rcases hx with (hx | hx) | hx
    · have := ih x hx; omega
    · have := ih x hx; omega
    · omega

theorem S_prefix (m : ℕ) : S m <+: S (m + 1) := by
  rw [S_succ, List.append_assoc]; exact List.prefix_append _ _

theorem S_prefix_of_le {m m' : ℕ} (h : m ≤ m') : S m <+: S m' := by
  induction h with
  | refl => exact List.prefix_refl _
  | step _ ih => exact ih.trans (S_prefix _)

theorem getD_of_prefix {l l' : List ℕ} (h : l <+: l') {i : ℕ} (hi : i < l.length) :
    l'.getD i 0 = l.getD i 0 := by
  obtain ⟨t, rfl⟩ := h
  exact List.getD_append _ _ _ _ hi

theorem A082850_eq (n m : ℕ) (hn : 1 ≤ n) (hm : n ≤ 2 ^ m - 1) :
    A082850 n = (S m).getD (n - 1) 0 := by
  unfold A082850
  rcases le_total m n with h | h
  · exact getD_of_prefix (S_prefix_of_le h) (by rw [S_length]; omega)
  · symm
    exact getD_of_prefix (S_prefix_of_le h) (by rw [S_length]; have := lt_two_pow' n; omega)

theorem A082850_pos (n : ℕ) (hn : 1 ≤ n) : 1 ≤ A082850 n ∧ A082850 n ≤ n := by
  unfold A082850
  have hlen : n - 1 < (S n).length := by rw [S_length]; have := lt_two_pow' n; omega
  rw [List.getD_eq_getElem _ _ hlen]
  exact S_mem n _ (List.getElem_mem hlen)

theorem A082850_w (m : ℕ) (hm : 1 ≤ m) : A082850 (2 ^ m - 1) = m := by
  obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
  have h1 := one_le_pow2 j
  have hp : 2 ^ (j + 1) = 2 ^ j * 2 := pow_succ 2 j
  rw [A082850_eq (2 ^ (j + 1) - 1) (j + 1) (by omega) le_rfl, S_succ,
    List.getD_append_right _ _ _ _ (by simp only [List.length_append, S_length]; omega)]
  have hidx : 2 ^ (j + 1) - 1 - 1 - (S j ++ S j).length = 0 := by
    simp only [List.length_append, S_length]; omega
  rw [hidx]
  rfl

theorem A082850_shift (m k : ℕ) (hk1 : 1 ≤ k) (hk2 : k ≤ 2 ^ m - 1) :
    A082850 (2 ^ m - 1 + k) = A082850 k := by
  have h1 := one_le_pow2 m
  have hp : 2 ^ (m + 1) = 2 ^ m * 2 := pow_succ 2 m
  rw [A082850_eq (2 ^ m - 1 + k) (m + 1) (by omega) (by omega), S_succ,
    List.getD_append _ _ _ _ (by simp only [List.length_append, S_length]; omega),
    List.getD_append_right _ _ _ _ (by simp only [S_length]; omega),
    A082850_eq k m hk1 hk2]
  congr 1
  rw [S_length]; omega

theorem A082850_lt (m k : ℕ) (hk1 : 1 ≤ k) (hk2 : k < 2 ^ m - 1) : A082850 k < m := by
  obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := by
    rcases m with _ | j
    · simp at hk2
    · exact ⟨j, rfl⟩
  have h1 := one_le_pow2 j
  have hp : 2 ^ (j + 1) = 2 ^ j * 2 := pow_succ 2 j
  have hlen : k - 1 < (S j ++ S j).length := by
    simp only [List.length_append, S_length]; omega
  rw [A082850_eq k (j + 1) hk1 hk2.le, S_succ, List.getD_append _ _ _ _ hlen,
    List.getD_eq_getElem _ _ hlen]
  have hmem := List.getElem_mem hlen
  rw [List.mem_append, or_self] at hmem
  have := S_mem j _ hmem
  omega

/-! ## Counting nodes of a level -/

theorem count_top_zero (m x : ℕ) (hx : x ≤ 2 ^ m - 1) :
    Nat.count (fun k => 1 ≤ k ∧ A082850 k = m) x = 0 := by
  induction x with
  | zero => simp
  | succ x ih =>
    rw [Nat.count_succ, ih (by omega)]
    have : ¬ (1 ≤ x ∧ A082850 x = m) := by
      rintro ⟨h1, h2⟩
      have := A082850_lt m x h1 (by omega)
      omega
    simp [this]

theorem count_top_one (m x : ℕ) (hm : 1 ≤ m) (hx1 : 1 ≤ x) (hx : x ≤ 2 ^ m - 1) :
    Nat.count (fun k => 1 ≤ k ∧ A082850 k = m) (2 ^ m - 1 + x) = 1 := by
  induction x with
  | zero => omega
  | succ x ih =>
    rw [← Nat.add_assoc, Nat.count_succ]
    rcases Nat.eq_zero_or_pos x with rfl | hx0
    · rw [Nat.add_zero, count_top_zero m _ le_rfl, A082850_w m hm]
      have h2 := two_le_pow2 m hm
      have h3 : 1 ≤ 2 ^ m - 1 := by omega
      simp [h3]
    · rw [ih hx0 (by omega)]
      have : ¬ (1 ≤ 2 ^ m - 1 + x ∧ A082850 (2 ^ m - 1 + x) = m) := by
        rw [A082850_shift m x hx0 (by omega)]
        have := A082850_lt m x hx0 (by omega)
        omega
      simp [this]

theorem count_shift (m L x : ℕ) (hL : L ≠ m) (hx : x ≤ 2 ^ m) :
    Nat.count (fun k => 1 ≤ k ∧ A082850 k = L) (2 ^ m - 1 + x) =
      Nat.count (fun k => 1 ≤ k ∧ A082850 k = L) (2 ^ m - 1) +
        Nat.count (fun k => 1 ≤ k ∧ A082850 k = L) x := by
  induction x with
  | zero => simp
  | succ x ih =>
    have key : (1 ≤ 2 ^ m - 1 + x ∧ A082850 (2 ^ m - 1 + x) = L) ↔
        (1 ≤ x ∧ A082850 x = L) := by
      rcases Nat.eq_zero_or_pos x with rfl | hx0
      · rcases Nat.eq_zero_or_pos m with rfl | hm
        · simp
        · rw [Nat.add_zero, A082850_w m hm]
          constructor
          · rintro ⟨_, h⟩; exact absurd h.symm hL
          · rintro ⟨h, _⟩; omega
      · rw [A082850_shift m x hx0 (by omega)]
        constructor
        · rintro ⟨_, h⟩; exact ⟨hx0, h⟩
        · rintro ⟨_, h⟩; exact ⟨by omega, h⟩
    rw [← Nat.add_assoc, Nat.count_succ, Nat.count_succ, ih (by omega)]
    simp only [key]
    omega

theorem count_even (m : ℕ) : ∀ L, 1 ≤ L → L < m →
    Even (Nat.count (fun k => 1 ≤ k ∧ A082850 k = L) (2 ^ m - 1)) := by
  induction m with
  | zero => intro L _ h; omega
  | succ m ih =>
    intro L hL1 hLm
    have hp1 := one_le_pow2 m
    have hw : 2 ^ (m + 1) - 1 = (2 ^ m - 1) + 2 ^ m := by rw [pow_succ]; omega
    rw [hw]
    rcases Nat.lt_or_ge L m with h | h
    · rw [count_shift m L (2 ^ m) (by omega) le_rfl]
      have hc : Nat.count (fun k => 1 ≤ k ∧ A082850 k = L) (2 ^ m) =
          Nat.count (fun k => 1 ≤ k ∧ A082850 k = L) (2 ^ m - 1) := by
        have h2 : 2 ^ m = 2 ^ m - 1 + 1 := by omega
        conv_lhs => rw [h2]
        rw [Nat.count_succ, A082850_w m (by omega)]
        have : ¬ (1 ≤ 2 ^ m - 1 ∧ m = L) := by omega
        simp [this]
      rw [hc]
      exact ⟨_, rfl⟩
    · have hLm' : L = m := by omega
      rw [hLm']
      have hm1 : 1 ≤ m := by omega
      have h2 := two_le_pow2 m hm1
      have h3 : 2 ^ m - 1 + 2 ^ m = (2 ^ m - 1 + (2 ^ m - 1)) + 1 := by omega
      rw [h3, Nat.count_succ, count_top_one m (2 ^ m - 1) hm1 (by omega) le_rfl,
        A082850_shift m _ (by omega) le_rfl, A082850_w m hm1]
      have h4 : 1 ≤ 2 ^ m - 1 + (2 ^ m - 1) := by omega
      rw [if_pos ⟨h4, rfl⟩]
      exact ⟨1, rfl⟩

/-! ## Good pairs -/

/-- `p < q` are consecutive nodes of level `L`, in positions `2i` and `2i+1`. -/
abbrev Good (L p q : ℕ) : Prop :=
  1 ≤ p ∧ p < q ∧ A082850 p = L ∧ A082850 q = L ∧
  Even (Nat.count (fun k => 1 ≤ k ∧ A082850 k = L) p) ∧
  Nat.count (fun k => 1 ≤ k ∧ A082850 k = L) q =
    Nat.count (fun k => 1 ≤ k ∧ A082850 k = L) p + 1

theorem good_a {L p q : ℕ} (hg : Good L p q) : a p = q ∧ a q = p := by
  obtain ⟨h1, hpq, hp, hq, he, hc⟩ := hg
  have hq1 : 1 ≤ q := by omega
  constructor
  · unfold a
    rw [hp, Nat.xor_one_of_even he, ← hc]
    exact Nat.nth_count (p := fun k => 1 ≤ k ∧ A082850 k = L) ⟨hq1, hq⟩
  · unfold a
    rw [hq, hc, Nat.xor_one_of_odd he.add_one, Nat.add_sub_cancel]
    exact Nat.nth_count (p := fun k => 1 ≤ k ∧ A082850 k = L) ⟨h1, hp⟩

theorem good_top (m : ℕ) (hm : 1 ≤ m) : Good m (2 ^ m - 1) (2 ^ m - 1 + (2 ^ m - 1)) := by
  have h2 := two_le_pow2 m hm
  refine ⟨by omega, by omega, A082850_w m hm, ?_, ?_, ?_⟩
  · rw [A082850_shift m _ (by omega) le_rfl, A082850_w m hm]
  · rw [count_top_zero m _ le_rfl]; exact ⟨0, rfl⟩
  · rw [count_top_one m _ hm (by omega) le_rfl, count_top_zero m _ le_rfl]

theorem good_shift (m : ℕ) {L p q : ℕ} (hg : Good L p q) (hq : q < 2 ^ m - 1) :
    Good L (2 ^ m - 1 + p) (2 ^ m - 1 + q) := by
  obtain ⟨h1, hpq, hp, hq', he, hc⟩ := hg
  have hLm : L < m := by rw [← hp]; exact A082850_lt m p h1 (by omega)
  have hL1 : 1 ≤ L := by rw [← hp]; exact (A082850_pos p h1).1
  refine ⟨by omega, by omega, ?_, ?_, ?_, ?_⟩
  · rw [A082850_shift m p h1 (by omega), hp]
  · rw [A082850_shift m q (by omega) (by omega), hq']
  · rw [count_shift m L p (by omega) (by omega)]
    exact (count_even m L hL1 hLm).add he
  · rw [count_shift m L q (by omega) (by omega), count_shift m L p (by omega) (by omega), hc,
      Nat.add_assoc]

theorem exists_pair (m : ℕ) : ∀ n, 1 ≤ n → n < 2 ^ m - 1 →
    ∃ p q, Good (A082850 n) p q ∧ q < 2 ^ m - 1 ∧ (n = p ∨ n = q) := by
  induction m with
  | zero => intro n _ h2; simp at h2
  | succ m ih =>
    intro n h1 h2
    have hp1 := one_le_pow2 m
    have hw : 2 ^ (m + 1) - 1 = 2 * (2 ^ m - 1) + 1 := by rw [pow_succ]; omega
    rcases Nat.lt_or_ge n (2 ^ m - 1) with h | h
    · obtain ⟨p, q, hg, hq, hn⟩ := ih n h1 h
      exact ⟨p, q, hg, by omega, hn⟩
    · have hm : 1 ≤ m := by
        rcases Nat.eq_zero_or_pos m with rfl | hm
        · simp at h2; omega
        · exact hm
      rcases Nat.lt_or_ge (2 ^ m - 1) n with h' | h'
      · rcases Nat.lt_or_ge n (2 * (2 ^ m - 1)) with h'' | h''
        · obtain ⟨p, q, hg, hq, hn⟩ := ih (n - (2 ^ m - 1)) (by omega) (by omega)
          have hlev : A082850 n = A082850 (n - (2 ^ m - 1)) := by
            have := A082850_shift m (n - (2 ^ m - 1)) (by omega) (by omega)
            rwa [show 2 ^ m - 1 + (n - (2 ^ m - 1)) = n by omega] at this
          refine ⟨2 ^ m - 1 + p, 2 ^ m - 1 + q, ?_, by omega, by omega⟩
          rw [hlev]
          exact good_shift m hg hq
        · have hn : n = 2 ^ m - 1 + (2 ^ m - 1) := by omega
          refine ⟨2 ^ m - 1, 2 ^ m - 1 + (2 ^ m - 1), ?_, by omega, Or.inr hn⟩
          rw [hn, A082850_shift m _ (by omega) le_rfl, A082850_w m hm]
          exact good_top m hm
      · have hn : n = 2 ^ m - 1 := by omega
        refine ⟨2 ^ m - 1, 2 ^ m - 1 + (2 ^ m - 1), ?_, by omega, Or.inl hn⟩
        rw [hn, A082850_w m hm]
        exact good_top m hm

theorem a_w (m : ℕ) (hm : 1 ≤ m) : a (2 ^ m - 1) = 2 ^ m - 1 + (2 ^ m - 1) :=
  (good_a (good_top m hm)).1

theorem a_2w (m : ℕ) (hm : 1 ≤ m) : a (2 ^ m - 1 + (2 ^ m - 1)) = 2 ^ m - 1 :=
  (good_a (good_top m hm)).2

theorem a_shift (m k : ℕ) (hk1 : 1 ≤ k) (hk2 : k < 2 ^ m - 1) :
    a (2 ^ m - 1 + k) = 2 ^ m - 1 + a k := by
  obtain ⟨p, q, hg, hq, hn⟩ := exists_pair m k hk1 hk2
  have h1 := good_a hg
  have h2 := good_a (good_shift m hg hq)
  rcases hn with rfl | rfl
  · rw [h1.1, h2.1]
  · rw [h1.2, h2.2]

/-! ## Skew-binary digit lists -/

theorem skewValFrom_append (i : ℕ) (l : List ℕ) (x : ℕ) :
    skewValFrom i (l ++ [x]) = skewValFrom i l + x * (2 ^ (i + l.length + 1) - 1) := by
  induction l generalizing i with
  | nil => simp [skewValFrom]
  | cons d ds ih =>
    simp only [List.cons_append, skewValFrom, ih, List.length_cons]
    rw [show i + 1 + ds.length + 1 = i + (ds.length + 1) + 1 by omega]
    ac_rfl

theorem skewVal_append (l : List ℕ) (x : ℕ) :
    skewVal (l ++ [x]) = skewVal l + x * (2 ^ (l.length + 1) - 1) := by
  unfold skewVal
  rw [skewValFrom_append, Nat.zero_add]

theorem skewValFrom_eq_zero_iff (i : ℕ) (l : List ℕ) :
    skewValFrom i l = 0 ↔ ∀ j, l.getD j 0 = 0 := by
  induction l generalizing i with
  | nil => simp [skewValFrom]
  | cons d ds ih =>
    simp only [skewValFrom, Nat.add_eq_zero_iff, ih]
    have h2 := two_le_pow2 (i + 1) (by omega)
    have hw : 2 ^ (i + 1) - 1 ≠ 0 := by omega
    constructor
    · rintro ⟨h1, h2⟩ j
      rcases j with _ | j
      · simpa using (Nat.mul_eq_zero.mp h1).resolve_right hw
      · simpa using h2 j
    · intro h
      refine ⟨?_, fun j => by simpa using h (j + 1)⟩
      have := h 0
      simp at this
      simp [this]

theorem getD_snoc (l : List ℕ) (x i : ℕ) :
    (l ++ [x]).getD i 0 = if i < l.length then l.getD i 0 else if i = l.length then x else 0 := by
  split_ifs with h1 h2
  · exact List.getD_append _ _ _ _ h1
  · rw [List.getD_append_right _ _ _ _ (by omega), h2, Nat.sub_self]; simp
  · rw [List.getD_append_right _ _ _ _ (by omega)]
    exact List.getD_eq_default _ _ (by simp; omega)

theorem canon_snoc {l : List ℕ} {x : ℕ}
    (h1 : ∀ i, (l ++ [x]).getD i 0 ≤ 2)
    (h2 : ∀ i j, j < i → (l ++ [x]).getD i 0 = 2 → (l ++ [x]).getD j 0 = 0) :
    (∀ i, l.getD i 0 ≤ 2) ∧ (∀ i j, j < i → l.getD i 0 = 2 → l.getD j 0 = 0) ∧ x ≤ 2 ∧
      (x = 2 → ∀ j, l.getD j 0 = 0) := by
  have hl : ∀ i, l.length ≤ i → l.getD i 0 = 0 := fun i hi => List.getD_eq_default _ _ hi
  refine ⟨fun i => ?_, fun i j hji hi => ?_, ?_, fun hx j => ?_⟩
  · by_cases hi : i < l.length
    · have := h1 i; rwa [getD_snoc, if_pos hi] at this
    · rw [hl i (by omega)]; omega
  · by_cases hil : i < l.length
    · have := h2 i j hji (by rw [getD_snoc, if_pos hil]; exact hi)
      rwa [getD_snoc, if_pos (by omega : j < l.length)] at this
    · rw [hl i (by omega)] at hi; omega
  · have := h1 l.length; rwa [getD_snoc, if_neg (lt_irrefl _), if_pos rfl] at this
  · by_cases hj : j < l.length
    · have := h2 l.length j hj (by rw [getD_snoc, if_neg (lt_irrefl _), if_pos rfl]; exact hx)
      rwa [getD_snoc, if_pos hj] at this
    · exact hl j (by omega)

theorem canon_snoc_intro {l : List ℕ} {x : ℕ} (c1 : ∀ i, l.getD i 0 ≤ 2)
    (c2 : ∀ i j, j < i → l.getD i 0 = 2 → l.getD j 0 = 0) (hx : x ≤ 2)
    (hx2 : x = 2 → ∀ j, l.getD j 0 = 0) :
    (∀ i, (l ++ [x]).getD i 0 ≤ 2) ∧
      (∀ i j, j < i → (l ++ [x]).getD i 0 = 2 → (l ++ [x]).getD j 0 = 0) := by
  constructor
  · intro i
    rw [getD_snoc]
    split_ifs
    · exact c1 i
    · exact hx
    · omega
  · intro i j hji hi
    rw [getD_snoc] at hi
    have hj : j < l.length := by split_ifs at hi with h1 h2 <;> omega
    rw [getD_snoc, if_pos hj]
    split_ifs at hi with h1 h2
    · exact c2 i j hji hi
    · exact hx2 hi j

theorem skew_bound (l : List ℕ) (h1 : ∀ i, l.getD i 0 ≤ 2)
    (h2 : ∀ i j, j < i → l.getD i 0 = 2 → l.getD j 0 = 0) :
    skewVal l ≤ 2 * (2 ^ l.length - 1) := by
  induction l using List.reverseRecOn with
  | nil => simp [skewVal, skewValFrom]
  | append_singleton l x ih =>
    obtain ⟨c1, c2, hx, hx2⟩ := canon_snoc h1 h2
    have ih' := ih c1 c2
    rw [skewVal_append, List.length_append, List.length_singleton]
    have hp := one_le_pow2 l.length
    have hps : 2 ^ (l.length + 1) = 2 ^ l.length * 2 := pow_succ 2 l.length
    rcases (by omega : x = 0 ∨ x = 1 ∨ x = 2) with rfl | rfl | rfl
    · omega
    · omega
    · have : skewVal l = 0 := (skewValFrom_eq_zero_iff 0 l).mpr (hx2 rfl)
      omega

theorem replaceLowest_length (l : List ℕ) : (replaceLowest l).length = l.length := by
  induction l with
  | nil => rfl
  | cons d ds ih =>
    rcases d with _ | e
    · simp only [replaceLowest, List.length_cons, ih]
    · simp only [replaceLowest, List.length_cons]

theorem replaceLowest_snoc_zero (l : List ℕ) (x : ℕ) (hl : ∀ j, l.getD j 0 = 0) (hx : 1 ≤ x) :
    replaceLowest (l ++ [x]) = l ++ [3 - x] := by
  induction l with
  | nil =>
    obtain ⟨y, rfl⟩ : ∃ y, x = y + 1 := ⟨x - 1, by omega⟩
    rfl
  | cons d ds ih =>
    have hd : d = 0 := by simpa using hl 0
    subst hd
    simp only [List.cons_append, replaceLowest]
    rw [ih (fun j => by simpa using hl (j + 1))]

theorem replaceLowest_snoc_nz (l : List ℕ) (x : ℕ) (hl : ¬ ∀ j, l.getD j 0 = 0) :
    replaceLowest (l ++ [x]) = replaceLowest l ++ [x] := by
  induction l with
  | nil => exact absurd (fun j => by simp) hl
  | cons d ds ih =>
    rcases d with _ | e
    · have hds : ¬ ∀ j, ds.getD j 0 = 0 := by
        intro h
        apply hl
        intro j
        rcases j with _ | j
        · simp
        · simpa using h j
      simp only [List.cons_append, replaceLowest]
      rw [ih hds]
    · simp only [List.cons_append, replaceLowest]

/-- The rule, for any canonical digit list. -/
theorem rule (l : List ℕ) (h1 : ∀ i, l.getD i 0 ≤ 2)
    (h2 : ∀ i j, j < i → l.getD i 0 = 2 → l.getD j 0 = 0) (hn : 1 ≤ skewVal l) :
    a (skewVal l) = skewVal (replaceLowest l) := by
  induction l using List.reverseRecOn with
  | nil => simp [skewVal, skewValFrom] at hn
  | append_singleton l x ih =>
    obtain ⟨c1, c2, hx, hx2⟩ := canon_snoc h1 h2
    have hb := skew_bound l c1 c2
    have hp := one_le_pow2 l.length
    have hps : 2 ^ (l.length + 1) = 2 ^ l.length * 2 := pow_succ 2 l.length
    have hm : 1 ≤ l.length + 1 := by omega
    rw [skewVal_append] at hn ⊢
    by_cases hz : ∀ j, l.getD j 0 = 0
    · have h0 : skewVal l = 0 := (skewValFrom_eq_zero_iff 0 l).mpr hz
      rw [h0] at hn ⊢
      have hx1 : 1 ≤ x := by
        rcases Nat.eq_zero_or_pos x with rfl | h
        · simp at hn
        · exact h
      rw [replaceLowest_snoc_zero l x hz hx1, skewVal_append, h0]
      rcases (by omega : x = 1 ∨ x = 2) with rfl | rfl
      · simp only [Nat.zero_add, Nat.one_mul, show (3 : ℕ) - 1 = 2 from rfl]
        rw [a_w _ hm]
        omega
      · simp only [Nat.zero_add, Nat.one_mul, show (3 : ℕ) - 2 = 1 from rfl]
        rw [show 2 * (2 ^ (l.length + 1) - 1) =
          2 ^ (l.length + 1) - 1 + (2 ^ (l.length + 1) - 1) by omega, a_2w _ hm]
    · rw [replaceLowest_snoc_nz l x hz, skewVal_append, replaceLowest_length]
      have hv : 1 ≤ skewVal l := by
        rcases Nat.eq_zero_or_pos (skewVal l) with h | h
        · exact absurd ((skewValFrom_eq_zero_iff 0 l).mp h) hz
        · exact h
      have ih' := ih c1 c2 hv
      rcases (by omega : x = 0 ∨ x = 1 ∨ x = 2) with rfl | rfl | rfl
      · simp only [Nat.zero_mul, Nat.add_zero]
        exact ih'
      · simp only [Nat.one_mul]
        rw [Nat.add_comm (skewVal l), a_shift _ _ hv (by omega), ih']
        omega
      · exact absurd (hx2 rfl) hz

theorem exists_skew (m : ℕ) : ∀ n, n ≤ 2 * (2 ^ m - 1) → ∃ l : List ℕ, l.length = m ∧
    (∀ i, l.getD i 0 ≤ 2) ∧ (∀ i j, j < i → l.getD i 0 = 2 → l.getD j 0 = 0) ∧
      skewVal l = n := by
  induction m with
  | zero =>
    intro n hn
    refine ⟨[], rfl, by simp, by simp, ?_⟩
    simp at hn
    simp [skewVal, skewValFrom, hn]
  | succ m ih =>
    intro n hn
    have hp := one_le_pow2 m
    have hps : 2 ^ (m + 1) = 2 ^ m * 2 := pow_succ 2 m
    rcases Nat.lt_or_ge (2 * (2 ^ m - 1)) n with h | h
    · rcases Nat.lt_or_ge n (2 * (2 ^ (m + 1) - 1)) with h' | h'
      · obtain ⟨l, hl, c1, c2, hv⟩ := ih (n - (2 ^ (m + 1) - 1)) (by omega)
        obtain ⟨d1, d2⟩ := canon_snoc_intro (x := 1) c1 c2 (by norm_num) (by omega)
        refine ⟨l ++ [1], by simp [hl], d1, d2, ?_⟩
        rw [skewVal_append, hv, hl]
        omega
      · obtain ⟨l, hl, c1, c2, hv⟩ := ih 0 (by omega)
        have hz := (skewValFrom_eq_zero_iff 0 l).mp hv
        obtain ⟨d1, d2⟩ := canon_snoc_intro (x := 2) c1 c2 le_rfl (fun _ => hz)
        refine ⟨l ++ [2], by simp [hl], d1, d2, ?_⟩
        rw [skewVal_append, hv, hl]
        omega
    · obtain ⟨l, hl, c1, c2, hv⟩ := ih n h
      obtain ⟨d1, d2⟩ := canon_snoc_intro (x := 0) c1 c2 (by norm_num) (by omega)
      refine ⟨l ++ [0], by simp [hl], d1, d2, ?_⟩
      rw [skewVal_append, hv]
      omega

theorem claim_holds : Claim := by
  intro n hn
  refine ⟨?_, ?_⟩
  · obtain ⟨l, _, c1, c2, hv⟩ := exists_skew n n (by have := lt_two_pow' n; omega)
    exact ⟨l, c1, c2, hv⟩
  · rintro ds ⟨c1, c2, hv⟩
    rw [← hv]
    exact rule ds c1 c2 (by omega)

end MathsFactory.OeisA361198

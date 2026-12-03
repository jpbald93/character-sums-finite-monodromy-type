import PaperCS.Defs

namespace PaperCS

/-! ### The three counterexample families for condition (C)

If `d ≥ 3`, a single unit `k` with `3 * min k (m-k) ≥ m` refutes (C). The three families
below are the paper's proof of Lemma 4.1: `m` odd, `4 ∣ m`, and `m ≡ 2 (mod 4)`. -/

lemma coprime_two_mul_add_one (k : ℕ) : Nat.Coprime k (2 * k + 1) := by
  have h : 2 * k + 1 = k + (k + 1) := by ring
  rw [h]
  exact (Nat.coprime_self_add_right (m := k) (n := k + 1)).mpr
    ((Nat.coprime_self_add_right (m := k) (n := 1)).mpr (by simp))

lemma coprime_four_mul_sub_one {t : ℕ} (ht : 1 ≤ t) :
    Nat.Coprime (2 * t - 1) (4 * t) := by
  have h : 4 * t = 2 + 2 * (2 * t - 1) := by omega
  rw [h, Nat.coprime_add_mul_right_right]
  exact Nat.coprime_two_right.mpr ⟨t - 1, by omega⟩

lemma coprime_four_mul_add_two {t : ℕ} (ht : 1 ≤ t) :
    Nat.Coprime (2 * t - 1) (4 * t + 2) := by
  have h : 4 * t + 2 = 4 + 2 * (2 * t - 1) := by omega
  rw [h, Nat.coprime_add_mul_right_right]
  have hod : Odd (2 * t - 1) := ⟨t - 1, by omega⟩
  exact Nat.Coprime.mul_right (Nat.coprime_two_right.mpr hod) (Nat.coprime_two_right.mpr hod)

lemma not_condC_odd {m d : ℕ} (hm : 3 ≤ m) (hd : 3 ≤ d) (ho : Odd m) : ¬ condC m d := by
  obtain ⟨k, rfl⟩ := ho
  intro h
  have hk1 : 1 ≤ k := by omega
  have hmem : k ∈ Finset.Ico 1 (2 * k + 1) := Finset.mem_Ico.mpr ⟨hk1, by omega⟩
  have hlt := h k hmem (coprime_two_mul_add_one k)
  have hmin : min k (2 * k + 1 - k) = k := by omega
  rw [hmin] at hlt
  have h3 : 3 * k ≤ d * k := Nat.mul_le_mul_right k hd
  have : 3 * k < 2 * k + 1 := lt_of_le_of_lt h3 hlt
  omega

lemma not_condC_four {m d : ℕ} (hm : 8 ≤ m) (hd : 3 ≤ d) (h4 : 4 ∣ m) : ¬ condC m d := by
  obtain ⟨t, rfl⟩ := h4
  intro h
  have ht : 2 ≤ t := by omega
  have hmem : 2 * t - 1 ∈ Finset.Ico 1 (4 * t) :=
    Finset.mem_Ico.mpr ⟨by omega, by omega⟩
  have hlt := h (2 * t - 1) hmem (coprime_four_mul_sub_one (by omega))
  have hmin : min (2 * t - 1) (4 * t - (2 * t - 1)) = 2 * t - 1 := by omega
  rw [hmin] at hlt
  have h3 : 3 * (2 * t - 1) ≤ d * (2 * t - 1) := Nat.mul_le_mul_right _ hd
  have : 3 * (2 * t - 1) < 4 * t := lt_of_le_of_lt h3 hlt
  omega

lemma not_condC_two {m d : ℕ} (hm : 14 ≤ m) (hd : 3 ≤ d) (h2 : m % 4 = 2) : ¬ condC m d := by
  obtain ⟨t, rfl⟩ : ∃ t, m = 4 * t + 2 := ⟨m / 4, by omega⟩
  intro h
  have ht : 3 ≤ t := by omega
  have hmem : 2 * t - 1 ∈ Finset.Ico 1 (4 * t + 2) :=
    Finset.mem_Ico.mpr ⟨by omega, by omega⟩
  have hlt := h (2 * t - 1) hmem (coprime_four_mul_add_two (by omega))
  have hmin : min (2 * t - 1) (4 * t + 2 - (2 * t - 1)) = 2 * t - 1 := by omega
  rw [hmin] at hlt
  have h3 : 3 * (2 * t - 1) ≤ d * (2 * t - 1) := Nat.mul_le_mul_right _ hd
  have : 3 * (2 * t - 1) < 4 * t + 2 := lt_of_le_of_lt h3 hlt
  omega

/-- Every unit class of `ℤ/4` and `ℤ/6` has `min k (m-k) = 1`; for `10` the class `3`
has `min = 3`, and `9 < 10`. These four lemmas are condition (C) at the five pairs. -/
lemma condC_four_three : condC 4 3 := by
  intro k hk hcop
  obtain ⟨h1, h2⟩ := Finset.mem_Ico.mp hk
  interval_cases k <;> simp_all <;> exact absurd hcop (by decide)

lemma condC_six_three : condC 6 3 := by
  intro k hk hcop
  obtain ⟨h1, h2⟩ := Finset.mem_Ico.mp hk
  interval_cases k <;> simp_all <;> exact absurd hcop (by decide)

lemma condC_six_four : condC 6 4 := by
  intro k hk hcop
  obtain ⟨h1, h2⟩ := Finset.mem_Ico.mp hk
  interval_cases k <;> simp_all <;> exact absurd hcop (by decide)

lemma condC_six_five : condC 6 5 := by
  intro k hk hcop
  obtain ⟨h1, h2⟩ := Finset.mem_Ico.mp hk
  interval_cases k <;> simp_all <;> exact absurd hcop (by decide)

lemma condC_ten_three : condC 10 3 := by
  intro k hk hcop
  obtain ⟨h1, h2⟩ := Finset.mem_Ico.mp hk
  interval_cases k <;> simp_all <;> exact absurd hcop (by decide)

/-- Lemma 4.1 of the paper: for `d ≥ 3` and `m ≥ 3`, condition (C) holds exactly for the
five pairs of Coxeter's list. -/
theorem condC_iff (hm : 3 ≤ m) (hd : 3 ≤ d) :
    condC m d ↔ (m, d) ∈ goodPairs := by
  constructor
  · intro h
    have hmod : m % 2 = 0 := by
      rcases Nat.even_or_odd m with he | ho
      · exact Nat.even_iff.mp he
      · exact absurd h (not_condC_odd hm hd ho)
    have hmod4 : m % 4 = 0 ∨ m % 4 = 2 := by omega
    rcases hmod4 with h0 | h2
    · have h4 : 4 ∣ m := Nat.dvd_of_mod_eq_zero h0
      have hlt : m < 8 := by
        by_contra hge
        exact not_condC_four (by omega) hd h4 h
      have hm4 : m = 4 := by omega
      subst hm4
      have hd3 : d = 3 := by
        have hmem : 1 ∈ Finset.Ico 1 4 := by decide
        have hlt := h 1 hmem (by decide : Nat.Coprime 1 4)
        simp at hlt
        omega
      subst hd3
      simp [goodPairs]
    · have hlt : m < 14 := by
        by_contra hge
        exact not_condC_two (by omega) hd h2 h
      have hm6 : m = 6 ∨ m = 10 := by omega
      rcases hm6 with rfl | rfl
      · have hd' : d = 3 ∨ d = 4 ∨ d = 5 := by
          have hmem : 1 ∈ Finset.Ico 1 6 := by decide
          have hlt := h 1 hmem (by decide : Nat.Coprime 1 6)
          simp at hlt
          omega
        rcases hd' with rfl | rfl | rfl <;> simp [goodPairs]
      · have hd3 : d = 3 := by
          have hmem : 3 ∈ Finset.Ico 1 10 := by decide
          have hlt := h 3 hmem (by decide : Nat.Coprime 3 10)
          simp at hlt
          omega
        subst hd3
        simp [goodPairs]
  · intro h
    simp only [goodPairs, Finset.mem_insert, Finset.mem_singleton] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact condC_four_three
    · exact condC_six_three
    · exact condC_six_four
    · exact condC_six_five
    · exact condC_ten_three

end PaperCS

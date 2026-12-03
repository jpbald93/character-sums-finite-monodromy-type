import PaperCS

/-- Layer 13: the blind writer's condition (C): distance to *some* integer. -/
def blind_condC (m d : ℕ) : Prop :=
  ∀ k : ℕ, 0 < k → k < m → Nat.Coprime k m →
    ∃ z : ℤ, |(k : ℚ) / (m : ℚ) - (z : ℚ)| < (1 : ℚ) / (d : ℚ)

lemma min_div_le_abs (m k : ℕ) (z : ℤ) (h1 : 0 < k) (h2 : k < m) :
    ((min k (m - k) : ℕ) : ℚ) / (m : ℚ) ≤ |(k : ℚ) / (m : ℚ) - (z : ℚ)| := by
  have hm : (0:ℚ) < (m:ℚ) := by exact_mod_cast (Nat.lt_trans h1 h2)
  rcases le_or_gt z 0 with hz | hz
  · have hle : (k:ℚ)/(m:ℚ) - (z:ℚ) ≤ |(k:ℚ)/(m:ℚ) - (z:ℚ)| := le_abs_self _
    have hmin : ((min k (m-k) : ℕ) : ℚ) ≤ (k:ℚ) := by
      exact_mod_cast Nat.min_le_left k (m-k)
    have hdiv : ((min k (m-k) : ℕ) : ℚ)/(m:ℚ) ≤ (k:ℚ)/(m:ℚ) :=
      div_le_div_of_nonneg_right hmin (le_of_lt hm)
    have hzq : (z:ℚ) ≤ 0 := by exact_mod_cast hz
    linarith
  · have hle : -((k:ℚ)/(m:ℚ) - (z:ℚ)) ≤ |(k:ℚ)/(m:ℚ) - (z:ℚ)| := neg_le_abs _
    have hmin : ((min k (m-k) : ℕ) : ℚ) ≤ ((m-k : ℕ) : ℚ) := by
      exact_mod_cast Nat.min_le_right k (m-k)
    have hkn : k ≤ m := Nat.le_of_lt h2
    have hmk : ((m-k : ℕ) : ℚ) = (m:ℚ) - (k:ℚ) := by rw [Nat.cast_sub hkn]
    have hdiv : ((min k (m-k) : ℕ) : ℚ)/(m:ℚ) ≤ ((m:ℚ)-(k:ℚ))/(m:ℚ) := by
      rw [← hmk]; exact div_le_div_of_nonneg_right hmin (le_of_lt hm)
    have h3 : ((m:ℚ)-(k:ℚ))/(m:ℚ) = 1 - (k:ℚ)/(m:ℚ) := by field_simp
    have hzq : (1:ℚ) ≤ (z:ℚ) := by exact_mod_cast hz
    linarith

theorem blind_condC_iff_condC (m d : ℕ) (hm : 0 < m) (hd : 0 < d) :
    blind_condC m d ↔ PaperCS.condC m d := by
  have hm' : (0:ℚ) < (m:ℚ) := by exact_mod_cast hm
  have hd' : (0:ℚ) < (d:ℚ) := by exact_mod_cast hd
  constructor
  · intro h k hk hcop
    obtain ⟨h1, h2⟩ := Finset.mem_Ico.mp hk
    obtain ⟨z, hz⟩ := h k h1 h2 hcop
    have hle := min_div_le_abs m k z h1 h2
    have hlt : ((min k (m-k) : ℕ) : ℚ)/(m:ℚ) < 1/(d:ℚ) := lt_of_le_of_lt hle hz
    have hmul := mul_lt_mul_of_pos_right hlt (mul_pos hm' hd')
    have e1 : ((min k (m-k) : ℕ) : ℚ)/(m:ℚ) * ((m:ℚ)*(d:ℚ))
        = ((min k (m-k) : ℕ) : ℚ) * (d:ℚ) := by field_simp
    have e2 : (1/(d:ℚ)) * ((m:ℚ)*(d:ℚ)) = (m:ℚ) := by field_simp
    rw [e1, e2] at hmul
    have hq' : ((min k (m-k) * d : ℕ) : ℚ) < (m:ℚ) := by
      have hcast : ((min k (m-k) * d : ℕ) : ℚ) = ((min k (m-k) : ℕ) : ℚ) * (d:ℚ) := by
        push_cast; ring
      rw [hcast]; exact hmul
    have hfin : min k (m-k) * d < m := by exact_mod_cast hq'
    simpa [Nat.mul_comm] using hfin
  · intro h k h1 h2 hcop
    have hk : k ∈ Finset.Ico 1 m := Finset.mem_Ico.mpr ⟨h1, h2⟩
    have hlt := h k hk hcop
    have hq : ((min k (m-k) : ℕ) : ℚ) * (d:ℚ) < (m:ℚ) := by
      have : ((d * min k (m-k) : ℕ) : ℚ) < (m:ℚ) := by exact_mod_cast hlt
      push_cast at this ⊢
      linarith
    have hpos : (0:ℚ) < (m:ℚ)*(d:ℚ) := mul_pos hm' hd'
    have hstep := div_lt_div_of_pos_right hq hpos
    have e1 : ((min k (m-k) : ℕ) : ℚ)*(d:ℚ)/((m:ℚ)*(d:ℚ))
        = ((min k (m-k) : ℕ) : ℚ)/(m:ℚ) := by field_simp
    have e2 : (m:ℚ)/((m:ℚ)*(d:ℚ)) = 1/(d:ℚ) := by field_simp
    rw [e1, e2] at hstep
    by_cases hc : k ≤ m - k
    · refine ⟨0, ?_⟩
      have hmin : min k (m-k) = k := Nat.min_eq_left hc
      have hkq : (k:ℚ)/(m:ℚ) < 1/(d:ℚ) := by rwa [hmin] at hstep
      have hz : (k:ℚ)/(m:ℚ) - ((0:ℤ):ℚ) = (k:ℚ)/(m:ℚ) := by push_cast; ring
      rw [hz, abs_of_nonneg (by positivity)]
      exact hkq
    · push_neg at hc
      refine ⟨1, ?_⟩
      have hmin : min k (m-k) = m - k := Nat.min_eq_right (le_of_lt hc)
      have hkn : k ≤ m := Nat.le_of_lt h2
      have hmk : ((m-k : ℕ) : ℚ)/(m:ℚ) = 1 - (k:ℚ)/(m:ℚ) := by
        rw [Nat.cast_sub hkn]; field_simp
      have hthis : 1 - (k:ℚ)/(m:ℚ) < 1/(d:ℚ) := by rw [← hmk]; rwa [hmin] at hstep
      have hkq : (k:ℚ) ≤ (m:ℚ) := by exact_mod_cast hkn
      have hkle : (k:ℚ)/(m:ℚ) ≤ 1 := by rw [div_le_one hm']; exact hkq
      have hz : (k:ℚ)/(m:ℚ) - ((1:ℤ):ℚ) = -((1:ℚ) - (k:ℚ)/(m:ℚ)) := by push_cast; ring
      rw [hz, abs_neg, abs_of_nonneg (by linarith)]
      linarith

/-- Layer 13: the blind writer's Eisenstein norm is the paper's norm, definitionally. -/
def blind_enorm (a b : ℤ) : ℤ := a ^ 2 - a * b + b ^ 2

example : blind_enorm = PaperCS.enorm := rfl

/-- The blind writer's named theorem, proved from the paper's classification and the
definition bridge above. -/
theorem blind_list_proved {m d : ℕ} (hm : 3 ≤ m) (hd : 3 ≤ d) :
    blind_condC m d ↔ (m, d) ∈ ({(4,3), (6,3), (6,4), (6,5), (10,3)} : Finset (ℕ × ℕ)) :=
  (blind_condC_iff_condC m d (by omega) (by omega)).trans (PaperCS.condC_iff hm hd)

#print axioms blind_list_proved

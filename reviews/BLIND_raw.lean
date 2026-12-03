```lean
import Mathlib

-- Condition (C): ‖k/m‖ < 1/d for every k ∈ (Z/mZ)^×, where ‖t‖ is the distance to the nearest integer.
-- Here m ≥ 3, d ≥ 2, and k runs over the residue classes coprime to m,
-- represented by integers 0 < k < m.
def blind_condC (m d : ℕ) : Prop :=
  ∀ k : ℕ, 0 < k → k < m → Nat.Coprime k m →
    ∃ z : ℤ, |(k : ℚ) / (m : ℚ) - (z : ℚ)| < (1 : ℚ) / (d : ℚ)

-- Lemma (the list). Let d ≥ 3 and m ≥ 3. Condition (C) holds if and only if
-- (m,d) ∈ {(4,3), (6,3), (6,4), (6,5), (10,3)}.
variable {m d : ℕ}

theorem blind_condC_iff (hm : 3 ≤ m) (hd : 3 ≤ d) :
    blind_condC m d ↔ (m, d) ∈ ({(4,3), (6,3), (6,4), (6,5), (10,3)} : Finset (ℕ × ℕ)) := by
  sorry

-- The Eisenstein norm of z = a + bω is N(z) = a² − ab + b², where ω² + ω + 1 = 0.
def blind_enorm (a b : ℤ) : ℤ :=
  a ^ 2 - a * b + b ^ 2

-- If N(z) ≤ 4 then N(z) ∈ {0, 1, 3, 4}.
theorem blind_enorm_le_four {a b : ℤ} (h : blind_enorm a b ≤ 4) :
    blind_enorm a b = 0 ∨ blind_enorm a b = 1 ∨ blind_enorm a b = 3 ∨ blind_enorm a b = 4 := by
  sorry
```
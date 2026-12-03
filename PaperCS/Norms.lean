/-
  Paper C: the value-set arithmetic of §4.1 and §4.4, and the counting identities
  of Theorems B, C and G, checked as polynomial identities.
-/
import PaperCS.Defs

namespace PaperCS

/-- The norm form of the Eisenstein integers: `N(a + bω) = a² - ab + b²`. -/
def enorm (a b : ℤ) : ℤ := a ^ 2 - a * b + b ^ 2

/-- The value set of §4.1: an Eisenstein norm at most 4 is one of 0, 1, 3, 4. -/
theorem enorm_le_four {a b : ℤ} (h : enorm a b ≤ 4) :
    enorm a b = 0 ∨ enorm a b = 1 ∨ enorm a b = 3 ∨ enorm a b = 4 := by
  have h2 : 2 * enorm a b = a ^ 2 + b ^ 2 + (a - b) ^ 2 := by unfold enorm; ring
  have hnn : 0 ≤ enorm a b := by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg (a - b)]
  have ha : a ^ 2 ≤ 8 := by nlinarith [sq_nonneg b, sq_nonneg (a - b)]
  have hb : b ^ 2 ≤ 8 := by nlinarith [sq_nonneg a, sq_nonneg (a - b)]
  have hab : (a - b) ^ 2 ≤ 8 := by nlinarith [sq_nonneg a, sq_nonneg b]
  have ha1 : -3 < a := by nlinarith
  have ha2 : a < 3 := by nlinarith
  have hb1 : -3 < b := by nlinarith
  have hb2 : b < 3 := by nlinarith
  interval_cases a <;> interval_cases b <;> simp_all [enorm]

/-- The Löschian numbers at most 9, i.e. the value set of §4.4 for `d = 4`. -/
theorem enorm_le_nine {a b : ℤ} (h : enorm a b ≤ 9) :
    enorm a b = 0 ∨ enorm a b = 1 ∨ enorm a b = 3 ∨ enorm a b = 4 ∨
      enorm a b = 7 ∨ enorm a b = 9 := by
  have h2 : 2 * enorm a b = a ^ 2 + b ^ 2 + (a - b) ^ 2 := by unfold enorm; ring
  have hnn : 0 ≤ enorm a b := by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg (a - b)]
  have ha : a ^ 2 ≤ 18 := by nlinarith [sq_nonneg b, sq_nonneg (a - b)]
  have hb : b ^ 2 ≤ 18 := by nlinarith [sq_nonneg a, sq_nonneg (a - b)]
  have ha1 : -5 < a := by nlinarith
  have ha2 : a < 5 := by nlinarith
  have hb1 : -5 < b := by nlinarith
  have hb2 : b < 5 := by nlinarith
  interval_cases a <;> interval_cases b <;> simp_all [enorm]

/-- Theorem B: the three multiplicities add up to the total `q²(q-1)`. -/
theorem counts_sextic (q : ℚ) :
    q * (q ^ 2 - 1) / 4 + 2 * q ^ 2 * (q - 1) / 3 + q * (q - 1) * (q - 3) / 12
      = q ^ 2 * (q - 1) := by ring

/-- Theorem B: the second moment `N₁ + 4N₄ = q(q-1)²`. -/
theorem second_moment_sextic (q : ℚ) :
    2 * q ^ 2 * (q - 1) / 3 + 4 * (q * (q - 1) * (q - 3) / 12) = q * (q - 1) ^ 2 := by ring

/-- Theorem C: the four multiplicities add up to the total `q²(q-1)`. -/
theorem counts_quartic (q : ℚ) :
    q * (q - 1) * (3 * q + 1) / 8 + (q ^ 3 - q) / 3 + q * (q - 1) ^ 2 / 4
        + q * (q - 1) * (q - 5) / 24 = q ^ 2 * (q - 1) := by ring

/-- Theorem C: the second moment `N₁ + 2N₂ + 4N₄ = q(q-1)²`. -/
theorem second_moment_quartic (q : ℚ) :
    (q ^ 3 - q) / 3 + 2 * (q * (q - 1) ^ 2 / 4) + 4 * (q * (q - 1) * (q - 5) / 24)
      = q * (q - 1) ^ 2 := by ring

/-- Theorem G: the five multiplicities add up to the total `q²(q-1)`. -/
theorem counts_decic (q : ℚ) :
    q * (q ^ 2 - 1) / 4 + 2 * (q * (q - 1) ^ 2 / 5) + q * (q ^ 2 - 1) / 3
        + q * (q - 1) * (q - 11) / 60 = q ^ 2 * (q - 1) := by ring

/-- Theorem G: the second moment, using `φ² + φ⁻² = 3`. -/
theorem second_moment_decic (q : ℚ) :
    3 * (q * (q - 1) ^ 2 / 5) + q * (q ^ 2 - 1) / 3
        + 4 * (q * (q - 1) * (q - 11) / 60) = q * (q - 1) ^ 2 := by ring

/-- Proposition 7.6: solving the 3-adic system gives `n = q(q-1)²/5` and
`N₄ = q(q-1)(q-11)/60`. -/
theorem counts_at_three (q n N4 : ℚ)
    (h1 : 2 * n + N4 = q * (q - 1) * (5 * q - 7) / 12)
    (h2 : 3 * n + q * (q ^ 2 - 1) / 3 + 4 * N4 = q * (q - 1) ^ 2) :
    n = q * (q - 1) ^ 2 / 5 ∧ N4 = q * (q - 1) * (q - 11) / 60 := by
  constructor <;> linarith

end PaperCS

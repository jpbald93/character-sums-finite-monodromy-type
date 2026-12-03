/-
  Paper C: the Jacobi-sum arithmetic behind Proposition 2.4 and Lemma 2.5.
  These are instance claims: the proofs are Mathlib's general Jacobi-sum theorems,
  restated at the level the paper uses them.
-/
import PaperCS.Defs
import Mathlib.NumberTheory.JacobiSum.Basic

namespace PaperCS

open MulChar

/-- `J(χ,χ) · J(χ⁻¹,χ⁻¹) = #F`: the Jacobi sum has absolute value `√q`
(Proposition 2.4 / the case `d = 2` of Theorem A). -/
theorem jacobi_mul_inv {F F' : Type*} [Field F] [Fintype F] [Field F']
    (h : ringChar F' ≠ ringChar F) {χ : MulChar F F'} (hχ : χ ≠ 1) (hχ2 : χ * χ ≠ 1) :
    jacobiSum χ χ * jacobiSum χ⁻¹ χ⁻¹ = Fintype.card F :=
  jacobiSum_mul_jacobiSum_inv h hχ hχ hχ2

/-- `g(χ)³ = χ(-1) · #F · J(χ,χ)` for a character of order 3: the Hasse–Davenport
relation used in the proof of Lemma 4.1. -/
theorem gauss_cubed {F F' : Type*} [Field F] [Fintype F] [Field F']
    {χ : MulChar F F'} {ψ : AddChar F F'} (hχ : orderOf χ = 3) (hψ : ψ.IsPrimitive) :
    gaussSum χ ψ ^ 3 = χ (-1) * (Fintype.card F : F') * jacobiSum χ χ := by
  have h2 : 2 ≤ orderOf χ := by rw [hχ]; norm_num
  have h := gaussSum_pow_eq_prod_jacobiSum (χ := χ) (ψ := ψ) h2 hψ
  rw [hχ] at h
  simp only [Nat.reduceSub] at h
  have hprod : (∏ i ∈ Finset.Ico 1 2, jacobiSum χ (χ ^ i)) = jacobiSum χ χ := by
    simp
  rw [hprod] at h
  exact h

/-- The Stickelberger-type congruence behind Lemma 2.5: for a primitive `n`-th root `μ`
with `n > 2` and `n ∣ #F - 1`, `J(χ,ψ) = -1 + z·(μ-1)²` with `z ∈ ℤ[μ]`. -/
theorem jacobi_congruence {F R : Type*} [Field F] [Fintype F] [CommRing R] [IsDomain R] [Algebra ℤ R]
    {n : ℕ} (hn : 2 < n) {χ ψ : MulChar F R} {μ : R}
    (hχ : χ ^ n = 1) (hψ : ψ ^ n = 1) (hn' : n ∣ Fintype.card F - 1)
    (hμ : IsPrimitiveRoot μ n) :
    ∃ z : R, jacobiSum χ ψ = -1 + z * (μ - 1) ^ 2 := by
  obtain ⟨z, -, hz⟩ := exists_jacobiSum_eq_neg_one_add hn hχ hψ hn' hμ
  exact ⟨z, hz⟩

end PaperCS

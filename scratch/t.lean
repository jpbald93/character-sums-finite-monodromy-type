import Mathlib.NumberTheory.JacobiSum.Basic
open MulChar
example {F F' : Type*} [Field F] [Fintype F] [Field F']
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

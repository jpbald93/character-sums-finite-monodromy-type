/-
  Paper C: character sums of finite monodromy type.
  Definitions shared by the formalised arithmetic.
-/
import Mathlib

open Finset

namespace PaperCS

/-- Condition (C) of the paper: ‖k/m‖ < 1/d for every unit `k` modulo `m`,
i.e. `min k (m-k) * d < m` for every `1 ≤ k < m` coprime to `m`. -/
def condC (m d : ℕ) : Prop :=
  ∀ k ∈ Finset.Ico 1 m, Nat.Coprime k m → d * min k (m - k) < m

/-- The character sum `S(f) = Σ_x χ(f(x))` of a multiplicative character `χ`
and a polynomial `f` over a finite field. -/
noncomputable def charSum {F F' : Type*} [Field F] [Fintype F] [CommRing F']
    (χ : MulChar F F') (f : Polynomial F) : F' :=
  ∑ x : F, χ (f.eval x)

/-- The five pairs of condition (C), for `d ≥ 3` (Coxeter's list). -/
def goodPairs : Finset (ℕ × ℕ) :=
  {(4, 3), (6, 3), (6, 4), (6, 5), (10, 3)}

end PaperCS

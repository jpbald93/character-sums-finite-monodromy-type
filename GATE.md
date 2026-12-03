# Paper C — prior-art gate for the Lean layer (claim sheet, frozen 2026-12-03T20:10Z)

Gate for the **formalisation**, not for the paper: the paper-level verdicts are in `SCOUT.md`.
Order fixed by the `afm-prior-art-first` skill: claim sheet → gate → first `.lean` file → proofs →
paper. Every row is a declaration I intend to write.

Searches for this sheet: Mathlib at the pin `0df444a360` (on jack, `~/paperN/.lake/packages/mathlib`),
GitHub code search `language:Lean` (5 queries: `JacobiSum` 160, `GaussSum` 964, `character sum`
52 928, `ShephardTodd` **0**, `jacobi sum` 6 544), and the paper-level arXiv/zbMATH/hexagon pass in
`SCOUT.md` §0 for the mathematics.

## Claim sheet

| # | Claim as the Lean statement will read | Intended name | Structure it rests on | Verdict | Locator |
|---|---|---|---|---|---|
| G1 | For `m d : ℕ`, define `condC m d := ∀ k, 0 < k → k < m → k.Coprime m → d * min k (m - k) < m` (this is ‖k/m‖ < 1/d). Then for `3 ≤ d`, `condC m d ↔ (m,d) ∈ {(4,3),(6,3),(6,4),(6,5),(10,3)}`. | `condC`, `condC_iff` | `Nat`, `Nat.Coprime`, `Finset` | `NONE-FOUND` | — |
| G2 | For a finite field `F`, a nontrivial `χ : MulChar F F'` with `χ * χ ≠ 1` and `ringChar F' ≠ ringChar F`: `jacobiSum χ χ * jacobiSum χ⁻¹ χ⁻¹ = Fintype.card F`. | `jacobi_mul_inv` | `Mathlib.NumberTheory.JacobiSum.Basic` | `EXISTS-FULL` — `jacobiSum_mul_jacobiSum_inv` | Mathlib `NumberTheory/JacobiSum/Basic.lean:203` |
| G3 | `gaussSum χ ψ ^ n = χ (-1) * #F * ∏ i ∈ Ico 1 (n-1), jacobiSum χ (χ^i)` for `n = orderOf χ ≥ 2`, `ψ` primitive. Specialised at `n = 3`: `g(χ)³ = χ(-1) · #F · J(χ,χ)`. | `gauss_cubed` | same | `EXISTS-FULL` — `gaussSum_pow_eq_prod_jacobiSum` | `…/JacobiSum/Basic.lean:342` |
| G4 | `J(χ,ψ) = -1 + z·(μ-1)²` with `z ∈ ℤ[μ]`, `μ` a primitive `n`-th root, `n > 2`, `n ∣ #F - 1`. | `jacobi_congruence` | same | `EXISTS-FULL` — `exists_jacobiSum_eq_neg_one_add` | `…/JacobiSum/Basic.lean:289` |
| G5 | For Eisenstein integers `z = a + bω`, `N(z) = a² - ab + b²`: if `N(z) ≤ 4` then `N(z) ∈ {0,1,3,4}`. | `eisenstein_norm_le_four` | `ℤ[ω]` as `ℤ × ℤ` with the norm form | `NONE-FOUND` | — |
| G6 | The Löschian numbers `≤ 9` are exactly `{0,1,3,4,7,9}` (values of `a² - ab + b²` up to 9). | `loeschian_le_nine` | same | `NONE-FOUND` | — |
| G7 | Counting identities: with `N0,N1,N2,N4` the four counts of Theorem C, `N1 + 2*N2 + 4*N4 = q*(q-1)^2` and `N0 + N1 + N2 + N4 = q^2*(q-1)` hold as polynomial identities in the stated closed forms. | `counts_quartic` | `ℤ`, `ring` | `NONE-FOUND` | — |
| G8 | Theorem A (αᵢ/J ∈ μ∞), Theorems B–G as stated. | — | étale/crystalline cohomology, algebraic integers, ζ_m | `NONE-FOUND`, **not formalisable in this tree** | — |

## Decision

`GO`. G2–G4 are explicit **instance claims**: the Lean tree wraps Mathlib's Jacobi-sum theory and
names it as the paper's Prop. 3.4 / Lemma 3.5 algebra, with no first-ness claim. G1, G5–G7 are
written from scratch. G8 is out of scope and the statement sheet says so; the paper's verification
section states that no numbered theorem of the paper is fully formalised.

`prior_art_checked_at`: 2026-12-03T20:10Z. `formalization_started_at`: set on creation of the first
`.lean` file (later than the above).

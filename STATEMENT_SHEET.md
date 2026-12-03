# Paper C — statement sheet

One row per numbered statement of the paper. **full** = a Lean declaration states it as written;
**narrower** = a Lean declaration states a special case or a constituent piece; **none** = no Lean
counterpart. Nothing here is a claim of full formalisation.

| paper | statement | Lean declaration (pin `203fa75`) | status |
|---|---|---|---|
| Prop. 2.1 | Weil: degree d−1, \|α_i\| = √q | — | none |
| Lemma 2.2 | Euler trace formula | — | none |
| Lemma 2.3 | Stickelberger–Pellet φ(D) = (−1)^{d−r} | — | none |
| Prop. 2.4 | determinant formula det(f) = (−1)^{d−1}φ(D)χ(Res f′)g(χ)^d/g(χ^d) | `jacobi_mul_inv` gives the d = 2 case J·J⁻¹ = q; `gauss_cubed` gives g(χ)³ = χ(−1)qJ | narrower |
| Lemma 2.5 | reduction/valuation lemma | `jacobi_congruence`: J(χ,ψ) = −1 + z(μ−1)² | narrower (the congruence, not the valuation) |
| **Lemma 2.6** | the five-pair list: (C) ⟺ (m,d) ∈ {…} for d ≥ 3 | `condC_iff` | **full** (proved, not enumerated) |
| Theorem A | α_i/J ∈ μ∞ under (C) | — | none |
| Cor. 3.4 | β ∈ Z[ζ_m], counted values | — | none |
| Theorem B(i) | 3 \| a_f ⟹ S(f) = 0 | — | none |
| Theorem B(ii) | the phase rule | — | none |
| Cor. 4.5 | \|S\|²/q = #roots of ψ₃ | — | none (checked at 8820 cubics, §8.1) |
| Cor. 4.6 | the three multiplicities | `counts_sextic`, `second_moment_sextic` | narrower (the identities, not the derivation) |
| Lemma 4.2 | β ∈ {0} ∪ μ₆ ∪ 2μ₆ | `enorm_le_four` (the norm value set it uses) | narrower |
| Theorem C | quartic value set and counts | `counts_quartic`, `second_moment_quartic` | narrower (identities only) |
| Theorem D | order-10 value set | — | none |
| Prop. 4.11 | Löschian value sets | `enorm_le_nine` | narrower |
| Theorem E | monodromy groups | — | none |
| Lemma 5.6 | normalisers of the Burau models | — | none (exact computation, `normalizer.py`) |
| Theorem F | torsion identities | — | none |
| Lemma 6.3 | stable lattices and reductions | — | none (exact computation, `lattices.py` etc.) |
| Lemma 7.1 | Weil-pairing invariant | — | none |
| Prop. 7.2 | the rule | — | none |
| Prop. 7.5 | class masses via X(5) | — | none |
| Theorem G | the rule and the counts | `counts_decic`, `second_moment_decic` | narrower (identities only) |
| Prop. 7.6 | counts at p = 3 | `counts_at_three` (the linear system) | narrower |

Counts: 26 numbered statements; **1 full**, **9 narrower**, **16 none**. The definitions
`charSum` (S(f)) and `goodPairs` are recorded but not used by any theorem; `condC` is used by
`condC_iff`.

The lean file `scratch/BlindCompare.lean` (layer 13) proves `blind_list_proved`, the blind writer's
version of Lemma 2.6, and is not part of the library.

# Layer 13 — blind re-statement and comparison

**What was done.** The prose of §1.1 and §2.2 was extracted with no Lean code, no names and no
references to the development (`reviews/blind_prompt.txt`): the definition of condition (C), Lemma 2.6
(the list), and the Eisenstein-norm value statement. A model that wrote neither the proofs nor the
reviews — `deep-seek-v4-pro`, effort high — was asked to write Lean statements for exactly these three
items, with `sorry` bodies, and nothing else. It reported reading only the prose. Output:
`reviews/BLIND_raw.lean`, extracted to `reviews/BlindC.lean`; it type-checks against Mathlib at the pin
with only the two expected `sorry` warnings.

**What was compared.** The comparison file is `scratch/BlindCompare.lean`, committed as `5d0ca42` — the
library pin `203fa75` names the library bytes only, and the comparison is tooling. It restates the blind
writer's definitions verbatim and proves the bidirectional statement equivalence.

| pair | blind statement | real statement | R→B | B→R | difference |
|---|---|---|---|---|---|
| 1 | `blind_condC m d := ∀ k, 0<k → k<m → Coprime k m → ∃ z : ℤ, \|k/m − z\| < 1/d` | `PaperCS.condC m d := ∀ k ∈ Ico 1 m, Coprime k m → d * min k (m−k) < m` | proved | proved | **REAL, but benign**: the blind writer read “distance to the nearest integer” as “distance to *some* integer” (∃ z), the paper reads it as `min(k,m−k)/m`. For `0 < k < m` the two agree, and that is exactly what the equivalence proof establishes (`blind_condC_iff_condC`). The quantification domain also differs slightly: the paper restricts `k` to `Ico 1 m`, the blind version quantifies over all `k` with `0<k`, `k<m`; the two ranges coincide. |
| 2 | `blind_condC_iff : 3 ≤ m → 3 ≤ d → blind_condC m d ↔ (m,d) ∈ {(4,3),(6,3),(6,4),(6,5),(10,3)}` | `PaperCS.condC_iff` (same conclusion) | proved | proved | **NONE**: the blind statement, transported across the definition bridge, is *proved* here as `blind_list_proved`, using the paper's `condC_iff`. This is the layer-13 gate: a statement written from the prose alone, with the paper's proof attached, checks. |
| 3 | `blind_enorm a b := a^2 − a*b + b^2`; `≤ 4 → ∈ {0,1,3,4}` | `PaperCS.enorm`, `enorm_le_four` | `rfl` (definitionally equal) | `rfl` | **NONE**. |

**Result.** `lake env lean scratch/BlindCompare.lean` exits 0; the file contains no `sorry`, `admit`,
`native_decide` or `axiom`, and `#print axioms blind_list_proved` reports
`[propext, Classical.choice, Quot.sound]`. The blind writer's phase “distance to the nearest integer”
is faithfully represented by the paper's `min k (m−k)`; the one difference found is the explicit
integer quantifier, and it is closed by the equivalence proof.

**What layer 13 does not cover.** Theorems A–G have no Lean counterpart (no étale or crystalline
cohomology, no L-functions, no monodromy groups in Mathlib at the pin), so a blind re-statement of them
could only be compared on paper. That is recorded as a coverage limit in `VERIFICATION.md` and §8.3; the
paper makes no claim that layer 13 was passed for those statements.

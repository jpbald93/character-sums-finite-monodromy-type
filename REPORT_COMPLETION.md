# PaperC Lean development — completion receipt (2026-12-03; unchanged in v1.1.0)

Machine: jack `jackagent@100.72.132.55`, tree `~/paperCS` (package `PaperCS`, Lean 4.33.1,
Mathlib `0df444a360` at `~/paperN/.lake/packages/mathlib`).

Result: the arithmetic core listed in §8 of the paper, in Lean 4 with Mathlib, with no
`sorry`/`admit`/`native_decide` under `PaperCS/`.

- `lake build`: `Build completed successfully (8711 jobs).` (also on john, same toolchain and pin)
- `lake env lean checks/Axioms.lean`: all fifteen declarations on `[propext, Classical.choice, Quot.sound]`.
- modules: four files under `PaperCS/` plus the root `PaperCS.lean`, 297 lines, 4 definitions and
  24 lemmas and theorems (28 top-level declarations, none private); the fifteen listed below are the
  axiom-checked ones.

## sha256 of the tree at the pin `203fa75`

```
d9130ec4d3c9adff718260300699dabc74d7afd529e9aaf382da38fb7e0dc3ff  .gitignore
b4f795529f2d1f420fd194e39cb9b0660116ddb756b0ec002efa1bfddba8641a  PaperCS.lean
cc812594fd0ad2bc0c957ace9b09dca4a3db0ec44335fe192c5c98a3c8cd1c41  PaperCS/Defs.lean
ca8d980c0cec720a88e259176a4269c832aa695bb90a7d550ad8a0ade1d6ebda  PaperCS/Jacobi.lean
76c77455c524e2bd47a63aa68ef2974e6a84ae676a77322070868e816b8c8a3f  PaperCS/List.lean
10f6746afea0a6eedbd3cf71bf9c60901da43e4139375f2de169c749d806c3ae  PaperCS/Norms.lean
761fbc3bf4a6145c851f125cf7c378fe26e0a2bc1f61c40bea735ca914bd4984  checks/Axioms.lean
5931b44bae4272720bd084461047cc4b2ea7adc1cdd00ba79f2694161b15069b  lake-manifest.json
9d7583350e3b57779d322372d83ae2b448a28ec9e1b93aadff983aca1798687c  lakefile.toml
3aac669c7a910ec2389f4e4f921b605adf6ebf2d1e0c9b9cd0be4d33f3f5db71  lean-toolchain
9ec61699ec0b955a1b22fbb3809a514db132a6d91849508a0b6bfac7f155413f  scratch/t.lean
```

The later commits of this repository add the paper, the verification record, the computational instruments
and the review reports; they do not change any file above except by adding the layer-11 name check
(`checks/namecheck.py`), the layer-13 certificate (`scratch/BlindCompare.lean`), the battery tooling
(`gate.sh`, `tests/tamper.sh`) and the tamper-format fix. `git ls-files -s 203fa75` reproduces these bytes.

## Axiom print

```
'PaperCS.condC_iff'             depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.condC_four_three'      depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.condC_ten_three'       depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.jacobi_mul_inv'        depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.gauss_cubed'           depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.jacobi_congruence'     depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.enorm_le_four'         depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.enorm_le_nine'         depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.counts_sextic'         depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.second_moment_sextic'  depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.counts_quartic'        depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.second_moment_quartic' depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.counts_decic'          depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.second_moment_decic'   depends on axioms: [propext, Classical.choice, Quot.sound]
'PaperCS.counts_at_three'       depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Battery (2026-12-03, layers 1–9, after the hand-back)

- gate: PASS (15 declarations, standard axioms only); tree sha unchanged by the tamper pass.
- tamper: 6/6 planted defects rejected.
- conclusion mutations: 97/99 rejected; the two survivors are true→true statement swaps
  (`condC 6 3` → `condC 6 4`, `condC 6 4` → `condC 6 5`), both caught downstream by `condC_iff`.
- contradiction probe: 0 contradictory; hypothesis ablation: 22 needed, 0 unused;
  linter: 0 warnings; bridge inventory: 1 notion (`enorm`), bridge definitional.
- layers 8 and 8b are 0/0 by design: `--fast` skips the model pass.

The full report is `BATTERY_2026-12-03.md`, and Gate 3b of `VERIFICATION.md` records the commands.

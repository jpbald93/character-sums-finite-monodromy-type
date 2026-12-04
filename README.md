# Character sums of finite monodromy type

Lean 4 / Mathlib development, computational checks and verification record accompanying the paper
`paperc.pdf` (LaTeX source `paperc.tex`, markdown source `PAPER.md`).

**v1.1.0 (2026-12-04).** Updates the priority attribution for the geometric monodromy groups to
Katz–Tiep (2025), whose Theorem 7.2 already determines the quartic and quintic cases, and corrects the
declaration count in §8.2. No Lean file, statement, proof, computation or table changed; see
`CHANGE_LOG.md` items 18–22.

The paper studies the character sum S(f) = Σ_x χ(f(x)) for a multiplicative character χ of order m and a
monic squarefree f of degree d, m ∤ d: every Frobenius eigenvalue is the Jacobi sum J(χ, χ) times a root of
unity whenever ‖k/m‖ < 1/d for all k coprime to m, for every q ≡ 1 (mod m); the condition admits exactly
five pairs (m, d), Coxeter's list; and for those pairs the geometric monodromy group is known for every
prime p ∤ m — Katz and Tiep (2025) determine the quartic and quintic cases (G25, G32) and, at p = 3,
(4,3) and (10,3), and the paper settles the three cubic cases for p > 3 (G8, G4 or G5, G16). The
reductions modulo 1 − ζ₃ and 1 − ζ₅ turn |S(f)|²/q into
arithmetic invariants of y² = f(x) — 3-isogenies for cubics, 3-division points for quartics, a degree-4
character of Sp₄(F₃) for quintics — and the order-10 case is settled by a Weil-pairing invariant.

What is formalised in Lean is the arithmetic skeleton: the five-pair classification of condition (C) in
full (`condC_iff`), Mathlib's Jacobi-sum identities restated at the paper's level as explicit instance
claims, the Eisenstein-norm value sets, and the six counting identities behind the value sets and second
moments. The tree is 297 lines in 4 modules: 4 definitions (`condC`, `charSum`, `goodPairs`, `enorm`)
and 24 lemmas and theorems — 28 top-level declarations, none private; the fifteen the paper quotes are
the ones `gate.sh` axiom-checks. There is no `sorry`, `admit` or
`native_decide` under `PaperCS/`, and all fifteen axiom-checked declarations depend only on
`[propext, Classical.choice, Quot.sound]`. **No numbered theorem of the paper is formalised in full**:
`STATEMENT_SHEET.md` records 1 full, 9 narrower and 16 none of the 26 numbered statements, and §8.4 of the
paper states what the verification does not support. The cohomology, the L-functions and the monodromy
groups have no Lean counterpart.

## Layout

| path | what it is |
|---|---|
| `PaperCS/` | the development: four modules (`Defs`, `Jacobi`, `List`, `Norms`), 293 lines, 4 definitions and 24 lemmas and theorems |
| `PaperCS.lean` | the default build target (4 lines) |
| `checks/Axioms.lean` | the axiom print for all 15 declarations |
| `gate.sh` | builds, prints the axioms, requires the three standard ones, and rejects `sorry`/`admit`/`native_decide` |
| `tests/tamper.sh` | the six planted defects of the tamper battery, each of which must be rejected |
| `checks/namecheck.py` | the layer-11 name check: every Lean identifier named in the paper exists at the pin |
| `checks/independent_smallq.py` | from-scratch re-implementation of §8.1: exhaustive censuses at m = 6 (q = 7, 13, 19), m = 4 (q = 5, 13), m = 10 (q = 11) — value sets, multiplicities, second moments and \|S\|²/q against the 3-division polynomial |
| `reviews/` | the three-model referee reports of 2026-12-03, the re-review of 2026-12-03, the blind re-formalisation (`BLIND_raw.lean`, `BlindC.lean`, `BlindCompare.lean`) and the raw logs |
| `PIN.md` | toolchain, Mathlib revision, job count, axiom line, pin |
| `REPORT_COMPLETION.md` | completion receipt with the SHA-256 of every Lean source file at the pin |
| `SCOUT.md` | the prior-art record of 2026-12-03, run before any Lean work |
| `GATE.md` | the prior-art gate for the Lean layer |
| `STATEMENT_SHEET.md` | a formalisability verdict per numbered statement |
| `LAYER13_COMPARISON.md` | the blind re-formalisation at the Lean scope, with the definition bridge proved |
| `REVIEW_TRIAGE.md` | the 22 findings of round 1 and 10 of round 2, every disposition |
| `CHANGE_LOG.md` | what changed between the working notes and the final text |
| `VERIFICATION.md` | the full verification record: every gate, its command and its observed output |
| `BATTERY_2026-12-03.md`, `.log` | the repo-level battery report (layers 1–9) |
| `paperc.pdf`, `paperc.tex` | the paper |

## Build and check

Requires [elan](https://github.com/leanprover/elan) with `leanprover/lean4:v4.33.1`, and a Mathlib
checkout at `0df444a360` (see `PIN.md` for the git pin to use in `lakefile.toml`).

```
lake build      # -> Build completed successfully (8711 jobs).
bash gate.sh    # -> PASS (15 declarations, standard axioms only)
bash tests/tamper.sh
```

The job count is from the machine the development ran on, with Mathlib at the pin above. `gate.sh` prints
the axiom line for every declaration and refuses anything that is not
`[propext, Classical.choice, Quot.sound]`.

## Checks

`python3 checks/independent_smallq.py` reproduces the exhaustive censuses of §8.1 with pure Python and
shares no code with the author's support archive; the log beside it is the run recorded in
`VERIFICATION.md`. `python3 checks/namecheck.py` re-runs the layer-11 name check (12 cited names, 0
missing). The battery report records, at the same pin: the tamper pass 6/6 rejected, 97/99 mutants
rejected (the two survivors are true→true statement swaps caught downstream by `condC_iff`), 22 needed / 0
unused hypotheses, 0 linter warnings, and the bridge inventory.

## What is not here

No numbered theorem of the paper is formalised in full and no classification beyond the five-pair list is
claimed; the analytic core — Weil bounds, the crystalline argument, the L-functions, the monodromy groups
and the X(5) counting — is not formalised, and §8.4 says so. The submitted censuses are at the fields
listed, not general statements. The paper is licensed CC BY 4.0; the Lean code is Apache 2.0, as stated in
the paper's title footnote.

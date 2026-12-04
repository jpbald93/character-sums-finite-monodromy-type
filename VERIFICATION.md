# Paper C — verification record

Paper: *Character sums of finite monodromy type: sextic characters of cubic, quartic and quintic
polynomials*, final version 2026-12-04 (2026-12-03, revised for the Katz–Tiep priority correction of
Gate 8).
Lean pin: `203fa75` (Lean 4.33.1, Mathlib `0df444a360`).
PDF: `paperc.pdf`, 24 pages, sha256 `3657cfb4918191978bd0c5b6fef139e5e1a4698b38b79afb1c1505c798913dd4` (rebuilt
2026-12-04 for Gate 8 and again for the §8.2 declaration-count correction of Gate 9; the earlier
2026-12-04 build was `7589aee8…`, and the 2026-12-03 builds `aca2e9e9…`, 23 pp, and `8b60ce97…`).

Every gate below records what was run, where, and the observed output. Nothing is claimed that was not
run on this machine or on jack/john as stated.

---

## Gate 0 — novelty (before Lean and before framing)

Artifact `SCOUT.md` (protocol `AFM/NOVELTY_SCOUT_PROTOCOL.md`, skill `afm-novelty-scout`). 28 logged
checks: 21 arXiv metadata queries, 8 zbMATH Open queries (reviews read where present), 6 hexagonmath.org
searches, GitHub `language:Lean` code search, Mathlib at the pin.

Verdict **GO**, with four framing constraints: the five-pair list is `EXISTS-FULL` (Coxeter 1957,
Funar–Kohno 2014); the complex monodromy groups are classical (Shephard–Todd, Sasaki, Cohen–Wolfart,
Beukers–Heckman, Deligne–Mostow); the X(5) class-count method is `EXISTS-PARTIAL` (Castryck–Hubrechts
lineage); and the quartic and quintic geometric monodromy groups are `EXISTS-FULL` — Katz–Tiep 2025,
Theorem 7.2, added by the Gate 8 re-check of 2026-12-04, which also narrowed the paper's monodromy claim
to the three cubic cases at $p > 3$. Theorem A is `EXISTS-PARTIAL` — new as a uniform statement, classical in mechanism. No Lean
file existed before the gate (`GATE.md`, `formalization_started_at` after `prior_art_checked_at`).

## Gate 1 — three-model review of the working notes

| model | invocation | output | verdict |
|---|---|---|---|
| Astra `gpt-6.2-astra`, effort high | `AFM/tools/dispatch.py`, stream, 24 000 tokens | `reviews/REVIEW_ASTRA_raw.md`, 21 543 chars, 375 s | one BLOCKER, 13 further findings |
| Opus `claude-opus-5-5`, effort low | same, 24 000 tokens | `reviews/REVIEW_OPUS_raw.md`, 7 894 chars | no blocker; agrees on the BLOCKER |
| Neon `gemini-4-neon`, thinking LOW | `AFM/tools/neon_dispatch.py`, 60 000 tokens | `reviews/REVIEW_NEON_raw.md`, 3 838 chars | one MAJOR (same conjugate), otherwise clean |

Opus at effort high and medium returned 24 000 reasoning tokens and no text twice; the effort-low report
is what is kept. Triage: `REVIEW_TRIAGE.md`, 22 findings, 21 applied and 1 partly (the G4/G5 question,
left open).

## Gate 2 — house format

```
$ python3 .claude/skills/afm-paper-format/scripts/check_paper_format.py AFM/PaperCS/PAPER.md \
      --pdf AFM/PaperCS/paperc.pdf
ok   title block: final
ok   no version token
ok   abstract 297 words
ok   11 numbered sections, numbering contiguous
ok   32 references
ok   AI statement: canonical sentences present in order
ok   pdf 24 pages
WARN title does not say what kind of result it is ("... in Lean 4" / "A formal proof of ...")
0 failure(s), 1 warning(s)
```

The warning is accepted deliberately: the Lean content is the arithmetic of §2.2, §4.1, §4.4 and §7.3,
and a title claiming a Lean formalisation of the theorems would misrepresent the paper. `xelatex` was run
twice with `-halt-on-error`: exit 0, 0 `Missing character`, 0 `Undefined control sequence`, 0 `LaTeX
Error`. Page 1 and page 8 were rendered (`pdftoppm -r 80`) and inspected.

One deviation from the 8–18 page target: 24 pages. The paper is dense with numbered statements and
proofs; no material was cut beyond the working notes' status section and two census tables.

## Gate 3 — Lean

Hosts: jack (`jackagent@100.72.132.55`, gmktec, 32 cores) and john (`joshs-mac-mini`, 27.0). Both were
checked before dispatch and both were up.

```
jack$  cd ~/paperCS && lake build
✔ [8711/8711] Build completed successfully (8711 jobs).

john$  cd ~/paperCS && lake build          # clean copy, Mathlib path repointed to
                                           # /Users/john/paperN/.lake/packages/mathlib
✔ [8711/8711] Build completed successfully (8711 jobs).
```

Tree: `PaperCS.lean` (4 lines), `PaperCS/Defs.lean` 26, `PaperCS/List.lean` 146,
`PaperCS/Jacobi.lean` 44, `PaperCS/Norms.lean` 77 — 297 lines, 4 definitions and 24 lemmas and
theorems, fifteen of them axiom-checked below. `grep -rn "sorry\|admit\|native_decide\|axiom " PaperCS/` → 0.

Axioms (`lake env lean checks/Axioms.lean`), all fifteen declarations, on both machines:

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

**Pin.** `git init` in `~/paperCS`, one commit `203fa75`; the local `lean/` is the same tree (the
deposit carries it without `.lake` or `.git`).

**Who wrote it.** The modules were written in this session, with compile-error iteration against the
kernel. No proof-search dispatch was used: the work is arithmetic glue (the three counterexample families,
a bounded value-set check, polynomial identities), not a search problem. This is recorded so the
provenance is not mistaken for a model-driven run.

## Gate 3b — battery layers 1–9 (2026-12-03, after the hand-back)

The paper's §8.3 covers layers 10–15. The repository-level battery (layers 1, 2, 4–9) had **not** been run
when the paper was handed back; it was run after Josh asked for every layer to be complete. The library is
untouched: its bytes are still the pin `203fa75`. Two tooling commits follow it — `5d0ca42` (`gate.sh`,
`tests/tamper.sh`, `checks/namecheck.py`, `scratch/BlindCompare.lean`) and `d4e3fcc` (the report line
format the verdict parses) — and they add no library file.

Command: `bash ~/leancheck/runall.sh paperCS --fast` on jack. Report:
`~/leancheck/reports/paperCS_20261203_212838.md` (log beside it).

| layer | check | result |
|---|---|---|
| 1 | `gate.sh` — build, axiom print of all 15 declarations, forbidden-construct scan | **PASS (15 declarations, standard axioms only)** |
| 2 | `tests/tamper.sh` — six planted defects | **6/6 rejected** (control copy passes first; real tree sha256 unchanged) |
| 4 | conclusion mutations | **97/99 rejected** (all by error, none by timeout); 2 SURVIVED, both classified below |
| 5 | contradiction probe | 0 contradictory; 12 probed ok; 12 hypothesis-free |
| 6 | hypothesis ablation | 22 jobs: **22 NEEDED, 0 UNUSED**, 0 skipped, 0 timeout, bad controls 0 |
| 7 | unused-variable linter | 0 warnings in 3 library files; 0 warnings in 3 scratch files |
| 8 | satisfiability | 0/0 certified, 0 unresolved (`--fast` skips the model pass; nothing is claimed) |
| 9 | definition-bridge inventory | 1 notion, 0 with bridge, 1 NO-BRIDGE — `enorm`, see below |

**The six planted defects (layer 2).** weakening `condC` (`<` → `≤`), deleting `(10, 3)` from `goodPairs`,
replacing the proof of `enorm_le_nine` by `sorry`, adding a spurious axiom used by `counts_sextic`,
deleting the hypothesis of `enorm_le_four`, and changing the right-hand side of `second_moment_sextic`.
The first, second, fifth and sixth break the build in the consuming module; the third and fourth leave the
tree building and are caught by `gate.sh` at the axiom print (`sorryAx` / `PaperCS.cheat`).

**The two surviving mutants (layer 4).** Both replace one true statement by another true one, so their own
proofs compile: `condC_six_three` → `condC 6 4` and `condC_six_four` → `condC 6 5`. Both are caught by the
consumer — `condC_iff` needs `condC 6 3` and `condC 6 4` respectively, and the build fails at List.lean
lines 141–142. They are not coverage holes for the paper's statements; they are the expected behaviour of
"true → true" mutations on atomic claims. Four declarations produced no mutants at all (`condC_iff`,
`not_condC_odd`, `not_condC_four`, `not_condC_two`) and are listed for a manual look.

**Layer 9 and the prose.** The inventory flags `enorm` as having no bridge lemma, and §8.3 as first
written said "there are no other local definitions", which was wrong: `enorm a b = a² − ab + b²` is a local
definition and it is exactly the Eisenstein norm of §4.1, so its bridge is definitional. §8.3 now names it.
No Lean file changed. This is the one text correction this gate produced.

**Layer 11 is now machine-checked.** `checks/namecheck.py` extracts every Lean identifier the paper names
in backticks and resolves it against the pinned tree and Mathlib: 12 names, 0 missing
(`checks/namecheck.log`), each with the file and line it resolves to.

**What layers 1–9 do not establish.** They test the kernel's acceptance, the tree's sensitivity to planted
defects and mutations, hypothesis use, lint and the definition inventory. None of them shows that a
formal statement means what the prose says; that remains the layer 10–15 job, with the coverage limits
listed at the end of this file.

## Gate 4 — computational re-checks (from scratch)

`checks/independent_smallq.py`: pure Python, own finite-field arithmetic, own character tables, exact
root-of-unity exponents evaluated in C. Shares no code with `paperC_support.zip`. Log:
`checks/independent_smallq.log`.

```
[Thm B] m=6 q=7:   squarefree=294  {0: 84, 1: 196, 4: 14}    second moment 252  = q(q-1)^2  OK
                   |S|^2/q vs #roots(psi_3): mismatches = 0
[Thm B] m=6 q=13:  squarefree=2028 {0: 546, 1: 1352, 4: 130} second moment 1872 = q(q-1)^2  OK
                   |S|^2/q vs #roots(psi_3): mismatches = 0
[Thm B] m=6 q=19:  squarefree=6498 {0: 1710, 1: 4332, 4: 456} second moment 6156 = q(q-1)^2 OK
                   |S|^2/q vs #roots(psi_3): mismatches = 0
[Thm C] m=4 q=5:   100 cubics {0: 40, 1: 40, 2: 20}
[Thm C] m=4 q=13:  2028 cubics {0: 780, 1: 728, 2: 468, 4: 52}
[Thm G] m=10 q=11: 1210 cubics {0: 330, φ_g^{-2}: 220, 1: 440, φ_g^2: 220}
```

Every count matches the closed form (Corollary 4.6, Theorem C, Theorem G) and every second moment
matches q(q−1)². Corollary 4.5 (the 3-division polynomial count) was verified at all 8820 cubics of the
three sextic rows, with no mismatch.

Not re-run: the large censuses (352 870 cubics at q = 71; 27 705 630 quintics at q = 31), the genus-2
and 5-torsion scripts of the support archive, and the lattice/normaliser enumerations. These are named
in §8.5 as computer-verified inputs a reader must re-run to audit.

## Gate 5 — layers 10–15

- **10 Definition bridges.** `charSum` = S(f) with `f.eval`; `condC` uses `min k (m−k)` for the distance,
  bridged in `condC_iff`; `goodPairs` = the five-element list; `enorm a b = a² − ab + b²` is the
  Eisenstein norm of §4.1 and its bridge is definitional (named in §8.3 after Gate 3b found it). No other
  local definition. `charSum` is unused by theorems — recorded in `STATEMENT_SHEET.md`.
- **11 Name/line anchors.** Every Lean name in the paper exists at the pin; the paper cites no line
  numbers. `git status --porcelain` in `~/paperCS` is empty at the pin.
- **12 Prose versus code.** Gate 1 and Gate 6 reports, triaged in `REVIEW_TRIAGE.md`.
- **13 Blind re-statement.** `LAYER13_COMPARISON.md`: a model that wrote neither the proofs nor the
  reviews restated the prose of §1.1 and §2.2 (`reviews/BlindC.lean`, type-checks with `sorry`), and the
  equivalence with the paper's definitions is **proved** in `scratch/BlindCompare.lean`, committed as
  `5d0ca42` (the library pin `203fa75` names the library bytes only) (`blind_condC_iff_condC`,
  `blind_list_proved`; exit 0, no `sorry`, three standard axioms). One real
  difference found and closed: the blind writer's “distance to some integer” versus `min(k,m−k)`.
- **14 Restatement audit.** Recorded in the same file, pair by pair, with the difference classified
  REAL/benign. The cohomological theorems have no Lean counterpart and are explicitly outside layer 13.
- **15 Prior-art claims.** Each novelty sentence of §9 was checked against `SCOUT.md`; the three
  non-novel claims are marked as such.

## Gate 6 — re-review of the finished paper

Two passes: Astra, which had seen its own round-1 report, and a fresh model that had not.

**Astra (`reviews/REVIEW_FINAL_ASTRA.md`, 12 811 chars, 201 s).** It checked all 15 of its earlier
findings: 11 fully addressed, 4 partly (the G4/G5 question, the abstract's p ≠ 3, the n = 1,2 boundary in
Theorem D, the “exhaustive” wording). It then found nine new issues, seven of them real errors introduced
or exposed by the rewrite:

1. Corollary 5.8's G16 row printed φ_g² with frequency 1/15 (row sums to 13/15); correct value 1/5. **Fixed.**
2. Corollary 4.5's resolvent cubic had coefficient 34/3; the correct coefficient is 4/3, and then
   θ = z + 2A/3 gives z³ = −16D/27 exactly. **Fixed** (checked symbolically and numerically here).
3. Proposition 7.6 attributed rationality to the terms rather than the total, and said the counts at 0
   and 1 come from the congruences; they come from Theorem D + Lemma 7.4 + Proposition 7.5. **Fixed.**
4. “The pointwise identification fails at p = 3” overstated what is proved. **Fixed** (“is not proved by
   this argument”).
5. §1.2 attributed g(χ)³ = χ(−1)qJ to a general character; it holds for characters of order 3. **Fixed**,
   with the hypotheses of all three Lean statements now printed.
6. Theorem 3.2 wrote an embedding ι : Q → K₀ and then applied it to α_i. **Fixed** (embedding of the
   coefficient field into Q̄_p).
7. Lemma 4.4 referred to computations “in the proof of Proposition 2.4”, which the rewrite had dropped.
   **Fixed**: condensed proofs of Propositions 2.4 and 2.5 restored.
8. The census labels in §8.1 were wrong (352 870 is the number of cubics at q = 71, not a field size;
   27 705 630 is the number of quintics at q = 31). **Fixed.**
9. Smaller notation: φ defined as χ^{m/2} for odd m; w^{c²} vs c²w; the (u,t) group acting on models;
   G4/G5 in Remark 4.7; the trigonal “character summand”. **All fixed.**

The one finding not closed is the G4/G5 alternative for (6,3): the paper states the exception and says
the value sets and frequencies do not depend on it; it does not settle which group occurs. Astra's
suggested route (abelianisation of G5) is recorded as the way to settle it but is not proved here.

**Fresh pass (`reviews/REVIEW_FINAL_FRESH.md`, Opus at low effort, 2 507 chars, 77 s).** It re-derived
Lemmas 4.1–4.4, Theorem B, Corollaries 4.5–4.6, Theorem C and Proposition 7.6 from the rewritten text and
found one real error: the depressed resolvent in Corollary 4.5 had the sign of the middle expression wrong
(“−(16/27)(4A³+27B²)” where z³ = +(16/27)(4A³+27B²) = −16D/27). **Fixed**, and this is the same display
Astra flagged; the two passes agree on it. Everything else checked out.

Coverage of the fresh pass: the four rewritten sections (§1.2, §4.1–4.2, §7.4), not the whole paper.
Two attempts at a *model that had never seen the paper*, `deep-seek-v4-pro` and `kimi-k3`, produced no
text — deep-seek spent the whole completion budget on reasoning (three attempts), kimi ran past 20 minutes
and was stopped. The pass reported here is by a model that had seen the working notes but neither the
round-1 reports nor the rewritten sections; this is recorded as a limitation, not as a fully fresh pass.

## Gate 7 — deposit

`Paper C deposit.zip` contains the paper, `PAPER.md` and `paperc.tex`, `SCOUT.md`, `GATE.md`,
`REVIEW_TRIAGE.md`, `LAYER13_COMPARISON.md`, `STATEMENT_SHEET.md`, this file, `CHANGE_LOG.md`, the Lean
tree at the pin, `checks/`, the review reports and prompts, `build_paperc.py`, and
`paperC_support.zip`. `SHA256SUMS` covers every file and was verified from a fresh unpack of the zip:
`sha256sum -c SHA256SUMS` → all OK (recorded at the end of this file after the build).

## Gate 6b — the hand check

Josh confirmed on 2026-12-03, in this task's conversation, that he had checked the paper's numbered
statements by hand. §7 therefore carries the canonical hand-check sentence; the paper built before the
answer did not. This is recorded because the AFM standard treats the sentence as a factual claim.

## What this record does not establish

No numbered theorem is formalised in full (1 full, 9 narrower, 16 none — `STATEMENT_SHEET.md`). The
cohomological inputs are used as standard results, not checked. The finite-group lemmas are exact
enumerations whose scripts are in the support archive but were not re-run here. The large censuses are not
re-run. The pointwise rule of Theorem G is tested on 340 samples, not proved for every f. Layer 13 covers
only the formalisable arithmetic core, not Theorems A–G.

## Gate 8 — literature re-check: Katz–Tiep 2025 (2026-12-04)

Trigger: Josh's message of 2026-12-04 citing Katz–Tiep, J. Algebra 684 (2025). The 2026-12-03 scout had
recorded only the Katz–Tiep book (check 18) and had not seen this paper.

What was run: the published PDF (`web.math.princeton.edu/~nmk/kt34_pub.pdf`, 36 pp, the Elsevier
typeset article) was downloaded and read; the theorem numbers and statements below are from that PDF.

| check | result |
|---|---|
| the five pairs | their Theorem 5.2 lists exactly (4,3), (6,3), (6,4), (6,5), (10,3), with $p \nmid m$ — the same list |
| quartic and quintic groups | their Theorem 7.2: ST32 = C₃ × Sp₄(3) for (6,5); (E₃⋊Q₈)·3, order 648, for (6,4) — the groups called G32 and G25 here |
| cubic cases | (4,3) and (10,3) at $p = 3$: ST8 and ST16; (6,3) and (10,3) otherwise partial (Q₈ normal, |G| ≤ 240 for (10,3)) |
| overlap | agrees with Theorem 5.7 and Corollary 5.8 wherever both determine the group |
| completeness | with [Katz–Tiep 2025], the five groups are determined for every $p \nmid m$: their theorem covers $p = 3$ for (4,3) and (10,3) and all $p$ for (6,4), (6,5); Theorem 5.7 covers the cubic cases for $p > 3$ |

The paper was edited to cite it and to state the priority split: the abstract, §1.1, §5 (Remark 5.10), §9
and §10. No computation in the paper changed; the lean tree, the censuses and the counts are untouched.

## Gate 9 — declaration-count correction and the v1.1.0 rebuild (2026-12-04)

Trigger: releasing v1.1.0. The repository README had flagged since v1.0.0 that §8.2 counts "15
declarations (3 definitions and 12 theorems)" while the tree holds more. The tree was counted directly at
the pin, on the checkout that is in the repository:

```
$ grep -rEc "^(private )?(def|theorem|lemma) " PaperCS/*.lean PaperCS.lean
PaperCS/Defs.lean:2  PaperCS/Jacobi.lean:3  PaperCS/List.lean:12  PaperCS/Norms.lean:10  PaperCS.lean:0
$ grep -rn "private" PaperCS/                      # no output: no private declarations
```

So there are 4 definitions (`charSum`, `condC`, `goodPairs`, `enorm`) and 24 lemmas and theorems, 28
top-level declarations in all. Fifteen of them are the ones `checks/Axioms.lean` axiom-checks
individually and §8.2 quotes. §8.2, `README.md`, `PIN.md` and `REPORT_COMPLETION.md` now say this; no
Lean file, statement, proof or axiom print changed (the tree is still `203fa75`).

Rebuild and re-check:

```
$ python3 build_paperc.py && xelatex -halt-on-error paperc.tex (twice)
$ pdfinfo paperc.pdf | grep Pages        -> Pages: 24
$ grep -c "Missing character\|Undefined control sequence\|LaTeX Error" paperc.log   -> 0
$ python3 .claude/skills/afm-paper-format/scripts/check_paper_format.py AFM/PaperCS/PAPER.md --pdf AFM/PaperCS/paperc.pdf
ok   title block: final
ok   no version token
ok   abstract 297 words
ok   11 numbered sections, numbering contiguous
ok   32 references
ok   AI statement: canonical sentences present in order
ok   pdf 24 pages
WARN title does not say what kind of result it is ("... in Lean 4" / "A formal proof of ...")
0 failure(s), 1 warning(s)
```

The warning stays accepted for the reason given under Gate 2. New PDF sha256
`3657cfb4918191978bd0c5b6fef139e5e1a4698b38b79afb1c1505c798913dd4`.

# Paper C — change log (working notes v3 → final, 2026-12-03)

## Framing and format

1. Title block: “working notes”, “draft prepared for Josh (Cybeats Innovation)” and the version token
   are gone. Title, author block (independent researcher, ORCID, licence) and date only.
2. The notes are restructured into the house spine: 1 Introduction (1.1 the theorem, 1.2 what is
   formalised, 1.3 what is not), 2 Setup and statements, 3 How the proof goes, 4 The five cases,
   5 Monodromy, 6 Torsion, 7 Order 10, 8 Verification, 9 Prior art, 10 What is not claimed,
   11 Acknowledgements and use of AI, References.
3. “Status, things to check, next steps” is deleted; the open questions are folded into §10 and the
   verification limits into §8.5. The numerical tables are compressed to the three censuses that were
   re-run and the closed forms.
4. Section 9 (prior art) is new, with the search record behind it (`SCOUT.md`).

## Mathematical corrections

5. **Theorem B(ii) and Lemma 4.1 (blocker).** The phase is the cube root different from ψ(2) and
   **ψ̄(D)**, and det(f)/J² = ψ(2)ψ̄(D); the notes printed ψ(D). Found by all three reviewers; the
   proof in the notes already had the conjugate. Regression example: q = 31, f = x³+3.
6. **Abstract.** Reduction is modulo 1−ζ₃, resp. 1−ζ₅ — not “1−ζ_m”, which is a unit for m = 6, 10.
   The order-10 statement now carries a_f ≡ 2ε (mod 5), p ≠ 3. The last sentence distinguishes
   exhaustive censuses, exact group enumerations and sampled tests.
7. **Theorem G counts for every q ≡ 1 (mod 10).** New Proposition 7.6 derives the counts at p = 3 from
   Theorem D, the second moment and the equality of the two irrational multiplicities; the notes had
   left them as an open case with numerical evidence.
8. **Proof of Theorem F (m = 10) and of Theorem G.** The claim λ ∈ O^× ∩ μ_∞ = μ₁₀ is false at ℓ = 5
   (Q₅(ζ₅) contains μ₄). Replaced by the determinant argument: both Frob and ḡ have determinant 1 on
   E_f[5], so ā² = 1 and Frob = ±ḡ.
9. **Lemma 6.2(b).** The class e is the image of 1_{∞₊} (not the difference 1_{∞₊} − 1_{∞₋}), and the
   torsor is one of geometric points; negation identifies the two opposite torsors.
10. **Proposition 7.2.** The Tate uniformisation is used over the completion of the strict
    henselisation, and only its finite tame 5-torsion is needed.
11. **Truthful scoping.** The supersingular sentence is restricted to the five cases (it fails for
    d = 2); “the slopes vary with f” is weakened to “the two bounds need not coincide”; the complex
    isogeny statement is over Q̄, not Q; the Funar–Kohno enumeration is removed (only Coxeter's list is
    cited); Katz's criterion is cited in its semisimple form; the converse in the normaliser lemma is
    deleted; the S₄-outer exclusion for G4 and the G32 moment checks are stated; the mod-2 remark no
    longer asserts a 2-torsion identification.
12. **G4/G5.** Theorem E still allows both for (6,3); Corollary 5.8 states that the value sets and
    limiting frequencies do not depend on the choice, and §10 keeps the question open.

## Formalisation and verification added

13. Lean 4 tree (`PaperCS/`, pin `203fa75`): condition (C) and the five-pair classification proved in
    full; the Jacobi-sum identities as instance claims; the Eisenstein-norm and Löschian value sets; the
    six counting identities. 297 lines, 15 declarations, three standard axioms.
14. New §8: the from-scratch re-run of the small-q censuses, the Lean gate table, layers 10–15, the
    review round, and the explicit coverage limits.
15. `paperC_support.zip` is carried unchanged as the archive of the author's scripts; the paper names
    which of them a reader must re-run to audit the computer-verified lemmas.

## After the hand-back (2026-12-03, Josh: "make sure the layers are all done")

16. **Battery layers 1–9 run** on the same pin (`VERIFICATION.md` Gate 3b): gate PASS (15 declarations,
    standard axioms), tamper 6/6 rejected, mutations 97/99 with the two survivors classified, ablation
    22/22 needed and 0 unused, linter 0/0, bridge inventory 1 notion. The tree is unchanged; a tooling
    commit `5d0ca42` adds `gate.sh`, `tests/tamper.sh`, `checks/namecheck.py` and the layer-13 certificate.
17. **§8.3 corrected.** The layer-10 paragraph said "there are no other local definitions"; `enorm` is
    one, and it is the Eisenstein norm of §4.1, so its bridge is definitional. The sentence now names it.
    PDF rebuilt (23 pp, sha `aca2e9e9…`); format checker 0 failures, 1 accepted title warning.

## Katz–Tiep 2025: priority correction (2026-12-04, Josh: "Can you update paper C")

18. **Missed reference added.** N. M. Katz, P. H. Tiep, *Multiplicative character sums and Kloosterman
    sheaves*, J. Algebra 684 (2025) 738–772. The scout had recorded only their book, not this paper; the
    published PDF was read in full (36 pp) and its theorems are cited by number. `SCOUT.md` §6 records the
    miss and why it happened.
19. **Theorem E rescoped.** Their Theorem 7.2 already determines the geometric monodromy group for (6,4)
    (order 648, G25 here) and (6,5) (ST32 = G32 here), and at p = 3 gives ST8 for (4,3) and ST16 for
    (10,3). The paper now says so in §1.1, in the new Remark 5.10, in §9 and in §10, and claims only the
    three cubic cases at p > 3. With their theorem this determines the group in all five cases for every
    p ∤ m; §10's list of "open" p = 3 / p = 5 cases was corrected accordingly.
20. **Abstract and §9.** The abstract's "we identify the geometric monodromy group: G8, G4, G25, G32,
    G16" became the completion statement; §9's novelty bullet no longer claims the characteristic-p
    identification without qualification, and a Katz–Tiep paragraph was added.
21. No computation, count, table or Lean declaration changed. PDF rebuilt (see Gate 8 of `VERIFICATION.md`
    for the new hash and page count); deposit rebuilt.
22. **Declaration count corrected in §8.2.** The sentence "15 declarations (3 definitions and 12
    theorems)" understated the tree: `PaperCS/` has 4 definitions (`condC`, `charSum`, `goodPairs`,
    `enorm`) and 24 lemmas and theorems (28 top-level declarations, no private ones). Fifteen of the
    theorems are the ones `checks/Axioms.lean` axiom-checks and the paper quotes; the text now says so.
    This is the discrepancy the repository README flagged at v1.0.0; no Lean file, statement or proof
    changed. PDF rebuilt (24 pp); the repository's `README.md`, `PIN.md` and `REPORT_COMPLETION.md`
    carry the same corrected count.

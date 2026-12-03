# Paper C — review triage

Two rounds. **Round 1** on the working notes v3 (23 pp), three models: Astra `gpt-6.2-astra` effort high
(21 543 chars, 375 s), Opus `claude-opus-5-5` effort low (7 894 chars; two earlier attempts at higher
effort returned 24 000 reasoning tokens and no text), Neon `gemini-4-neon` thinking LOW (3 838 chars).
**Round 2** on the finished paper: one fresh model (`deep-seek-v4-pro`, no sight of round 1) and Astra
again with its own round-1 report. Raw reports in `reviews/`.

Dispositions: **applied** = the text changed; **partly** = the text changed but the finding is not fully
closed; **recorded** = noted in the paper as a limitation or an open question.

## Round 1 — findings and dispositions

| # | source | finding | severity | disposition | where |
|---|---|---|---|---|---|
| 1 | Astra 1, Opus 1, Neon 1–2 | Theorem B(ii) and Lemma 5.1 use ψ(D) where the proof gives ψ̄(D) | BLOCKER (statement false) | **applied** | Theorem B(ii), Lemma 4.1 (paper numbering); the counterexample q = 31, f = x³+3 is the regression test |
| 2 | Astra 2 | “modulo 1−ζ_m” is wrong for m = 6, 10 (1−ζ_6, 1−ζ_10 are units); the reduction primes are 1−ζ_3 and 1−ζ_5 | MAJOR | **applied** | abstract; §4.2, §4.3, §6 use 1−ω and 1−ζ₅ |
| 3 | Astra 3 | the order-10 formula is advertised without its trace hypothesis (a_f ≡ 2ε mod 5, p ≠ 3) | MAJOR | **applied** | abstract rewritten; Theorem G carries both hypotheses |
| 4 | Astra 4 | Theorem E allows G5 for (6,3) but Cor 9.8 uses G4's frequencies as if there were no exception | MAJOR | **partly** | Cor 5.8 now says the limit does not depend on the choice (the two groups have the same \|tr\|² distribution, `rank2_groups.py`) but the equidistribution statement is explicitly subject to the normaliser exception; the G5 question stays open in §10. The abelianisation argument that would settle it is not proved here |
| 5 | Astra 5, Opus 2 | O^× ∩ μ_∞ = μ_10 is false at ℓ = 5 (Q₅(ζ₅) contains μ₄) | MAJOR | **applied** | proof of Theorem F and of Theorem G now use determinants: both Frob and ḡ have determinant 1, so ā² = 1 |
| 6 | Astra 6 | Lemma 10.2(b): the class e = [1∞₊ − 1∞₋] pairs to twice the valuation, and the torsor is geometric | MINOR | **applied** | Lemma 6.2(b): e is the image of 1∞₊ in H⁰({∞₊,∞₋})/F_ℓ, and the torsor is one of geometric points; negation identifies the two torsors |
| 7 | Astra 7 | the Tate uniformisation is invoked over the strict henselisation, not its completion | MINOR | **applied** | Proposition 7.2: “over the completion of the strict henselisation” |
| 8 | Astra 8 | the p = 3 counts follow from Theorem D + the second moment + equal multiplicities: they are not open | MAJOR (strengthening) | **applied** | new Proposition 7.6, proof included; Theorem G's counts stated for every q ≡ 1 mod 10 |
| 9 | Astra 9 | the Funar–Kohno list in terms of ord(−t) is misquoted (order 5 missing, order 1 impossible) | MAJOR | **applied** | the enumeration is removed from §2; only Coxeter's list is cited |
| 10 | Astra 10 | Katz 8.14.4 needs semisimplicity/irreducibility | MAJOR | **applied** | §9 cites it “in the form for semisimple lisse sheaves”; the paper's proofs do not use it |
| 11 | Astra 11 | Remark 4.4: “over Q isogenous to a power of a fixed CM abelian variety” is false; true over Q̄ | MAJOR | **applied** | Remark 3.5: “Over Q̄ the corresponding abelian subvariety … is isogenous …” |
| 12 | Astra 12 | Remark 4.7(3): mixed Hodge type does not prove that slopes vary; supersingular claim needs the five-case scope | MINOR | **applied** | Remark 3.3(3): “the two bounds need not coincide”; the supersingular sentence is scoped to the five cases |
| 13 | Astra 13 | Lemma 9.6: the converse about generating tuples needs a presentation statement | MINOR | **applied** | Lemma 5.6: converse removed; only “every normalising automorphism gives such a tuple” is used, and inner ones give the reported count |
| 14 | Astra 14, Opus 3, Opus 4 | a < a + j_i should be ≤; φ(n)/2 needs n > 2; “n ≥ 6” inside the n ≥ 7 case; √2, √3 not 2, 3 | NIT | **applied** | Lemma 2.6 proof; Theorem D proof (“n > 2”, “√2, √3 ∉ Q(√5)”) |
| 15 | Astra 15 | “All statements are confirmed by exhaustive computation” overstates | MINOR | **applied** | abstract: exhaustive censuses at small q, exact group enumerations, sampled pointwise tests |
| 16 | Neon 3(a) | Theorem C's split case delegates to Paper B | MINOR | **applied** | a self-contained derivation is added in parentheses (pairing x with λ/x) |
| 17 | Neon 3(b) | the computer-verified group lemmas are not reproducible | MINOR | **partly** | the scripts are in `paperC_support.zip` and named in §8.5; no independent re-run of the lattice search was done here (recorded as a coverage limit) |
| 18 | Opus 5 | “the only place p > d is used” overclaims | MINOR | **applied** | Lemma 5.3 parenthetical |
| 19 | Opus 6 | Lemma 9.6 for r = 2: why the S₄ element is excluded | MINOR | **applied** | Lemma 5.6: the outer element swaps the two classes of order-3 reflections (eigenvalues ω, ω²) |
| 20 | Opus 7 | Cor 9.8 table garbled; moment checks should be printed | MINOR | **applied** | Cor 5.8: frequencies retypeset, both moment checks stated and verified |
| 21 | Opus 8 | “2D is a cube says y³ = f has rational 2-torsion” is asserted, not proved | MINOR | **applied** | Remark 6.5 reworded to the parity of the mod-2 reduction; the 2-torsion identification is dropped |
| 22 | Opus 9 | (F4) should cite Katz–Messing for the μ_m-twist | MINOR | **applied** | §3.2, fact (F4) |

No finding was rejected on the mathematics. The only finding not fully closed is #4 (the G4/G5 question),
which is a genuine open question of the paper and is left open rather than papered over.

## Round 2 — findings on the finished paper

Astra re-read the paper with its own round-1 report (`reviews/REVIEW_FINAL_ASTRA.md`): of 15 earlier
findings, 11 fully addressed and 4 partly (#3 abstract p ≠ 3, #4 G4/G5, #14 n = 1,2 in Theorem D,
#15 "exhaustive"). It found nine new issues; eight were real and are fixed, the ninth is the G5 question.

| # | finding | severity | disposition | where |
|---|---|---|---|---|
| R1 | Cor 5.8's G16 row gave φ_g² frequency 1/15; the row sums to 13/15 | MAJOR (false number) | **applied** | Cor 5.8: 1/5; the row now sums to 1 and Σv·freq = 1 |
| R2 | Cor 4.5's resolvent had 34/3; the correct coefficient is 4/3, and θ = z + 2A/3 then gives z³ = −16D/27 | MAJOR (proof error) | **applied** | Cor 4.5; checked symbolically (sympy) and numerically |
| R3 | Prop 7.6: the *total* is rational, not each term; the counts at 0 and 1 come from Thm D + Lemma 7.4 + Prop 7.5, not from the congruences | MAJOR (proof error) | **applied** | Prop 7.6 proof rewritten |
| R4 | “the pointwise identification fails at p = 3” — only this proof fails | MAJOR (scope) | **applied** | §7.4 and §10 |
| R5 | §1.2 attributed g(χ)³ = χ(−1)qJ to a general χ | MAJOR (false verification claim) | **applied** | §1.2 now states order 3, and the hypotheses of all three Lean statements |
| R6 | Theorem 3.2 applied an embedding Q → K₀ to α_i | MAJOR (notation) | **applied** | Theorem 3.2: embedding of the coefficient field into Q̄_p |
| R7 | Lemma 4.4 cites computations no longer present | MAJOR (self-containedness) | **applied** | condensed proofs of Prop 2.4 and Lemma 2.5 restored |
| R8 | §8.1 census labels: 352 870 is a count of cubics at q = 71; 27 705 630 a count of quintics at q = 31 | MINOR (record) | **applied** | §8.1 |
| R9 | smaller notation: φ = χ^{m/2} for odd m; w^{c²}; the (u,t) group on models; G4/G5 in Remark 4.7; trigonal “character summand” | MINOR | **applied** | as listed |
| R10 | G5 for (6,3) still not decided | open question | **recorded** | Theorem E, Cor 5.8, §10 |

| R11 | fresh pass (Opus, changed sections): Cor 4.5's depressed resolvent sign — z³ = +(16/27)(4A³+27B²), not − | MINOR (typo, conclusion unaffected) | **applied** | Cor 4.5 |

The fresh pass covered §1.2, §4.1–4.2 and §7.4. A truly unseen model was attempted twice
(`deep-seek-v4-pro`, `kimi-k3`) and produced no text; this is recorded in `VERIFICATION.md`.


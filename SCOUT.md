# Paper C (character sums, v3) — novelty scout (Stage 0 gate)

**Paper.** “Character sums of finite monodromy type: sextic characters of cubic, quartic and
quintic polynomials” — working notes v3, 23 pp, dated 2026-12-03 (the author’s own draft, handed
over in the DM as `paperC_notes_v3.pdf`).

**Scout date.** 2026-12-03 (19:20–20:05Z). **Timing disclosure.** This runs **before** any Lean
dispatch and before the paper is reframed, but **after** the draft exists — the draft was written
by the author/system that produced the proofs. So this is the protocol’s case 3 (“before
drafting, on the final claim set”), a pre-dispatch gate on a finished draft, not a pre-proof one.

**Tools used.** arXiv API (`export.arxiv.org`, metadata search, 21 queries); zbMATH Open API
(`api.zbmath.org/v1/document/_search`, 8 queries, reviews read where present); hexagonmath.org
search (6 queries, HTML); GitHub code search for Lean (`language:Lean`, 5 queries) and a direct
check of Mathlib at the pin `0df444a360` on jack; general web search (3 queries). No paywalled
journal full text was read: verdicts below rest on abstracts, zbMATH reviews and arXiv full texts
where available, and §4 says so.

**Classification enum.** `EXISTS-FULL` / `EXISTS-PARTIAL` / `NONE-FOUND`.

---

## §0 Dated log of checks, in the order run

| # | What | Command / URL | Result |
|---|---|---|---|
| 1 | arXiv: finite monodromy, all fields | `all:"finite monodromy"` | 41 hits. Newest relevant: 2503.21199 (inertial groups), 2609.25805 (finite images of braid representations, 2026-09). Nothing on character sums of polynomials. |
| 2 | arXiv: Jacobi sum × root of unity | `all:"Jacobi sum" AND all:"root of unity"` | 5 hits, all cyclotomic-matrix/permutation-polynomial papers. None states that Frobenius eigenvalues are J × root of unity for polynomial character sums. |
| 3 | arXiv: character sums + finite monodromy | `all:"character sum" AND all:"finite monodromy"` | **0 hits.** |
| 4 | arXiv: crystalline + Jacobi | `all:"crystalline cohomology" AND all:"Jacobi"` | **0 hits.** |
| 5 | arXiv: truncated braid groups | `all:"truncated braid group"` | 3 hits: 2607.13316 (braid and Burnside), **2509.17900** “The 3-strand braid group with torsion” (Coxeter’s quotients, topological proof, 2025-09), hep-th/9511201. The finite list itself is Coxeter 1957, credited by the draft. |
| 6 | arXiv: Burau at roots of unity | `all:"Burau representation" AND all:"finite"` | 18 hits, incl. **0907.0568 Funar–Kohno** (B₃ image finite only for −t of order 1,2,3,4,6,10 — exactly the m-list in another guise) and 2608.19138 (universal braids ↔ Coxeter factor groups, 2026-08). |
| 7 | arXiv: Shephard–Todd + monodromy | `all:"Shephard-Todd" AND all:"monodromy"` | 1 hit, matrix singularities — nothing on these five reflection groups as character-sum monodromy in char p. |
| 8 | arXiv: Lauricella monodromy | `all:"Lauricella" AND all:"monodromy"` | 10 hits: 1905.00250 (F_C finite irreducible monodromy), 1604.06226 (F_D monodromy representations), 1703.09401, 1403.1654, 1502.01826. The classical finite-monodromy theory the draft cites (Sasaki, Cohen–Wolfart, Beukers–Heckman) is real and active. |
| 9 | arXiv: hypergeometric + finite monodromy | `all:"hypergeometric" AND all:"finite monodromy"` | 8 hits, incl. 2609.25805 (KZ-type, 2026-09) and 1706.08791. Nothing on F_q character sums of general f. |
| 10 | arXiv: exponential sums + Hodge | `all:"exponential sums" AND all:"Hodge"` | 20 hits on Newton/Hodge polygons of exponential sums (Fu–Wan school). No purity criterion for all f. |
| 11 | arXiv: Jacobi sum + abelian variety | `all:"Jacobi sum" AND all:"abelian variety"` | 1 hit (Fermat Jacobians over towers). |
| 12 | arXiv: character sum + 3-isogeny | `all:"character sum" AND all:"3-isogeny"` | 1 hit, 1203.3560 (class numbers via 3-isogenies) — unrelated to S(f). |
| 13 | arXiv: cubic/quartic/sextic character of cubes | `all:"cubic character" AND all:"cubic polynomial"`; `all:"quartic character" AND all:"cubic"`; `all:"sextic character"` | 0 / 3 (number-theory sieves, not polynomial sums) / **0**. No arXiv paper evaluates a sextic character sum over cubics. |
| 14 | arXiv: Weil number / supersingular + Jacobi | `all:"Weil number" AND all:"Jacobi sum"`; `all:"supersingular" AND all:"Jacobi sum"` | 0 / 0. |
| 15 | arXiv: elliptic curve + character sum + torsion | `all:"elliptic curve" AND all:"character sum" AND all:"torsion"` | 2 hits, neither relevant. |
| 16 | arXiv: complex reflection group + hypergeometric | `all:"complex reflection group" AND all:"hypergeometric"` | 3 hits (braid orbits; Painlevé VI; arrangements). Confirms the complex picture is classical, as the draft says. |
| 17 | arXiv: hypergeometric sheaf + finite monodromy | `all:"hypergeometric sheaf" AND all:"finite monodromy"` | **0 hits** (Katz’s book is not on arXiv). |
| 18 | zbMATH: finite monodromy of character/exponential sums | `finite monodromy character sums` | 39 records. Decisive one: **Rojas-León, “Finite monodromy of some families of exponential sums”, JNT 2019 = arXiv:1711.01584** (numerical criterion for x ↦ Σ_x ψ(x^d+tx)). Others: Katz ESDE (1990), Katz–Tiep (2021, 2025 book), Kowalski 2010. |
| 19 | zbMATH: truncated braid groups | `truncated braid group finite quotient` | 2 records, neither Coxeter’s theorem (it is a 1957 Proc. Congress paper, not indexed under this phrase). |
| 20 | zbMATH: Burau at roots of unity | `Burau representation roots of unity finite image` | 1 record: Funar–Kohno 2014 — the m-list in a different formulation. |
| 21 | zbMATH: cubic character sums of cubics | `cubic character sum cubic polynomial` | 23 records. **Wright 1987, “Cubic character sums of cubic polynomials”, Proc. AMS 99** — evaluation of Σχ(f(u)) for cubic χ and cubic f, by binary-cubic-form equivalence (review read). Schmidt 1982 (multiple exponential sums). |
| 22 | zbMATH: 3-division / cubic character sums | `3-division polynomial character sum`; `number of 3-isogenies character sum` | 1 + 2 records: Poulakis 1987 (CM cubic character sums via √−3-division points), Rishi–Parnami–Rajwade 1984, 1203.3560. Classical CM evaluations, not the identity of Theorem F. |
| 23 | zbMATH: sextic character sums | `sextic character sum` | 4 records, all analytic large-sieve / moments papers. No algebraic evaluation. |
| 24 | Hexagon | `hexagonmath.org/search?q=` for “Jacobi sum”, “finite monodromy”, “monodromy”, “character sum”, “monodromy character sums”, “3-isogeny” | “Jacobi sum” 1 work (primality test), “finite monodromy” 1 (Langlands parameters), “monodromy” 23 (none on character sums of polynomials), “character sum” 12 (none), “monodromy character sums” **0**, “3-isogeny” **0**. |
| 25 | GitHub code search, Lean | `gh api search/code -f q='JacobSum language:Lean'` etc. | `JacobiSum` 160 hits (Mathlib plus downstream), `GaussSum` 964, `ShephardTodd` **0**. No Lean development of character sums of polynomials or these monodromy groups. |
| 26 | Mathlib at the pin | on jack: `~/paperN/.lake/packages/mathlib` @ `0df444a360` | Has `Mathlib/NumberTheory/JacobiSum/Basic.lean` (353 lines: `jacobiSum`, `jacobiSum_eq_gaussSum_mul_gaussSum_div_gaussSum`, `gaussSum_pow_eq_prod_jacobiSum`, `jacobiSum_mem_algebraAdjoin_of_pow_eq_one`, `exists_jacobiSum_eq_neg_one_add`) and `GaussSum.lean` (403 lines). **This is new relative to the formalisation literature the earlier papers searched** and it changes what the Lean layer can reach; see GATE.md. |
| 27 | General web | 3 queries: “Jacobi sum root of unity Frobenius eigenvalues character sum polynomial finite monodromy”; the paper’s title; the (m,d) condition | Nothing stating the paper’s theorems. Surfaced Asvin, “On the variation of the Frobenius in a non-abelian Iwasawa tower” (arXiv:2203.16774; ANT 2023) which computes eigenspace eigenvalues as Jacobi sums in a *skew-abelian tower* — adjacent, not the same statement. |
| 28 | Competitor read: Rojas-León 2019 | abstract + zbMATH review | One-parameter sums t ↦ Σ_x ψ(x^d+tx): gives a numerical criterion for finite monodromy. **Not** the d-point family, not the Jacobi-sum conclusion, not monodromy-group identification. |

---

## §1 Verdict table — one row per claim the paper intends to make

| # | Claim as the paper states it | Verdict | Evidence / exact quote |
|---|---|---|---|
| C1 | **Theorem A / 4.6.** Assume (C): ‖k/m‖ < 1/d for every k ∈ (ℤ/m)ˣ. Then for every q ≡ 1 (mod m), every Frobenius eigenvalue αᵢ of L(f,χ,T) satisfies αᵢ/J(χ,χ) ∈ μ∞. Proof: p ≡ 1 (mod m) elementary; general q by crystalline cohomology + Mazur’s theorem (slopes A(j)). | **EXISTS-PARTIAL** | No source states this uniform criterion. The **mechanism** is classical: finite monodromy of the Lauricella/Burau system at t = ζ_m^{±1} is known (Sasaki 1977; Cohen–Wolfart 1992; Beukers–Heckman 1989; Deligne–Mostow 1986) and Katz’s finite-monodromy criterion (ESDE 8.14.4) is the standard route from finite monodromy to algebraic-integral eigenvalues; cf. Rojas-León JNT 2019 for a numerical criterion in a one-parameter family. Named gap: nobody has stated the all-q criterion (C) ⇒ αᵢ/J ∈ μ∞ as a theorem, and the crystalline proof in §4.1 with the slope function A(j) appears to be new. The draft itself flags this in §14(7). **Must be framed as: new general statement, classical lineage; a specialist must confirm.** |
| C2 | **Lemma 4.1.** For d ≥ 3, (C) holds iff (m,d) ∈ {(4,3),(6,3),(6,4),(6,5),(10,3)}; for d = 2 always. | **EXISTS-FULL** (the list) / trivial (the equivalence) | The list is exactly **Coxeter 1957**, *Factor groups of the braid group* (Bₙ/⟨⟨σ₁^k⟩⟩ finite iff 1/n + 1/k > 1/2), and Funar–Kohno 2014 (arXiv:0907.0568) prove the B₃ finite-image cases −t of order 1,2,3,4,6,10. The draft already credits Coxeter in the abstract and §2. The equivalence with (C) is an elementary check on ‖k/m‖. **No novelty claim may be attached to the list.** |
| C3 | **Theorem E / 9.7.** For the five cases and p > d, the geometric monodromy of the sheaf with traces −S(f) is G25, G32, G8, G16, G4 or G5, generated by reflections of order k; G_arith ⊆ ℚ̄_ℓ^×·G except possibly (6,3)/G5. | **EXISTS-PARTIAL** | Over ℂ the identification is expected/classical: the reduced Burau representation at t = −ζ_m is the monodromy of Lauricella F_D with all exponents 1/m (Deligne–Mostow; Cohen–Wolfart; Sasaki), and the finite images are the Shephard–Todd groups. **In characteristic p, with an argument that avoids a specialization theorem, NONE-FOUND.** The draft claims exactly this (“our argument avoids that”, §2), which is the right framing. |
| C4 | **Theorem F(i) / Corollary 5.5.** For m = 6, d = 3: |S(f)|²/q is the number of roots in F_q of the 3-division polynomial ψ₃ of E_f, i.e. the number of rational subgroups of order 3. | **NONE-FOUND** | No source found. Ingredients are classical: ψ₃ and its resolvent cubic, the Klein four / Q₈ criterion in SL₂(F₃), and the 3-isogeny count. The explicit identity with a sextic character sum is not in Wright 1987 (which treats cubic characters), Poulakis 1987 (CM cubics, Legendre symbol), or the 3-isogeny literature. |
| C5 | **Theorem F(ii).** d = 4: |S(f)|²/q = #{R ∈ E_f(F_q) : 3R = [∞₋−∞₊]}. | **NONE-FOUND** | No source. The Kummer-theory description (Lemma 10.2(b)) is standard; the identification with the character sum is not. |
| C6 | **Theorem F(iii).** d = 5: |S(f)|²/q = |χ₄(Frob | J_f[3])|², χ₄ a degree-4 character of Sp₄(F₃). | **NONE-FOUND** | No source. The representation theory of Sp₄(F₃) (two degree-4 characters swapped by the outer automorphism, same |χ₄|²) is classical; the arithmetic identity is not. |
| C7 | **Theorem G.** Order 10: |S(f)|²/q = |ι_χ(w) + ι_χ(w)⁻¹|² with w the Weil pairing of Q and εFrob(Q); the two unipotent classes of SL₂(F₅) distinguished by a Weil-pairing invariant; exact counts N₀, N_{φ±2}, N₁, N₄. | **NONE-FOUND** | No source. The *counting method* — Frobenius classes on E[5] via twisted X(5) — is Proposition 11.5, which the draft itself says is “presumably known” in the distribution literature (Castryck–Hubrechts, Ramanujan J. 2013, and the references there); the draft includes a self-contained proof. **So: the class-count formula is EXISTS-PARTIAL (counting method known); the rule identifying the two unipotent classes with φ^{±2} via the Weil pairing is NONE-FOUND.** |
| C8 | **Theorem B.** m = 6, d = 3: S(f) ∈ {0, −2εψ(2)J, εwJ} with the stated cases 3 | a_f and 2D a cube; hence |S|²/q ∈ {0,1,4} with exact counts q(q²−1)/4, 2q²(q−1)/3, q(q−1)(q−3)/12. | **EXISTS-PARTIAL** | The *genre* — explicit evaluation of a character sum of a cubic by reduction to an elliptic curve / binary cubic form — is classical: Wright 1987 (cubic χ, cubic f), Poulakis 1987 and Rishi–Parnami–Rajwade 1984 (Legendre symbol, CM cubics). **No sextic-character evaluation of this form was found.** Frame as new in this form, not as a new technique. |
| C9 | **Theorem C.** m = 4, d = 3: |S|² = q iff f irreducible; one root ⇒ {0,2q} with 4 | #E_f; split ⇒ {0,4q}; four values with exact counts. | **EXISTS-PARTIAL** | The irreducible case is **Paper B’s theorem** (the draft says so). The one-root and split cases, with these counts, are NONE-FOUND; the method (congruence mod 1+i, Paper B Lemma 4.2) is Paper B’s. |
| C10 | **Theorem D.** m = 10, d = 3: |S|²/q ∈ {0, φ_g^{−2}, 1, φ_g², 4} and the three equivalences with a_f mod 5. | **NONE-FOUND** | No source. Value-set reasoning for Z[ζ₁₀] is elementary but not recorded anywhere found. |
| C11 | **Proposition 8.1.** m = 6, d ∈ {3,4,5}: N(β) ≡ (Σφ(f(x)))² (mod 3), parity criterion via n₀≡n₁≡n₂, hence the Löschian value sets. | **NONE-FOUND** | The congruence χ ≡ φ (mod 1−ω) is classical in spirit (Stickelberger), but this integrality/parity statement for these sums is not found. |
| C12 | **Proposition 11.5.** M_C(g) = (q+1−c(g))/|Z(g)| for Frobenius classes on E[5], via X(5). | **EXISTS-PARTIAL** | The distribution of Frobenius on E[n] over F_q is a studied subject (Castryck–Hubrechts 2013, and the “vertical Sato–Tate” literature). The draft’s proof via twisted X(5) is short and self-contained; present it as a proof of a presumably-known count, not as a new theorem. |
| C13 | **Lemmas 9.6, 10.3.** Exact finite computations: normalisers of the Burau models; stable lattices and reductions. | **NONE-FOUND** (as computations) | These are exact enumerations over explicit integral matrix groups; nothing equivalent in the literature was found, and they are labelled computer-verified in the draft. That labelling is correct. |

**Bottom line.** The paper’s headline — a uniform criterion (C) for “αᵢ/J is a root of unity”, and
the explicit arithmetic identities |S(f)|²/q = (3-division data) for the five cases — is **not in
the literature** as far as this search reaches. Three parts must **not** carry a novelty claim:
the five-element (m,d) list (Coxeter 1957 / Funar–Kohno), the complex monodromy groups
(Deligne–Mostow / Cohen–Wolfart / Sasaki / Shephard–Todd), and the Frobenius-class counts via X(n)
(Castryck–Hubrechts lineage). Theorem A’s mechanism is the classical finite-monodromy picture; the
all-q crystalline proof is where the new mathematics sits.

**Verdict for the gate:** `GO` — proceed to review, house format and Lean, with the framing fixed:
no first-ness claim on the list, the groups over ℂ, or the class-count method; Theorem A presented
as a new general statement with its classical lineage explicit; §14(7)’s warning carried into the
paper’s prior-art section.

---

## §2 Competitor sources read in detail

**1. Rojas-León, “Finite monodromy of some families of exponential sums”, J. Number Theory 196
(2019) 172–185 = arXiv:1711.01584.** Read: abstract, zbMATH review. Family: t ↦ Σ_x ψ(x^d + tx)
over F_p; result: a numerical criterion for finiteness of the ℓ-adic monodromy, with explicit
cases. **Not** the d-point family of the present paper, **not** a Jacobi-sum conclusion, **not**
monodromy-group identification. Cited by the final paper as the nearest finite-monodromy
precedent for exponential sums.

**2. Funar–Kohno, “On Burau’s representations at roots of unity”, Geom. Dedicata 169 (2014)
145–163 = arXiv:0907.0568.** Read: abstract. For B₃ the image at t is finite exactly when −t has
order 1,2,3,4,6,10 — the same five (m,d) cases from the braid side. Confirms C2 is classical.

**3. Wright, “Cubic character sums of cubic polynomials”, Proc. Amer. Math. Soc. 99 (1987)
409–413.** Read: zbMATH review (J. Hinz). Evaluates S(χ;x) = Σ_u χ(f_x(u)) for cubic χ and cubic
f by equivalence of binary cubic forms; earlier evaluations in Friedman’s and Lagarias’s theses
via elliptic curves. This is the closest *genre* precedent for Theorem B — but for cubic χ, not
sextic. The final paper cites it in the prior-art section.

**4. Castryck–Hubrechts, “The distribution of the number of points modulo an integer on elliptic
curves over finite fields”, Ramanujan J. 30 (2013) 223–242.** The draft’s own reference for the
“presumably known” status of Proposition 11.5. Read: citation only (no full text), which is enough
to set C12 to EXISTS-PARTIAL.

**5. 2509.17900, “The 3-strand braid group with torsion” (2025).** Read: abstract. A topological
proof of Coxeter’s order formula for truncated 3-strand braid groups. Confirms the group-theoretic
side is actively studied and classical; no character sums.

---

## §3 Published mathematics (as opposed to formalisation)

- Coxeter, *Factor groups of the braid group*, Proc. 4th Canad. Math. Congress (1957) 95–122 — the
  five (m,d) pairs.
- Deligne–Mostow, Publ. IHÉS 63 (1986); Beukers–Heckman, Invent. Math. 95 (1989); Sasaki, J. Fac.
  Sci. Univ. Tokyo 24 (1977); Cohen–Wolfart, Analysis 12 (1992) — finite monodromy of
  Lauricella/hypergeometric systems with exponents 1/m.
- Shephard–Todd, Canad. J. Math. 6 (1954) — the reflection groups G4, G8, G16, G25, G32.
- Katz, *Exponential Sums and Differential Equations* (1990), 8.14.4 — finite monodromy iff
  Frobenius traces are algebraic integers.
- Weil 1948; Schmidt 2004; Ireland–Rosen Ch. 8 — Gauss/Jacobi sums and the L-function of y^m=f(x).
- Wright 1987; Poulakis 1987; Rishi–Parnami–Rajwade 1984 — explicit cubic character sums of cubics.
- Castryck–Hubrechts 2013; Deligne–Rapoport; Katz–Mazur — Frobenius distributions on E[n] and X(5).
- Mazur, Bull. AMS 78 (1972) — Frobenius and the Hodge filtration (the tool of §4.1).

No published source states Theorem A in the form of §4.1–4.6, none states the identities of
Theorems B, D, F, G, and none identifies the characteristic-p monodromy groups.

## §4 Gaps of this search

- **No full-text access** to JNT/JCTA/Proc. AMS papers; verdicts C8, C9 rest on zbMATH reviews and
  abstracts. A specialist with library access could overturn C8 in particular.
- **Katz’s ESDE and Katz–Tiep’s 2025 book** are not on arXiv and were not read; 8.14.4 is taken
  from the draft’s citation and standard knowledge. If Theorem A is an instance of a general
  finite-monodromy theorem there, C1 would move to EXISTS-FULL; this is the open risk and the
  reason the paper must say “a specialist should confirm” (as the draft does).
- Google Scholar, MathSciNet and Semantic Scholar were not queried (no access); zbMATH and arXiv
  were.
- Hexagon coverage is December 2026 and arXiv-only; two queries returned 0 by construction.
- No search for the *counts* q(q²−1)/4 etc. as integer sequences (OEIS would be the natural check);
  they are second-moment-derived and were re-derived numerically instead (Stage 4).

## §5 What the paper may claim, and what it may not

**May claim.** A uniform criterion (C) under which every Frobenius eigenvalue of the degree-(d−1)
L-function is J(χ,χ) times a root of unity, for every q ≡ 1 (mod m), with an elementary proof for
p ≡ 1 (mod m) and a crystalline one in general; the five-case list as the exact scope (crediting
Coxeter); the cubic monodromy groups at p > 3, completing [Katz–Tiep 2025], with an argument that avoids specialisation; the
identities |S(f)|²/q = 3-division/3-torsion invariants; the order-10 Weil-pairing rule; the exact
counts. Novelty language: “to our knowledge these identities are new; the group-theoretic inputs
are classical.”

**May not claim.** First proof of the (m,d) list; first identification of the complex monodromy
groups; first identification of the quartic and quintic geometric monodromy groups G25 and G32, which
are Katz–Tiep 2025 (J. Algebra 684, Theorem 7.2); first computation of Frobenius class distributions on E[n]; any statement that Theorem A
has no precedent in the finite-monodromy literature (state the lineage and the gap instead).

## §6 Addendum, 2026-12-04 — the Katz–Tiep paper, missed on 2026-12-03

Josh pointed out the reference. **N. M. Katz, P. H. Tiep, *Multiplicative character sums and Kloosterman
sheaves*, J. Algebra 684 (2025) 738–772, doi:10.1016/j.jalgebra.2025.07.019.** The published PDF was read
in full on 2026-12-04.

**Why the 2026-12-03 search missed it.** Checks 1–21 queried arXiv metadata; check 18's zbMATH hit was the
Katz–Tiep *book*, and the paper has no arXiv posting (it is on Katz's Princeton page). A journal-only
article by authors whose book dominates the zbMATH record needs a journal-index query by title, not only
arXiv and zbMATH. That is the failure, and it is recorded here rather than smoothed over.

**What it proves, checked against the PDF.**
- Theorem 5.2: the universal family $\mathcal{F}_{\chi,e}$ has finite geometric monodromy exactly for
  (4,3), (6,3), (6,4), (6,5), (10,3) with $p \nmid m$ — the same five pairs.
- Theorem 7.2: (6,5) → ST32 = C₃ × Sp₄(3); (6,4) → (E₃⋊Q₈)·3, order 648; (4,3) and (10,3) at $p = 3$ →
  ST8 and ST16; (6,3), and (10,3) for $p > 5$, only partial (Q₈ normal; for (10,3) the alternative is a
  group of order at most 240).

**Revised verdicts.** Five-pair list: `EXISTS-FULL` (Coxeter 1957; Katz–Tiep Thm 5.2 for finiteness).
Quartic and quintic geometric monodromy groups G25, G32: `EXISTS-FULL` (Katz–Tiep Thm 7.2). Cubic groups
at $p > 3$: `NONE-FOUND` — this is what Theorem E supplies. The paper now states this in §1.1, §5
(Remark 5.10), §9 and §10, and claims no priority for G25 or G32.

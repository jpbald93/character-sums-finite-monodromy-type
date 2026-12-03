# Referee report: "Character sums of finite monodromy type" (v3)

## Findings

| # | Location | Severity | What is wrong or unjustified | Why | Suggested fix |
|---|---|---|---|---|---|
| 1 | Lemma 5.1 (statement); Theorem B(ii) in §1 and §5 | **MAJOR** | The statement reads det(f)/J² = ψ(2)ψ(D). Theorem B(ii) says w is "the cube root of unity different from ψ(2) and ψ(D)". Both should have ψ̄(D). | The proof of Lemma 5.1 correctly ends at ψ(2)ψ̄(D): φ(D)χ(D) = χ⁴(D) = ψ̄(D). Lemma 5.4 gives β ≡ ψ(2) + ψ̄(D) (mod 2). In F₄ the sum of two distinct cube roots is the third one, so w ∉ {ψ(2), ψ̄(D)}. With ψ(D) the rule is wrong. Counterexample pattern: ψ(2) = 1 and ψ̄(D) = ω. The proof gives w = ω², but the stated rule gives w = ω. The cube criterion "2D is a cube ⇔ ψ(2) = ψ̄(D)" is unaffected. | Replace ψ(D) by ψ̄(D) in Lemma 5.1, in Theorem B(ii) and in the abstract-level statement. Re-run explicit63.py against the printed formula, not the code's internal formula. |
| 2 | Proof of Theorem F (m = 10 part); proof of first part of Theorem G | MINOR | The proof claims λ ∈ O^× ∩ μ_∞ = μ₁₀ for O = Z₅[ζ₅]. This is false: Z₅ ⊃ μ₄, so O^× ∩ μ_∞ = μ₂₀. | The proof needs λ̄ = ±1 mod ϖ. A priori λ̄ ∈ F₅^× = {±1, ±2}. | Use determinants: det ḡ = 1 (SL₂(F₅)) and det Frob = q ≡ 1. Hence λ̄² = 1 and λ̄ = ±1. The conclusion stands. |
| 3 | Lemma 4.1, proof | NIT | The proof says "m = 2n with n ≥ 7 odd" but then uses n ≥ 6. | Only an inconsistency. The case analysis itself is correct; I checked m = 3, …, 12 by hand. The maximal values ‖k/m‖ = 1/4, 1/6, 3/10 for m = 4, 6, 10 give exactly the five pairs. | Write "n ≥ 7 odd (≥ 1/3 holds for n ≥ 6)". |
| 4 | Proof of Theorem D | NIT | "2, 3 ∉ Q(√5)" should read "√2, √3 ∉ Q(√5)". | This is the case c = ξ + ξ⁻¹ with ξ of order 8 or 12. The congruences ϕ_g ≡ 3 and ϕ_g⁻¹ ≡ 2 (mod √5) are correct. | Fix the typo (or extraction artefact). |
| 5 | Lemma 9.3 parenthetical ("the only place p > d is used") | MINOR | Overclaim. | p ∤ \|G_geom\| is also what gives tameness along Δ in Lemma 9.5 (Abhyankar) and the torsor triviality in Theorem 9.7. The G₂₀ exclusion uses the same degree argument. These all derive from Lemma 9.3, but the sentence misleads about where small p would fail. | Say "the only place p > d enters directly; all of §9–11 depends on it through p ∤ \|G\|". |
| 6 | Lemma 9.6 for r = 2 (G₄) | MINOR (check) | N(G₄) = C^×G₄ is asserted by the tuple search. | The image of G₄ in PGL₂ is A₄, whose normaliser in PGL₂(C) is S₄. One must check that the S₄-outer element does not normalise G₄ itself. I believe it does not: it swaps the two classes of order-3 reflections, which have eigenvalues ω and ω². The search criterion ("preserving the character") should be stated so that this case is visibly covered. | Add a sentence explaining why the S₄ element is excluded, or list the reflection classes. |
| 7 | Corollary 9.8 table, G₃₂ row | MINOR | The frequencies are garbled in the typeset table, so I could not verify them. | Necessary checks: Σ freq = 1 and Σ v·freq = E\|tr\|² = 1 (irreducibility). The G₂₅ row passes: 7/27 + 5/8 + 1/9 + 1/216 = 1, and 5/8 + 3/9 + 9/216 = 1. The G₄, G₈ and G₁₆ rows also pass. The q = 31 data for value 7 (0.0020 vs 1/324 ≈ 0.0031) and value 16 (6.7·10⁻⁶ vs 3.9·10⁻⁵) are far from Haar. This is plausibly slow convergence, but worth a comment. | Retypeset the row and print both moment checks. |
| 8 | Remark 10.5 | MINOR | "2D is a cube says y³ = f has rational 2-torsion" is asserted without proof. | This is a heuristic, not derived. | Label it as heuristic or prove it. |
| 9 | §4.1, (F4) and the Fil¹_j ranks | MINOR (gap flagged by authors) | The Lefschetz formula for the graph of Fⁿ∘[ζ] in crystalline cohomology is cited to Gillet–Messing. | This is acceptable. The cleanest justification is Katz–Messing: crystalline and ℓ-adic characteristic polynomials agree for the endomorphism (Φ^e)ⁿ[ζ]* of a curve's H¹, via the Jacobian. I checked the eigenvalue convention [ζ]*(dx/y^{m−j}) = ζʲ and the rank formula against (C); both are consistent. | Cite Katz–Messing for endomorphisms of abelian varieties (apply to Jac X with the μ_m-action). |

## Arithmetic and consistency checks (all passed)

- **Proposition 3.4:** signs, Hasse–Davenport product (−1)^{d+r}g^d and the A_{d−1} computation are correct.
- **Lemma 3.5:** exponent bound, multinomial coefficient and the norm/valuation argument are correct.
- **Lemma 5.4:** G_B = −qA₂, A₂ = −φ(D)ψ̄(D)J′ and T = −1 − A₂ are correct.
- **Lemma 7.1:** R = J(χ,χ²)/J and the reduction mod 1 − ζ are correct.
- **Lemma 9.5:** the discriminant formula 4s·disc(g)·Res² is correct. φχ has order k = 3, 4, 5 as claimed.
- **Theorem 4.6:** the τ/A(j) bookkeeping is correct, as is Remark 4.7(1) on supersingularity.
- **Theorem B counts:** the counts sum to q²(q−1). N₁ + 4N₄ = q(q−1)².
- **Theorem C:**
  - The counts sum to q²(q−1), and N₁ + 2N₂ + 4N₄ = q(q−1)².
  - The one-root case (det/J² = χ̄(D), φ(D) = −1) is correct.
  - The split case, including the automatic i = 3 condition, is correct.
- **Second-moment identity:** Σ_{sqfree}|S|² = q³(q−1) − q²(q−1) = q²(q−1)², which is correct. Non-squarefree polynomials contribute q each, and cubes contribute 0.
- **Theorem G:**
  - The counts sum to q²(q−1).
  - Since ϕ_g² + ϕ_g⁻² = 3, Σ vN_v = q(q−1)².
  - At p = 3: 2q(q−1)²/5 + q(q−1)(q−11)/60 = q(q−1)(5q−7)/12.
  - The Σ M_C = q check holds, and the X(3) analogue in Remark 11.6 holds.
  - Table 1 matches at q = 7 (84/196/14) and q = 31 for m = 10.
- **Lemmas 11.1, 11.4 and Proposition 11.5:** the centraliser orders and the cusp counts c(g) are correct. Twisting by g or by −g gives the same curve, consistent with M_C(g) = M_C(−g).
- **Theorem D and Corollary 9.8:** the value sets are consistent with the mod-(1−ζ) analysis.

## (a) Verdict

**No blocker found.** The headline theorems A–G appear correct. The one false statement as printed is Theorem B(ii) / Lemma 5.1 (ψ(D) → ψ̄(D), item 1). It is a statement error; the proof is right.

## (b) Three most important things to fix

1. Correct ψ(D) → ψ̄(D) in Lemma 5.1 and Theorem B. Then re-verify the printed formulas, not the code, numerically.
2. Make §4.1 airtight. Cite Katz–Messing explicitly for (F4) with the μ_m-twist, and state the comparison Fil¹ ⊂ H_dR(X̃/W) ≅ H_cris precisely (Berthelot–Ogus).
3. Tighten the étale steps in §9–11:
   - Lemma 9.5: local acyclicity and Φ = 0, or use Katz's middle-convolution local monodromy.
   - Proposition 11.2: the isomorphism Λ/ϖ ≅ E_f[5] as sheaves across Δ.
   - Fix the μ₂₀ slip (item 2).
   - Clean up the Corollary 9.8 table and make the normaliser argument for G₄ explicit.

## (c) Likely prior literature

- **Theorem A / Remark 4.4:**
  - Finiteness of Lauricella F_D monodromy for these exponents: Sasaki (1977), Cohen–Wolfart (1992).
  - Deligne–Mostow, "Commensurabilities…" (Ann. Math. Studies 132), for the Hodge-pure (CM, constant period map) cases.
  - The finite-field consequence is close to Katz's integrality/finite monodromy criterion (ESDE 8.14.4) combined with Weil's Jacobi-sum Hecke characters.
  - Check Katz, "Exponential sums over finite fields and differential equations over the complex numbers: some interactions" (Bull. AMS 1990), which discusses exactly such hypergeometric sums.
- **Proposition 11.5 / Remark 11.6:** the counts of E/F_q by Frobenius class mod N via twists of X(N) are known. See:
  - Castryck–Hubrechts (cited);
  - Gekeler, "Frobenius distributions of elliptic curves over finite prime fields" (IMRN 2003);
  - Duke–Tóth for Frobenius matrices.
- **Theorem C:** quartic character sums of cubics are related to classical evaluations. See Berndt–Evans–Williams, Ch. 6 and 9, and Davis–Occhipinti (cited).
- **Theorem B / Corollary 5.5:** the identification with 3-isogenies may appear implicitly in the cubic/sextic Jacobi-sum literature. I do not know a precise reference.
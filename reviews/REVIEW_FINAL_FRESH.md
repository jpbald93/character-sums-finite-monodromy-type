# Referee report: Sections 1.2, 4.1–4.2 (as rewritten) and 7.4

I re-derived the main computations in these sections:

- **Lemma 4.1:** the Hasse–Davenport step and the character bookkeeping.
- **Lemma 4.2:** the case analysis, including the exclusion of N(β) = 3.
- **Lemmas 4.3 and 4.4:** the congruences, including the evaluation of J′ via the involution and the computation of A₂ and T.
- **Theorem B:** the deduction from Lemmas 4.2–4.4.
- **Corollary 4.5:**
  - the Frobenius analysis on E[3];
  - Q₈ ⊂ SL₂(𝔽₃);
  - the resolvent cubic of ψ₃/3;
  - its depressed form.
- **Corollary 4.6:** the arithmetic of all counts, and both the total and the second-moment identities.
- **Remark 4.7:** the Haar frequencies in SL₂(𝔽₃), which are 6/24, 16/24 and 2/24.
- **Theorem C:** reduction mod 1+i, the one-root and three-root cases, and the counts. I checked that N₀ + N₁ + N₂ + N₄ = q²(q−1) and that the second-moment identity holds.
- **Proposition 7.6:** the conjugation argument, φ_g² + φ_g⁻² = 3, and the solution of the linear system.

Apart from one sign slip, everything I checked is correct.

| # | location | severity | problem | why | fix |
|---|---|---|---|---|---|
| 1 | Cor. 4.5, proof, resolvent cubic | minor (typo; conclusion unaffected) | The proof states z³ = −(16/27)(4A³+27B²) = −16D/27. The sign of the middle expression is wrong. | Substituting θ = z + 2A/3 gives constant term −(64/27)A³ − 16B². Hence z³ = +(16/27)(4A³+27B²) = −16D/27. As written, the middle expression equals +16D/27, contradicting the right-hand side. The cube criterion is unaffected because −1 is a cube. | Replace "−(16/27)(4A³+27B²)" by "(16/27)(4A³+27B²)". |

**Items I could not check from the text:**

- **§1.2:** the claims about the Lean development, namely the toolchain version, the Mathlib statement of the Jacobi-sum congruence, and that the five-pairs classification is proved in full. I could not verify these against the code. I recommend checking the hypotheses of the Mathlib congruence lemma against the paper's restatement (characters of order dividing n, n > 2, n | q−1).
- **Corollary 4.6(a):** I did not re-derive the substitution step in full. Its conclusion, that discriminants are equidistributed among cube classes, is consistent with the totals.

**Verdict:** The mathematics is correct apart from a harmless sign typo in Corollary 4.5. I recommend acceptance of these sections after that minor correction.
# Character sums of finite monodromy type: sextic characters of cubic, quartic and quintic polynomials

*Final version, 2026-12-04. The Lean development is pinned at commit `203fa75` (Lean 4.33.1, Mathlib
`0df444a360`); the verification record is `VERIFICATION.md`, the statement-by-statement accounting is
`STATEMENT_SHEET.md`, and the computational support archive is `paperC_support.zip`.*

## Abstract

Let $\chi$ be a multiplicative character of order $m$ of a finite field of $q$ elements, and let $f$ be
monic, squarefree of degree $d$, with $m \nmid d$. The sum $S(f) = \sum_x \chi(f(x))$ is minus the sum of
the $d-1$ Frobenius eigenvalues of a Dirichlet $L$-function. We show that every eigenvalue is the Jacobi
sum $J(\chi,\chi)$ times a root of unity whenever $\|k/m\| < 1/d$ for all $k$ coprime to $m$, for every
$q \equiv 1 \pmod m$. For $p \equiv 1 \pmod m$ the proof is elementary; in general it uses crystalline
cohomology, the condition making every $\chi$-eigenspace of $H^1(y^m = f(x))$ Hodge-pure. For $d \ge 3$
the condition admits exactly five pairs $(m,d)$ — Coxeter's list of finite truncated braid groups.
Katz and Tiep (2025) determined the geometric monodromy group in the quartic and quintic cases, G25 and
G32, and left the cubic cases partial; for $p > d$ we settle the three cubic cases (G8, G4 or G5, G16),
so with their result the five groups are known for every prime $p \nmid m$. Reducing modulo
$1-\zeta_3$, resp. $1-\zeta_5$, turns the sextic, resp. decic, character into the quadratic one; this
identifies $|S(f)|^2/q$ with arithmetic invariants of $y^2 = f(x)$. For cubics it is the number of
rational 3-isogenies; for quartics the number of points $R$ of the Jacobian with $3R$ equal to the difference of the two
points at infinity; for quintics the squared value of a degree-4 character of $\mathrm{Sp}_4(\mathbb{F}_3)$. For
order 10 we determine which unipotent class of $\mathrm{SL}_2(\mathbb{F}_5)$ gives $\varphi_g^{\pm2}$
through a Weil-pairing invariant, and the exact frequencies of all five values. All statements are
checked by exact computation: exhaustive censuses at small $q$, exact enumerations of the finite
reflection groups, and sampled pointwise tests of the pointwise rules.

## 1. Introduction

### 1.1 The theorem

Throughout, $q$ is a power of an odd prime, $m \ge 3$, $q \equiv 1 \pmod m$, and $\chi : \mathbb{F}_q^\times
\to \mu_m$ has order exactly $m$, with $\chi(0) = 0$. Let $\varphi$ be the quadratic character (for even $m$, $\varphi = \chi^{m/2}$), $g(\chi) = \sum_x \chi(x)e_q(x)$ the Gauss sum, and $J = J(\chi,\chi) = \sum_x \chi(x)\chi(1-x)$
the Jacobi sum. For $f \in \mathbb{F}_q[x]$ monic and squarefree of degree $d$, with $m \nmid d$, put

$$
S(f) = \sum_{x \in \mathbb{F}_q}\chi(f(x)), \qquad
L(f,\chi,T) = \exp\Big(\sum_{n\ge 1} S_n(f)T^n/n\Big) = \prod_{i=1}^{d-1}(1-\alpha_iT),
$$

where $S_n(f) = \sum_{x \in \mathbb{F}_{q^n}} \chi(N_{\mathbb{F}_{q^n}/\mathbb{F}_q} f(x))$. By Weil,
$|\alpha_i| = \sqrt{q}$, so $|S(f)| \le (d-1)\sqrt{q}$. We write $\gamma_i = \alpha_i/J$ and
$\beta(f) = S(f)/J = -\sum_i \gamma_i$.

The starting point is an observation of Papers A and B: for quartic $\chi$ and irreducible cubic $f$ one
has $|S(f)| = \sqrt{q}$ exactly. The present paper explains when this kind of collapse can occur, and
what it means arithmetically.

**Theorem A** (roots of unity). *Assume*

$$
(C)\qquad \|k/m\| < 1/d \quad\text{for every } k \in (\mathbb{Z}/m\mathbb{Z})^\times,
$$

*where $\|t\|$ is the distance to the nearest integer. Then, for every $q \equiv 1 \pmod m$, every
squarefree $f$ of degree $d$ and every $i$, $\alpha_i/J(\chi,\chi)$ is a root of unity.*

In particular $S(f) \in J\cdot\mathbb{Z}[\zeta_m]$, and for $m \in \{3,4,6\}$ the number $|S(f)|^2/q$ is a
norm from $\mathbb{Z}[\zeta_m]$, hence an integer. For $d \ge 3$ condition (C) holds exactly for

$$
(m,d) \in \{(4,3),(6,3),(6,4),(6,5),(10,3)\},
$$

which is Coxeter's list of finite quotients $B_d/\langle\langle \sigma_1^k\rangle\rangle$ of the braid
group, $1/d + 1/k > 1/2$, with $k$ the order of $-\zeta_m$. For $d = 2$ it holds for every $m$.

When $p \equiv 1 \pmod m$ the proof is elementary: Stickelberger-type congruences for the determinant of
Frobenius. For general $q$ we use crystalline cohomology of the curve $y^m = f(x)$. Condition (C) says
that every eigenspace of $H^1$ for a faithful character of $\mu_m$ has pure Hodge type $(1,0)$ or
$(0,1)$; Mazur's theorem bounds the $p$-adic valuations of the eigenvalues from below, Poincaré duality
bounds them from above, and the two bounds agree, matching the case $d = 2$.

For the five pairs the paper goes further, and the results below are its substance.

**Theorem B** ($m = 6$, $d = 3$). Let $q \equiv 1 \pmod 6$, $\psi = \chi^2$, and for monic squarefree
cubic $f$ let $E_f : y^2 = f(x)$ and $a_f = q + 1 - \#E_f(\mathbb{F}_q)$. Let $D = \mathrm{disc}(f)$.

(i) If $3 \mid a_f$, then $S(f) = 0$.

(ii) If $3 \nmid a_f$, let $\varepsilon \in \{\pm1\}$ with $\varepsilon \equiv \varphi(-1)a_f \pmod 3$.
If $2D$ is a cube in $\mathbb{F}_q$, then $S(f) = -2\varepsilon\psi(2)J$; otherwise $S(f) = \varepsilon w J$,
where $w$ is the cube root of unity different from $\psi(2)$ and $\bar\psi(D)$.

Consequently $|S(f)|^2/q$ is the number of roots in $\mathbb{F}_q$ of the 3-division polynomial of $E_f$,
i.e. the number of $\mathbb{F}_q$-rational subgroups of order 3. Over all $q^2(q-1)$ monic squarefree
cubics the values $0, 1, 4$ occur exactly $q(q^2-1)/4$, $2q^2(q-1)/3$ and $q(q-1)(q-3)/12$ times.

**Theorem C** ($m = 4$, $d = 3$). Let $q \equiv 1 \pmod 4$. Then $|S(f)|^2 = q$ if and only if $f$ is
irreducible. If $f$ has exactly one root in $\mathbb{F}_q$, then $|S(f)|^2 \in \{0,2q\}$, and
$|S(f)|^2 = 2q$ if and only if $4 \mid \#E_f(\mathbb{F}_q)$. If $f$ splits with roots $r_1,r_2,r_3$, then
$|S(f)|^2 \in \{0,4q\}$, and $|S(f)|^2 = 4q$ if and only if $(r_i-r_j)(r_i-r_k)$ is a nonzero square for
every $i$. The four values occur $q(q-1)(3q+1)/8$, $(q^3-q)/3$, $q(q-1)^2/4$ and $q(q-1)(q-5)/24$ times.

**Theorem D** ($m = 10$, $d = 3$). Let $q \equiv 1 \pmod{10}$, $\chi$ of order 10, and
$\varphi_g = (1+\sqrt5)/2$. Then $|S(f)|^2/q \in \{0, \varphi_g^{-2}, 1, \varphi_g^2, 4\}$; moreover
$S(f) = 0$ iff $5 \mid a_f$, $|S(f)|^2 = q$ iff $a_f \equiv \pm1 \pmod 5$, and
$|S(f)|^2/q \in \{\varphi_g^{-2}, \varphi_g^2, 4\}$ iff $a_f \equiv \pm2 \pmod 5$.

**Theorem E** (monodromy). Let $(m,d)$ be one of the five pairs and $p > d$. The geometric monodromy
group of the lisse sheaf on the space of monic squarefree polynomials of degree $d$ whose Frobenius
traces are $-S(f)$ is a finite complex reflection group generated by reflections of order $k$. It is G25
for $(6,4)$, G32 for $(6,5)$, G8 for $(4,3)$, G16 for $(10,3)$, and G4 or G5 for $(6,3)$. For every $f$,
$\alpha_i/J$ is a root of unity times an eigenvalue of some $g \in G$. In particular
$|S(f)|^2/q \in \{0,1,3,9\}$ for $d = 4$ and $\in \{0,1,3,4,7,16\}$ for $d = 5$.

The quartic and quintic identifications are not new: Katz and Tiep [Katz–Tiep 2025, Theorem 7.2]
determine the geometric monodromy group of the same universal family for $(6,4)$, where they obtain a
group of order 648 (G25 here), and for $(6,5)$, where they obtain ST32 $=$ G32 here. In the cubic cases
they decide only the characteristic-3 instances of $(4,3)$ and $(10,3)$, obtaining ST8 and ST16
respectively, and elsewhere they narrow the possibilities without deciding between them. Theorem E
supplies the three cubic cases for $p > 3$. Together the two papers therefore determine the group in all
five cases for every prime $p \nmid m$, the quartic and quintic cases and the cases $p = 3$ of $(4,3)$
and $(10,3)$ being theirs. The proof of Theorem E in §5 does not use [Katz–Tiep 2025].

**Theorem F** (torsion). Let $m = 6$, $q \equiv 1 \pmod 6$, and $C_f : y^2 = f(x)$.

(i) $d = 3$: $|S(f)|^2/q$ is the number of $\mathbb{F}_q$-rational subgroups of order 3 of $E_f = C_f$.

(ii) $d = 4$: $|S(f)|^2/q = \#\{R \in E_f(\mathbb{F}_q) : 3R = [\infty_- - \infty_+]\}$, where
$E_f = \mathrm{Jac}(C_f)$ and $\infty_\pm$ are the two points at infinity.

(iii) $d = 5$ and $p \ne 5$: $|S(f)|^2/q = |\chi_4(\mathrm{Frob} \mid J_f[3])|^2$, where
$J_f = \mathrm{Jac}(C_f)$, Frobenius is viewed in $\mathrm{Sp}(J_f[3]) \cong \mathrm{Sp}_4(\mathbb{F}_3)$,
and $\chi_4$ is a character of degree 4 of $\mathrm{Sp}_4(\mathbb{F}_3)$.

For $m = 10$, $d = 3$, $q \equiv 1 \pmod{10}$ and $p \ne 3$:
$|S(f)|^2/q = |\mathrm{tr}\,\rho(\mathrm{Frob} \mid E_f[5])|^2$ for the lift
$\rho : \mathrm{SL}_2(\mathbb{F}_5) \cong 2I \subset \mathrm{GL}_2(\mathbb{C})$ determined by $\chi$. In
particular, for $p \ne 3$, $|S(f)|^2 = 4q$ iff Frobenius acts as $\pm1$ on $E_f[5]$. Theorem G makes
$\rho$ explicit.

**Theorem G** (order 10: the two unipotent classes, and exact counts). Let $q \equiv 1 \pmod{10}$,
$\chi$ of order 10, and $f$ a monic squarefree cubic with $a_f \equiv 2\varepsilon \pmod 5$,
$\varepsilon = \pm1$. Put $\zeta = e^{2\pi i/5}$ and define $\iota_\chi : \mu_5(\mathbb{F}_q) \to
\mu_5(\mathbb{C})$ by $\chi^2(y) = \iota_\chi(y^{(q-1)/5})$, and $\zeta_\chi = \iota_\chi^{-1}(\zeta) \in
\mathbb{F}_q$. Let $e_5$ be the Weil pairing on $E_f[5]$, and let $w = e_5(Q, \varepsilon
\mathrm{Frob}(Q)) \in \mu_5(\mathbb{F}_q)$, where $Q \in E_f[5]$ is any point with
$\varepsilon\mathrm{Frob}(Q) \ne Q$ ($w = 1$ if there is none). If $p \ne 3$, then

$$
\frac{|S(f)|^2}{q} = \big|\iota_\chi(w)+\iota_\chi(w)^{-1}\big|^2 =
\begin{cases}
4 & \text{if } \mathrm{Frob}=\varepsilon \text{ on } E_f[5],\\
\varphi_g^{-2} & \text{if } w \in \{\zeta_\chi,\zeta_\chi^{-1}\},\\
\varphi_g^{2} & \text{if } w \in \{\zeta_\chi^{2},\zeta_\chi^{-2}\}.
\end{cases}
$$

Equivalently: in a basis $P,Q$ of $E_f[5]$ with $e_5(P,Q) = \zeta_\chi$ and
$\varepsilon\mathrm{Frob} = \begin{pmatrix}1&b\\0&1\end{pmatrix}$, $b \ne 0$, the value is
$\varphi_g^{-2}$ if $b$ is a nonzero square mod 5 and $\varphi_g^2$ otherwise. Moreover, among the
$q^2(q-1)$ monic squarefree cubics the values occur

$$
N_0 = \frac{q(q^2-1)}{4},\quad
N_{\varphi_g^{-2}} = N_{\varphi_g^{2}} = \frac{q(q-1)^2}{5},\quad
N_1 = \frac{q(q^2-1)}{3},\quad
N_4 = \frac{q(q-1)(q-11)}{60}.
$$

times, for every $q \equiv 1 \pmod{10}$. For $p = 3$ the pointwise identification with $E_f[5]$ is not
proved; the counts nevertheless hold, by Theorem D and the second moment (§7.4).

Theorem A is §3; Theorems B–D are §4, with the $m = 6$ congruences for $d = 4,5$ in §4.4; Theorem E is
§5, Theorem F §6 and Theorem G §7. The finite group-theoretic inputs are exact enumerations over
explicit integral matrix groups (§5, §6), not numerical evidence.

### 1.2 What is formalised

The Lean 4 development accompanying the paper (`PaperCS/`, Mathlib `0df444a360`, Lean 4.33.1) checks:

1. The definition of the character sum $S(f)$ and of condition (C), and the classification of Lemma 2.6:
for $d \ge 3$, (C) holds exactly for the five pairs, proved in full, not by enumeration of a finite
range — the three counterexample families ($m$ odd, $4 \mid m$, $m \equiv 2 \bmod 4$) are handled by
explicit units.
2. The Jacobi-sum arithmetic: $J(\chi,\chi)J(\chi^{-1},\chi^{-1}) = q$ for nontrivial $\chi$ with
$\chi^2 \ne 1$; $g(\chi)^3 = \chi(-1)qJ(\chi,\chi)$ for $\chi$ of order 3; and the congruence
$J(\chi,\psi) = -1 + z(\mu-1)^2$ with $z \in \mathbb{Z}[\mu]$, for characters of order dividing $n$,
$n > 2$, $n \mid q-1$, and $\mu$ a primitive $n$-th root. These are the identities behind Proposition
2.4 and Lemma 2.5; the Lean proofs are the Mathlib proofs of the corresponding general statements,
restated at the paper's level.
3. The value-set arithmetic of §4.1 and §4.4: for an Eisenstein integer $z = a+b\omega$ with norm
$a^2-ab+b^2 \le 4$, the norm lies in $\{0,1,3,4\}$; the Löschian numbers up to 9 are $\{0,1,3,4,7,9\}$.
4. The counting identities of Theorems B and C: $N_1 + 4N_4 = q(q-1)^2$ and
$N_1 + 2N_2 + 4N_4 = q(q-1)^2$, as identities between the closed forms, together with the total
$q^2(q-1)$.

No numbered theorem of the paper is formalised in full. In particular the $L$-function, the Frobenius
eigenvalues, the crystalline and étale cohomology, the monodromy groups and the moduli of elliptic curves
are not available in the pinned Mathlib, and none of Theorems A–G appears in Lean as stated.

### 1.3 What is not formalised

The cohomological inputs — Mazur's theorem and the crystalline Lefschetz formula of §3.2, Weil II,
nearby cycles and purity in §5–§7 — are used as standard results and are not formalised. The finite
reflection groups G4, G8, G16, G25, G32 and their stable lattices are handled by exact computation in
Python (§5, §6), not in Lean; the computations are reproducible from the support archive, and the paper
treats them as computer-verified lemmas. The arithmetic identifications of Theorems B, F and G are proved
in prose and checked numerically, but have no formal counterpart. Section 10 states what the paper does
not claim.

## 2. Setup and statements

### 2.1 Characters, Gauss and Jacobi sums, the L-function

For monic $h \in \mathbb{F}_q[x]$ put $\Psi(h) = \chi(\mathrm{Res}(h,f))$. This is completely
multiplicative, vanishes iff $\gcd(h,f) \ne 1$, and for a monic irreducible $h$ of degree $k$ with root
$\theta$ it equals $\chi(N_{\mathbb{F}_{q^k}/\mathbb{F}_q} f(\theta))$. Comparing Euler products,

$$
L(f,\chi,T) = \sum_{h\ \text{monic}}\Psi(h)T^{\deg h} = \sum_{n\ge0}A_nT^n,
\qquad A_n = \sum_{\deg h = n}\Psi(h).
$$

Let $B = \mathbb{F}_q[x]/(f) \cong \prod_j \mathbb{F}_{q^{d_j}}$, and write $\bar h$ for the image of $h$
in $B$. Since $\mathrm{Res}(h,f) = (-1)^{d\deg h}N_B(\bar h)$,

$$
\Psi(h) = \chi\big((-1)^{d\deg h}\big)\,\chi(N_B\bar h).
$$

For $n \ge d$ the residues of monic $h$ of degree $n$ run over $B$, each $q^{n-d}$ times, so $A_n = 0$
because $\chi \circ N_B$ is a nontrivial character of $B^\times$. Hence $L$ is a polynomial of degree
$\le d-1$ with coefficients in $\mathbb{Z}[\zeta_m]$.

**Proposition 2.1** (Weil). If $m \nmid d$, then $L(f,\chi,T)$ has degree exactly $d-1$ and all its
reciprocal roots satisfy $|\alpha_i| = \sqrt{q}$ in every complex embedding of
$\mathbb{Q}(\zeta_m,\alpha_1,\dots,\alpha_{d-1})$.

This is Weil's theorem for the curve $y^m = f(x)$. Every embedding is covered because the conjugates of
$L(f,\chi,T)$ are the $L(f,\chi^k,T)$ for $k \in (\mathbb{Z}/m)^\times$, and $\chi^k$ again has order $m$.

**Lemma 2.2** (Euler). For $0 \le i \le d-1$, $\mathrm{Tr}_{B/\mathbb{F}_q}(x^i/f'(x))$ is $0$ for $i < d-1$
and $1$ for $i = d-1$. Hence the coefficient of $x^{d-1}$ of the reduced representative of $b \in B$ is
$\ell(b) = \mathrm{Tr}_{B/\mathbb{F}_q}(b/f'(x))$.

**Lemma 2.3** (Stickelberger–Pellet). $\varphi(D) = (-1)^{d-r}$, where $r$ is the number of irreducible
factors of $f$.

**Proposition 2.4** (determinant formula). If $m \nmid d$, then

$$
\det(f) := \prod_{i=1}^{d-1}\alpha_i = (-1)^{d-1}\varphi(D)\chi(\mathrm{Res}(f,f'))\,
\frac{g(\chi)^d}{g(\chi^d)},
$$

where $\mathrm{Res}(f,f') = \prod_{f(\rho)=0} f'(\rho) = (-1)^{d(d-1)/2}D$.

*Proof.* We have $\det(f) = (-1)^{d-1}A_{d-1}$. By the Euler product of §2.1 (the sign is
$\chi((-1)^{d(d-1)}) = 1$) and Lemma 2.2,

$$
A_{d-1} = \sum_{b\in B,\ \ell(b)=1}\Psi_B(b), \qquad \Psi_B = \chi\circ N_B.
$$

For $c \in \mathbb{F}_q$, $\sum_{\ell(b)=c}\Psi_B(b) = \Psi_B(c)A_{d-1} = \chi^d(c)A_{d-1}$, and
$\sum_b \Psi_B(b) = 0$, so $\sum_{\ell(b)=0}\Psi_B(b) = -A_{d-1}\sum_{c \ne 0}\chi^d(c) = 0$. Hence

$$
G_B := \sum_b \Psi_B(b)e_q(\ell(b)) = A_{d-1}\,g(\chi^d).
$$

On the other hand, substituting $b = f'(x)u$ (a unit, since $f$ is squarefree) gives
$G_B = \Psi_B(f'(x))\sum_u \Psi_B(u)e_q(\mathrm{Tr}_B u)$. The last sum factors over
$B \cong \prod_j \mathbb{F}_{q^{d_j}}$, and by Hasse–Davenport each factor is
$g_{q^{d_j}}(\chi \circ N) = -(-g(\chi))^{d_j}$. The product is $(-1)^{d+r}g(\chi)^d$, and
$\Psi_B(f') = \chi(\prod_\rho f'(\rho))$. Finally $(-1)^{d+r} = \varphi(D)$ by Lemma 2.3. $\square$

For $\chi^d \ne 1$ put $J_d(\chi) = \sum_{x_1+\dots+x_d=1} \chi(x_1)\cdots\chi(x_d)$. Then
$g(\chi)^d = J_d(\chi)g(\chi^d)$ and $J_2 = J$. By Hasse–Davenport, if
$\chi = \chi_0 \circ N_{\mathbb{F}_q/\mathbb{F}_p}$ for a character $\chi_0$ of $\mathbb{F}_p^\times$
(automatic when $m \mid p-1$), then

$$
J(\chi,\chi) = -(-J(\chi_0,\chi_0))^e, \qquad
\frac{g(\chi)^d}{g(\chi^d)} = \pm J_d(\chi_0)^e.
$$

Now let $p \equiv 1 \pmod m$ and let $\chi_0$ have order $m$ on $\mathbb{F}_p^\times$. For each
$r \in (\mathbb{Z}/m)^\times$ there is a unique prime $\mathfrak{p}_r$ of $\mathbb{Z}[\zeta_m]$ above $p$
with $\chi_0(y) \equiv y^{r(p-1)/m} \pmod{\mathfrak{p}_r}$, the residue field being $\mathbb{F}_p$; and
$p\mathbb{Z}[\zeta_m] = \prod_r \mathfrak{p}_r$, with complex conjugation mapping $\mathfrak{p}_r$ to
$\mathfrak{p}_{-r}$. We always represent $r$ by an integer $0 < r < m$.

**Lemma 2.5** (reduction). Let $d \ge 2$ with $m \nmid d$, and $0 < r < m$ with $\gcd(r,m) = 1$. Then
$J_d(\chi_0) \notin \mathfrak{p}_r$ if $r/m \ge (d-1)/d$, and $J_d(\chi_0) \in \mathfrak{p}_r$ otherwise.
In particular $J(\chi_0,\chi_0) \notin \mathfrak{p}_r$ iff $r > m/2$, and then
$J \in \mathfrak{p}_{m-r}$ with $v_{\mathfrak{p}_{m-r}}(J) = 1$.

*Proof.* Put $a = r(p-1)/m$, so $0 < a < p-1$. Modulo $\mathfrak{p}_r$,
$J_d(\chi_0) \equiv \sum_{x_1+\dots+x_d=1}\prod_i x_i^a = \sum_{x_1,\dots,x_{d-1}}x_1^a\cdots x_{d-1}^a(1-s)^a$
with $s = \sum_{i<d}x_i$. Expand $(1-s)^a$ by the multinomial theorem and use $\sum_{x \in \mathbb{F}_p}x^k = -1$
if $k > 0$ and $(p-1) \mid k$, and $0$ otherwise. A monomial $\prod_{i<d}x_i^{a+j_i}$ with $\sum j_i \le a$
survives only if $a+j_i \equiv 0 \pmod{p-1}$ for every $i$. Since $a \le a+j_i \le 2a < 2(p-1)$, this
forces $j_i = p-1-a$ for all $i$, which is possible iff $(d-1)(p-1-a) \le a$, i.e.
$r/m \ge (d-1)/d$; in that case the sum is
$(-1)^{d-1}(-1)J_0\,a!/((a-J_0)!(p-1-a)!)^{d-1}$ with $J_0 = (d-1)(p-1-a)$, which is nonzero mod $p$
because all factorials are of integers $< p$. Otherwise it is 0. For the last sentence: $|J|^2 = p$ in
every embedding, so $N_{\mathbb{Q}(\zeta_m)/\mathbb{Q}}(J) = p^{\varphi(m)/2}$; moreover
$J \in \mathfrak{p}_r$ exactly for the $\varphi(m)/2$ classes $r < m/2$, hence $J$ has valuation exactly
1 at each of them. $\square$

### 2.2 Condition (C) and the list

**Lemma 2.6** (the list). Let $d \ge 3$ and $m \ge 3$. Condition (C) holds if and only if
$(m,d) \in \{(4,3),(6,3),(6,4),(6,5),(10,3)\}$. For $d = 2$ it holds for every $m \ge 3$.

*Proof.* If $m$ is odd, $k = (m-1)/2$ is a unit and $\|k/m\| = (m-1)/(2m) \ge 1/3$, so (C) fails for
$d \ge 3$. If $m = 4n$ with $n \ge 2$, then $k = 2n-1$ is a unit and $\|k/m\| \ge 3/8$. If $m = 2n$ with
$n \ge 7$ odd, then $k = n-2$ is an odd unit and $\|k/m\| = (n-2)/(2n) \ge 1/3$. The remaining even $m$
are $2,4,6,10$; for $m \ge 3$ these are $4,6,10$, where the largest values of $\|k/m\|$ are $1/4$, $1/6$
and $3/10$, giving $d = 3$; $d \in \{3,4,5\}$; and $d = 3$. For $d = 2$ we have $\|k/m\| < 1/2$ because
$\gcd(k,m) = 1$ and $m \ge 3$. $\square$

The list is Coxeter's: $B_n/\langle\langle\sigma_1^k\rangle\rangle$ is finite iff $1/n + 1/k > 1/2$
[Coxeter 1957]. With $n = d$ and $k$ the order of $-\zeta_m$, the five pairs are exactly the solutions.
No novelty is claimed for the list; the content of Lemma 2.6 is the elementary equivalence with (C).

### 2.3 The remaining statements

Theorems B–G are stated in §1.1. The finite-group lemmas used in their proofs are stated where they are
used, with the scripts that verify them.

## 3. How the proof goes

### 3.1 Theorem A when p ≡ 1 (mod m)

Let $K$ be the Galois closure over $\mathbb{Q}$ of
$\mathbb{Q}(\zeta_m,\alpha_1,\dots,\alpha_{d-1})$ and let $c$ be complex conjugation. The $\alpha_i$ are
algebraic integers: they are the roots of the reversed polynomial $X^{d-1} + A_1X^{d-2} + \dots +
A_{d-1}$, monic with coefficients in $\mathbb{Z}[\zeta_m]$. By Proposition 2.1, $c(\alpha_i) = q/\alpha_i$,
and also $c(J) = q/J$.

**Step 1: every conjugate of $\gamma_i$ has absolute value 1.** Let $\tau \in \mathrm{Gal}(K/\mathbb{Q})$
act on $\zeta_m$ by $\zeta_m \mapsto \zeta_m^k$. Applying $\tau$ to the coefficients of $L(f,\chi,T)$
gives $L(f,\chi^k,T)$, so $\tau(\alpha_i)$ is a reciprocal root of $L(f,\chi^k,T)$, of absolute value
$\sqrt{q}$ by Proposition 2.1; and $\tau(J) = J(\chi^k,\chi^k)$ also has absolute value $\sqrt{q}$. By
Kronecker's theorem it therefore suffices to show that $\gamma_i$ is an algebraic integer. Since
$J\bar J = q$, $J$ is a unit away from $p$, so only primes above $p$ matter.

**Step 2, $p \equiv 1 \pmod m$.** Write $\chi = \chi_0 \circ N_{\mathbb{F}_q/\mathbb{F}_p}$. By
Proposition 2.4, $\det(f) = \eta J_d(\chi_0)^e$ and $J = \pm J(\chi_0,\chi_0)^e$ with $\eta$ a root of
unity. Let $r$ satisfy $r > m/2$. Then $(m-r)/m = \|r/m\| < 1/d$ by (C), i.e. $r/m > (d-1)/d$, so Lemma
2.5 shows that both $J$ and $\det(f)$ are $\mathfrak{p}_r$-units. Let $P$ be a prime of $K$ above $p$,
lying over $\mathfrak{p}_r$.

If $r > m/2$ then $v_P(\det f) = 0$, and since the $\alpha_i$ are integral, $v_P(\alpha_i) = 0$ for all
$i$; also $v_P(J) = 0$, so $v_P(\gamma_i) = 0$. If $r < m/2$ then $c(P)$ lies over
$\mathfrak{p}_{-r} = \mathfrak{p}_{m-r}$, with $m-r > m/2$, hence
$v_P(\alpha_i) = v_P(q) - v_P(c(\alpha_i)) = v_P(q) - v_{c(P)}(\alpha_i) = v_P(q)$, and in the same way
$v_P(J) = v_P(q)$. Again $v_P(\gamma_i) = 0$. Thus $\gamma_i$ is a unit at every prime, and Step 1
finishes the proof. $\square$

### 3.2 Theorem A in general: the crystalline argument

Let $q = p^e \equiv 1 \pmod m$, so $p \nmid m$, $W = W(\mathbb{F}_q)$, $K_0 = W[1/p]$, and let $\sigma$ be
the automorphism of $W$ lifting $x \mapsto x^p$. Teichmüller lifting identifies $\mu_m(\mathbb{F}_q)$ with
$\mu_m(W)$, and $\sigma(\zeta) = \zeta^p$. Let $\omega : \mathbb{F}_q^\times \to \mu_m(W)$ be the
Teichmüller lift of $y \mapsto y^{(q-1)/m}$, and for $j \in \mathbb{Z}/m$ let
$\theta_j : \mu_m(W) \to W$, $\zeta \mapsto \zeta^j$.

Let $X$ be the smooth projective curve over $\mathbb{F}_q$ with affine model $y^m = f(x)$, with $\mu_m$
acting by $[\zeta](x,y) = (x,\zeta y)$. Lift $f$ to a monic $\tilde f \in W[x]$. Its discriminant is a
unit, and since $p \nmid m$ the smooth projective model $\tilde X$ of $y^m = \tilde f(x)$ is smooth and
proper over $W$, with a lifted $\mu_m$-action: the branch locus, the roots of $\tilde f$ and $\infty$, is
étale over $W$ and the ramification is tame. Put

$$
H = H^1_{\mathrm{cris}}(X/W) \cong H^1_{\mathrm{dR}}(\tilde X/W), \qquad
\mathrm{Fil}^1 = H^0(\tilde X,\Omega^1)\subset H.
$$

Then $H$ is free of rank $2g$, $\mathrm{Fil}^1$ is a direct summand, and $\mu_m$ acts on both by
pull-back. Since $m \in W^\times$, $H = \bigoplus_j H_j$ with $H_j = \{x : [\zeta]^*x = \zeta^j x\}$, and
$\mathrm{Fil}^1_j = \mathrm{Fil}^1 \cap H_j$ is a direct summand of $H_j$. Let $\Phi$ be the crystalline
Frobenius ($\sigma$-semilinear). We use four standard facts.

(F1) Mazur: $\Phi(\mathrm{Fil}^1) \subseteq pH$. For curves this is elementary: a local lift $\tilde\varphi$
of Frobenius satisfies $\tilde\varphi^*t = t^p + p\delta(t)$, so $\tilde\varphi^*(dt) \in p\Omega^1$.

(F2) Equivariance: $\Phi \circ [\zeta]^* = [\zeta]^* \circ \Phi$, hence $\Phi(H_j) \subseteq H_{pj}$: for
$x \in H_j$, $[\zeta]^*\Phi x = \Phi(\zeta^j x) = \sigma(\zeta^j)\Phi x = \zeta^{pj}\Phi x$.

(F3) Duality: the cup product $H \times H \to H^2_{\mathrm{cris}} \cong W$ is perfect,
$\mu_m$-invariant, and satisfies $\langle \Phi x,\Phi y\rangle = p\sigma\langle x,y\rangle$. So $H_j$ and
$H_{-j}$ are in perfect duality and $\langle \tilde\Phi^e x, \tilde\Phi^e y\rangle = q\langle x,y\rangle$.

(F4) Lefschetz: for $\zeta \in \mu_m$ and $n \ge 1$,
$\mathrm{tr}([\zeta]^*\tilde\Phi^{en} \mid H) = 1 + q^n - \#\mathrm{Fix}(F^n \circ [\zeta])$, the
Lefschetz fixed-point formula for the graph of $F^n \circ [\zeta]$, which meets the diagonal
transversally; crystalline cohomology is a Weil cohomology, and for an endomorphism of the $H^1$ of a
curve the crystalline and $\ell$-adic characteristic polynomials agree (Katz–Messing, applied to
$\mathrm{Jac}\,X$ with its $\mu_m$-action).

**Lemma 3.1.** Let $j \in (\mathbb{Z}/m)^\times$. Then $H_j$ has rank $d-1$, and
$\det(1 - \tilde\Phi^e T \mid H_j) = L(f,\chi_j,T)$, where $\chi_j = \theta_j \circ \omega$.

*Proof.* Let $F^n \circ [\zeta](x,y) = (x^{q^n}, \zeta y^{q^n})$. Its fixed points with $y \ne 0$ are the
$(x,y)$ with $x \in \mathbb{F}_{q^n}$, $y^m = f(x)$ and $y^{q^n-1} = \zeta^{-1}$. As
$y^{q^n-1} = f(x)^{(q^n-1)/m} = (Nf(x))^{(q-1)/m}$, there are
$m\cdot\#\{x \in \mathbb{F}_{q^n} : \omega(Nf(x)) = \zeta^{-1}\}$ of them. The fixed points with $y = 0$
and those at infinity contribute a function of $\zeta$ that is constant on cosets of
$\mu_{m/\gcd(m,d)} \ne 1$ (as are the terms $1+q^n$), so its $\theta_j$-component vanishes. Projecting
(F4) to $H_j$ with the idempotent $(1/m)\sum_\zeta \zeta^{-j}[\zeta]^*$ gives

$$
\mathrm{tr}(\tilde\Phi^{en}\mid H_j) = -\sum_\zeta \zeta^{-j}\#\{x : \omega(Nf(x))=\zeta^{-1}\}
= -\sum_{x\in\mathbb{F}_{q^n}}\chi_j(Nf(x)) = -S_n(f;\chi_j).
$$

So $\det(1-\tilde\Phi^e T \mid H_j) = \exp(\sum_n S_n(f;\chi_j)T^n/n) = L(f,\chi_j,T)$. Since
$\tilde\Phi^e$ is injective, the degree of the left side is the rank of $H_j$, and the right side has
degree $d-1$ with nonzero roots. $\square$

For $j \in (\mathbb{Z}/m)^\times$ with $0 < j < m$, $\mathrm{Fil}^1_j$ has rank
$\lceil (m-j)d/m\rceil - 1$: a basis is the $x^b\,dx/y^{m-j}$ with $0 \le b \le \lceil (m-j)d/m\rceil - 2$,
because $[\zeta]^*(dx/y^a) = \zeta^{-a}dx/y^a$. Under (C), either $j/m > 1-1/d$ and
$\mathrm{Fil}^1_j = 0$, or $j/m < 1/d$ and $\mathrm{Fil}^1_j = H_j$. Put $\tau(j) = 1$ in the second case
and $\tau(j) = 0$ in the first. Since $1/d \le 1/2$, $\tau(j) = 1$ iff $j/m < 1/2$; in particular $\tau$
does not depend on $d$, and $\tau(-j) = 1-\tau(j)$. Let $A(j) = \#\{0 \le i < e : \tau(p^ij) = 1\}$.

**Theorem 3.2.** Assume (C), $m \nmid d$, $q \equiv 1 \pmod m$. Let $\iota$ be an embedding into
$\overline{K}_0$ of the field generated over $\mathbb{Q}$ by $\zeta_m$ and $\alpha_1,\dots,\alpha_{d-1}$, and
$j \in (\mathbb{Z}/m)^\times$ the class with $\iota \circ \chi = \chi_j$ on $\mu_m$. Normalise $v(p) = 1$. Then $v(\iota(\alpha_i)) = A(j)$ for every $i$, and $v(\iota(J(\chi,\chi))) = A(j)$.

*Proof.* The coefficients of $L(f,\chi,T)$ are polynomials in the values of $\chi$, so $\iota$ maps them
to those of $L(f,\chi_j,T)$. By Lemma 3.1 the $\iota(\alpha_i)$ are therefore the eigenvalues of
$\tilde\Phi^e$ on $H_j$. Write $\tilde\Phi^e|_{H_j}$ as the composite of the maps
$\Phi : H_{p^ij} \to H_{p^{i+1}j}$, $0 \le i < e$ (F2). If $\tau(p^ij) = 1$ then
$H_{p^ij} = \mathrm{Fil}^1_{p^ij}$, so by (F1) this map lands in
$pH \cap H_{p^{i+1}j} = pH_{p^{i+1}j}$. Hence $\tilde\Phi^e|_{H_j} = p^{A(j)}\Psi$ for a $W$-linear
endomorphism $\Psi$ of $H_j$, and every eigenvalue has $v \ge A(j)$. The same argument for $-j$ gives
$v \ge A(-j) = e-A(j)$ for the eigenvalues on $H_{-j}$. By (F3) these are the $q/\iota(\alpha_i)$. So
$v(\iota(\alpha_i)) \le A(j)$, and equality holds.

For $J$ take $d = 2$ and $f_2 = x(x-1)$, for which (C) holds and $\tau$ is the same function. Since
$S(f_2) = \sum_x \chi(x)\chi(x-1) = \chi(-1)J$, the single eigenvalue is $-\chi(-1)J$, and the first part
gives $v(\iota(J)) = A(j)$. $\square$

**Remark 3.3.** (1) For $p \equiv 1 \pmod m$, $A(j) \in \{0,e\}$, and Theorem 3.2 is the valuation
statement of §3.1; Lemma 2.5 is the corresponding Stickelberger congruence. For $p \equiv -1 \pmod m$,
$A(j) = e/2$ for every $j$, so $L(f,\chi,T)$ is supersingular. In the five cases these are the only
possibilities except for $m = 10$, $p \equiv \pm3 \pmod{10}$; there the orbit of $j$ is all of
$(\mathbb{Z}/10)^\times$, half of it has $\tau = 1$, and again $A(j) = e/2$. So for $p \not\equiv 1
\pmod m$ the $\chi$-part is supersingular in the five cases.

(2) No condition $p > d$ is needed for Theorem A. For example it holds for $(4,3)$ over
$\mathbb{F}_9$ and $\mathbb{F}_{81}$, and for $(10,3)$ over $\mathbb{F}_{81}$.

(3) Without (C) the argument still gives a lower and an upper bound for the slopes, from the classes
$p^ij$ along the Frobenius orbit for which $H_{p^ij}$ is Hodge-pure. When some $H_{p^ij}$ in the orbit
has mixed Hodge type the two bounds need not coincide, and the ratio $\alpha_i/J$ need not be a root of
unity; for $(5,3)$, $(7,3)$, $(8,3)$ and $(12,3)$ the working notes' tests exhibit this.

(4) The only inputs that are not elementary are (F1)–(F4). Of these (F4) is the one to check most
carefully: we need the trace of $[\zeta]^*\tilde\Phi^{en}$, not only of $\tilde\Phi^{en}$, to be computed
by the fixed-point formula. Equivalently, the crystalline and $\ell$-adic realisations of the twisted
forms of $X$ by $\mu_m$-cocycles have the same zeta function.

**Proof of Theorem A.** By Theorem 3.2, $\gamma_i = \alpha_i/J$ is integral at every prime above $p$,
and by §3.1 Step 1 it is a unit away from $p$ as well; all its conjugates have absolute value 1, so
Kronecker's theorem makes it a root of unity. $\square$

**Corollary 3.4.** Under the hypotheses of Theorem A: (i) $\beta(f) = S(f)/J \in \mathbb{Z}[\zeta_m]$ and
$\prod_i(X-\gamma_i) \in \mathbb{Z}[\zeta_m][X]$; (ii) for $m \in \{3,4,6\}$, $|S(f)|^2/q =
N_{\mathbb{Q}(\zeta_m)/\mathbb{Q}}(\beta)$ is an integer $\le (d-1)^2$, a sum of two squares if $m = 4$
and of the form $a^2+ab+b^2$ if $m = 6$; (iii) for $m = 10$, $|S(f)|^2/q$ lies in
$\mathbb{Z}[\varphi_g]$.

**Remark 3.5** (why it works). Condition (C) says that for every embedding the $\chi$-eigenspace of
$H^1(y^m = f(x))$ has Hodge type purely $(1,0)$ or purely $(0,1)$. Equivalently, the Deligne–Mostow
exponents $\mu_i$ (here all $\langle k/m\rangle$ at the $d$ roots and $\langle -dk/m\rangle$ at $\infty$)
sum to 1 for one of $\chi^k,\chi^{-k}$; the period map is then constant. Over $\bar{\mathbb{Q}}$ the
corresponding abelian subvariety of the Jacobian is isogenous to a power of a fixed CM abelian variety,
and everything varies through a finite group. Our proof turns this into a finite-field statement via
Stickelberger-type valuations ($p \equiv 1 \bmod m$) or via Mazur's theorem (in general). Theorem 3.2,
applied over all $\mathbb{F}_{q^n}$, is also the starting point of the monodromy computation of §5: it
gives finiteness of the geometric monodromy group (Lemma 5.1) and excludes elements of order $p$ (Lemma
5.3).

### 3.3 The five cases: what remains to be done

For each of the five pairs, Theorem A reduces every question about $S(f)$ to a question about the rooted
values of $\beta(f) = -(\gamma_1+\dots+\gamma_{d-1})$ in $\mathbb{Z}[\zeta_m]$. Two further inputs
identify the values:

1. **The determinant**, which pins down the product $\gamma_1\cdots\gamma_{d-1} =
\det(f)/J^{d-1}$ up to a congruence (§4.1–§4.3), and the **congruences** $\chi \equiv \varphi$ modulo
$1-\zeta_3$, resp. $1+i$, resp. $1-\zeta_5$, which pin the image of $\beta$ in the residue field.

2. **Finiteness of the geometric monodromy** (§5), which says that the $\gamma_i$ run through the
eigenvalues of the finite reflection group $G$, so that only the values $|\mathrm{tr}\,g|^2$ for $g \in G$
can occur.

For $(6,3)$ these two inputs suffice for a complete evaluation (Theorem B); for $(4,3)$ and $(10,3)$ the
group is too large for a pointwise evaluation but the value set and the congruences determine everything
(Theorems C, D). Torsion (§6) and the Weil pairing (§7) identify the values arithmetically.

## 4. The five cases: value sets and exact counts

### 4.1 Sextic characters of cubics

Throughout this subsection $m = 6$, $d = 3$, $q \equiv 1 \pmod 6$, $\omega = \zeta_3$, $\psi = \chi^2$ (a
cubic character), $\varphi = \chi^3$, $J' = J(\bar\psi,\bar\psi)$, and
$a_f = -\sum_x \varphi(f(x))$.

**Lemma 4.1.** $\det(f)/J^2 = \psi(2)\bar\psi(D)$.

*Proof.* By Proposition 2.4 with $d = 3$ and $\mathrm{Res}(f,f') = -D$,
$\det(f) = \varphi(D)\chi(-D)g(\chi)^3/g(\varphi)$. With $J = g(\chi)^2/g(\psi)$ this gives
$\det(f)/J^2 = \varphi(D)\chi(-D)g(\psi)^2/(g(\chi)g(\varphi))$. The Hasse–Davenport product formula for
$m = 2$ reads $g(\chi)g(\chi\varphi) = \bar\chi(4)g(\chi^2)g(\varphi)$. Here $\chi\varphi = \bar\psi$ and
$g(\psi)g(\bar\psi) = q$, so $g(\psi)^2/(g(\chi)g(\varphi)) = \chi(4)q/g(\varphi)^2 = \chi(4)\varphi(-1)$.
Since $\varphi\chi = \chi^4 = \bar\psi$, $\varphi(-1) = \chi(-1)$ and $\chi(4) = \psi(2)$, we get
$\varphi(D)\chi(-D)\chi(4)\varphi(-1) = \bar\psi(-D)\psi(2) = \psi(2)\bar\psi(D)$. $\square$

**Lemma 4.2** (value set). $\beta(f) \in \{0\} \cup \mu_6 \cup 2\mu_6$, and $\gamma_1,\gamma_2 \in \mu_{12}$.

*Proof.* By Corollary 3.4, $\beta \in \mathbb{Z}[\omega]$ and $N(\beta) \le 4$, so
$N(\beta) \in \{0,1,3,4\}$. Suppose $N(\beta) = 3$ and put $u = \gamma_2/\gamma_1$. Then $|1+u|^2 = 3$, so
$u = e^{\pm i\pi/3}$, and $(\gamma_1e^{\pm i\pi/6})^2 = \gamma_1^2u = \gamma_1\gamma_2 \in \mu_3$ by Lemma
4.1. Hence $\gamma_1e^{\pm i\pi/6} \in \mu_6$ and $\beta = -\gamma_1(1+u) = -\sqrt3\gamma_1e^{\pm i\pi/6}
\in \sqrt3\mu_6$. This is impossible, because $\sqrt3 \notin \mathbb{Q}(\omega) = \mathbb{Q}(\sqrt{-3})$.
For the second claim: if $N(\beta) = 4$ then $\gamma_1 = \gamma_2 = -\beta/2 \in \mu_6$; if $N(\beta) = 1$
then $u = \omega^{\pm1}$ and $\gamma_1 = -\beta/(1+u) \in \mu_6$; if $\beta = 0$ then
$\gamma_1^2 = -\gamma_1\gamma_2 \in -\mu_3$. $\square$

**Lemma 4.3** (congruence mod $1-\omega$). For every $d$ covered by Theorem A with $m = 6$,
$\beta(f) \equiv -\varphi(-1)\sum_x \varphi(f(x)) \pmod{1-\omega}$. For $d = 3$ this reads
$\beta(f) \equiv \varphi(-1)a_f$.

*Proof.* Every element of $\mu_3$ is $\equiv 1$ modulo $1-\omega$, so
$\chi(y) = \varphi(y)\bar\psi(y) \equiv \varphi(y)$. Hence $S(f) \equiv \sum_x \varphi(f(x))$ and
$J \equiv J(\varphi,\varphi) = -\varphi(-1)$. $\square$

**Lemma 4.4** (congruence mod 2). For every $d$ covered by Theorem A with $m = 6$,
$\beta(f) \equiv \psi(2)\sum_x \bar\psi(f(x)) \pmod 2$. For $d = 3$,
$\beta(f) \equiv \psi(2) + \bar\psi(D) \pmod 2$.

*Proof.* Modulo 2 we have $-1 \equiv 1$, so $\chi(y) = \varphi(y)\bar\psi(y) \equiv \bar\psi(y)$. Hence
$S \equiv T := \sum_x \bar\psi(f(x))$ and $J \equiv J'$. The involution $x \mapsto 1-x$ of
$\mathbb{F}_q$ has the single fixed point $1/2$, so $J' \equiv \bar\psi(1/4) = \bar\psi(2) \pmod 2$; in
particular $J'$ is a unit mod 2 and $\beta \equiv T/J' \equiv \psi(2)T$.

For $d = 3$ compute $T$. Let $L(T') = \sum_h \Psi'(h)T'^{\deg h}$ be as in §2.1 for $\bar\psi$; as
before it is a polynomial $1 + A_1T' + A_2T'^2$, with $A_1 = T$. Because $\bar\psi(c^3) = 1$, $\Psi'$ is
invariant under scaling by constants, so $1 + A_1 + A_2 = (1/(q-1))\sum_{0 \ne b \in B}
\bar\psi(N_Bb) = 0$. For $A_2$ the computation in the proof of Proposition 2.4 gives
$\sum_{\ell(b)=c} \Psi'_B = A_2$ for all $c \ne 0$ and $\sum_{\ell(b)=0} \Psi'_B = -(q-1)A_2$, hence
$G_B = -qA_2$. As before $G_B = \bar\psi(-D)(-1)^{3+r}g(\bar\psi)^3 = \bar\psi(D)(-1)^{3+r}qJ'$, using
$g(\bar\psi)^3 = qJ'$. With Lemma 2.3, $A_2 = -\varphi(D)\bar\psi(D)J'$ and
$T = -1 - A_2 = -1 + \varphi(D)\bar\psi(D)J'$. Therefore
$\beta \equiv \psi(2)T \equiv \psi(2) + \bar\psi(D) \pmod 2$, since $\psi(2)J' \equiv 1$ and signs are
invisible mod 2. $\square$

**Proof of Theorem B.** By Lemma 4.2, $\beta \in \{0\} \cup \mu_6 \cup 2\mu_6$. None of the nonzero
values is divisible by $1-\omega$, and $\beta$ is divisible by 2 iff $\beta \in \{0\} \cup 2\mu_6$. In
$\mathbb{Z}[\omega]/2 \cong \mathbb{F}_4$ the sum of two cube roots of unity is 0 if they are equal, and
the third cube root of unity otherwise.

By Lemma 4.3, $\beta = 0$ iff $3 \mid a_f$. By Lemma 4.4, $\beta \in \{0\} \cup 2\mu_6$ iff
$\psi(2) = \bar\psi(D)$, i.e. iff $\psi(2D) = 1$, i.e. iff $2D$ is a cube. In particular $3 \mid a_f$
implies that $2D$ is a cube.

Now let $3 \nmid a_f$. If $2D$ is a cube, then $\beta \in 2\mu_6$, so $|\gamma_1+\gamma_2| = 2$,
$\gamma_1 = \gamma_2 =: \gamma$, and $\gamma^2 = \psi(2)\bar\psi(D) = \psi(2)^2$ (Lemma 4.1), so
$\gamma = \pm\psi(2)$ and $\beta = -2\gamma$. Modulo $1-\omega$, $\beta \equiv \gamma \equiv \pm1$, and
Lemma 4.3 fixes the sign: $\beta = -2\varepsilon\psi(2)$. If $2D$ is not a cube, then
$\beta = \varepsilon'w$ with $\varepsilon' = \pm1$, $w \in \mu_3$; Lemma 4.4 gives $w$ and Lemma 4.3
gives $\varepsilon' = \varepsilon$. $\square$

**Corollary 4.5** (3-isogenies). $|S(f)|^2/q$ is the number of roots in $\mathbb{F}_q$ of the 3-division
polynomial $\psi_3$ of $E_f$, i.e. the number of $\mathbb{F}_q$-rational subgroups of order 3.

*Proof.* Translate $x$ so that $E_f : y^2 = x^3+Ax+B$; then $D = -4A^3-27B^2$, $\Delta_E = 16D$ and
$\psi_3 = 3x^4+6Ax^2+12Bx-A^2$. Its four roots are the $x$-coordinates of the four subgroups of order 3
(lines of $E[3] \cong \mathbb{F}_3^2$). Let $g$ be Frobenius on $E[3]$; then $\det g = q \equiv 1$ and
$\mathrm{tr}\,g \equiv a_f \pmod 3$. If $\mathrm{tr}\,g = 0$ then $g^2 = -1 = 2$, and $X^2-2$ has no root
in $\mathbb{F}_3$, so $g$ has no eigenline over $\mathbb{F}_3$ and there are 0 rational roots. If $t = \mathrm{tr}\,g \ne 0$ then
$X^2-tX+1 = (X+t)^2$ over $\mathbb{F}_3$, so $g = -t(1+N)$ with $N$ nilpotent. If $N = 0$ all four lines
are fixed; otherwise exactly one is. Finally $g$ fixes all three partitions of the four lines into pairs
iff its image in $\mathrm{PGL}_2(\mathbb{F}_3) \cong S_4$ lies in the Klein group. Since
$g \in \mathrm{SL}_2(\mathbb{F}_3)$, this means $g \in Q_8 = \{\pm1\} \cup \{g : \mathrm{tr}\,g = 0\}$.
The partitions correspond to the roots $\theta = x_1x_2+x_3x_4$ of the resolvent cubic of $\psi_3/3$,
which is $\theta^3-2A\theta^2+(4/3)A^2\theta-(8/3)A^3-16B^2$; the substitution $\theta = z+2A/3$ turns
it into $z^3 = (16/27)(4A^3+27B^2) = -16D/27$, which has three distinct roots. So the partitions are
all rational iff $-16D/27$ is a cube iff $2D$ is a cube. Comparing with Theorem B: 0 roots iff
$3 \mid a_f$; 4 roots iff $3 \nmid a_f$ and $2D$ is a cube; 1 root otherwise. $\square$

**Corollary 4.6** (exact counts). Among the $q^2(q-1)$ monic squarefree cubics, $|S(f)|^2/q$ takes the
values $0,1,4$ exactly $q(q^2-1)/4$, $2q^2(q-1)/3$ and $q(q-1)(q-3)/12$ times.

*Proof.* (a) Discriminants are equidistributed among cube classes. Translating $x$ shows
$\sum_f \psi(D(f)) = q\sum_{A,B}\psi(-4A^3-27B^2)$. Write $\#\{A : A^3 = u\} = 1+\psi(u)+\bar\psi(u)$
for $u \ne 0$. The inner sum over $A$ becomes three sums over $u$. The first vanishes. In the second and
third, for $B \ne 0$ substitute $u = -27B^2w/4$. The second then becomes
$\psi(B)\bar\psi(4)J(\psi,\psi)$, which sums to 0 over $B \ne 0$, and its $B = 0$ term is
$\psi(4)\sum_u \bar\psi(u) = 0$. The third becomes $\psi(4)J(\bar\psi,\psi) = -\psi(4)$ for each
$B \ne 0$, cancelled by its $B = 0$ term $\psi(4)(q-1)$. So $\sum_f \psi(D) = 0$, likewise
$\sum_f \bar\psi(D) = 0$. Hence exactly $(q^3-q^2)/3$ squarefree $f$ have $2D$ a cube, and by Theorem B
$N_1 = 2q^2(q-1)/3$.

(b) Second moment. For $x \ne y$ the pair $(f(x),f(y))$ is equidistributed over $\mathbb{F}_q^2$ as $f$
runs over monic cubics, so $\sum_{\text{all } f}|S(f)|^2 = q^3(q-1)$. The non-squarefree
$f = (x-r)^2(x-s)$, $r \ne s$, contribute $q(q-1)\cdot q$, because each sum is a Jacobi sum of absolute
value $\sqrt{q}$; the cubes $(x-r)^3$ contribute 0. Hence $N_1+4N_4 = q(q-1)^2$, which gives $N_4$, and
then $N_0$. $\square$

**Remark 4.7.** Section 6 explains Corollary 4.5 conceptually: reduced modulo $1-\omega$, the
$\chi$-part of the cohomology of $y^6 = f(x)$ is $E_f[3]$, and the monodromy group
$\mathrm{G4} \cong \mathrm{SL}_2(\mathbb{F}_3)$ (or $\mathrm{G5}$) acts on it through this reduction. The limiting
frequencies $1/4, 2/3, 1/12$ are the Haar frequencies of $|\mathrm{tr}|^2$ on G4.

### 4.2 Quartic characters of cubics

Now $m = 4$, $d = 3$ and $q \equiv 1 \pmod 4$. Then $\beta \in \mathbb{Z}[i]$ and
$N(\beta) \in \{0,1,2,4\}$. Let $r_1 \in \{0,1,3\}$ be the number of roots of $f$ in $\mathbb{F}_q$.

**Proof of Theorem C.** *Modulo $1+i$.* All fourth roots of unity are $\equiv 1$, so $S \equiv q-r_1$ and
$J \equiv q-2 \equiv 1$, hence $\beta \equiv 1+r_1 \pmod{1+i}$. Thus $N(\beta)$ is odd iff $r_1 = 0$,
and then $N(\beta) = 1$. This proves Paper B's key lemma, for every $q \equiv 1 \pmod 4$.

*One root.* As in Lemma 4.1 one finds $\det(f)/J^2 = \varphi(D)\chi(D) = \bar\chi(D)$, using
$g(\chi)g(\bar\chi) = \chi(-1)q$ and $g(\varphi)^2 = q$. If $N(\beta) = 4$ then
$\gamma_1 = \gamma_2 \in \frac12\mathbb{Z}[i] \cap \mu_\infty = \mu_4$, so $\bar\chi(D) = \gamma_1^2 =
\pm1$ and $\varphi(D) = 1$. But $r = 2$, so $\varphi(D) = -1$ by Lemma 2.3. Hence
$N(\beta) \in \{0,2\}$. Modulo 2, $\chi(y) \equiv 1$ if $\varphi(y) = 1$ and $\equiv i$ if
$\varphi(y) = -1$. So $S \equiv n_+ + in_-$ with $n_\pm = \#\{x : \varphi(f(x)) = \pm1\}$. Here
$n_+ + n_- = q-1$ is even, so $S \equiv n_+(1+i)$. Also $J \equiv \chi(1/4) = \varphi(2) \equiv 1$ by the
involution $x \mapsto 1-x$. Hence $N(\beta) = 2$ iff $n_+$ is odd. Since $\#E_f(\mathbb{F}_q) = 2+2n_+$,
this happens iff $4 \mid \#E_f(\mathbb{F}_q)$.

*Three roots.* Put $x = r_1 + (r_2-r_1)t$ and $\lambda = (r_3-r_1)/(r_2-r_1)$. By Paper B, Lemma 4.2
(valid for all $q \equiv 1 \bmod 4$), $S(f) = \chi((r_2-r_1)^3)J\sum_{u^2=\lambda}\varphi(1-u)$. So
$N(\beta) \in \{0,4\}$, and $N(\beta) = 4$ iff $\lambda$ is a square and
$\varphi(1-u) = \varphi(1+u)$, i.e. iff $\lambda$ and $1-\lambda$ are squares. Since
$(r_1-r_2)(r_1-r_3) = (r_2-r_1)^2\lambda$, $(r_2-r_1)(r_2-r_3) = (r_2-r_1)^2(1-\lambda)$, and $-1$ is a
square, this is the stated condition. (The split case can also be done without Paper B: after scaling to
roots $0,1,\lambda$, pair $x \ne 0$ with $\lambda/x$ and put $t = x+\lambda/x$; the summand is
$\varphi(x)\chi(t-1-\lambda)$. For nonsquare $\lambda$ the pairs cancel; for $\lambda = u^2$ the sum of
the weights $\varphi(x)$ over each $t$-fibre is $\varphi(t+2u)+\varphi(t-2u)$, and the two Jacobi sums
give the criterion $\varphi(\lambda) = \varphi(1-\lambda) = 1$.)

*Counts.* $N_1$ is the number of monic irreducible cubics, $(q^3-q)/3$. There are $(q-5)/4$ values
$\lambda \ne 0,1$ with $\lambda$ and $1-\lambda$ both squares, hence $q(q-1)(q-5)/4$ ordered triples of
roots qualify and $N_4 = q(q-1)(q-5)/24$. The second-moment identity of Corollary 4.6(b) holds verbatim
and gives $N_1+2N_2+4N_4 = q(q-1)^2$, hence $N_2 = q(q-1)^2/4$ and $N_0 = q(q-1)(3q+1)/8$. $\square$

**Remark 4.8.** The four values have limiting frequencies $3/8, 1/3, 1/4, 1/24$, the Haar frequencies of
$|\mathrm{tr}|^2$ on G8 (whose image in $\mathrm{PGL}_2$ is $S_4$). The map $G8 \to S_4 \to S_3$
corresponds to the action of Frobenius on the roots of $f$: 3-cycles give $|S|^2 = q$, and so on.

### 4.3 Characters of order 10

Let $m = 10$, $d = 3$, $q \equiv 1 \pmod{10}$, $\zeta = \zeta_5$, so
$\mathbb{Z}[\zeta_{10}] = \mathbb{Z}[\zeta]$, and $\varphi_g = (1+\sqrt5)/2$.

**Lemma 4.9.** $\det(f)/J^2 \in \mu_5$.

*Proof.* By Theorem A, $\det(f)/J^2 = \gamma_1\gamma_2$ is a root of unity. It lies in
$\mathbb{Q}(\zeta)$, so it is in $\mu_{10} = \pm\mu_5$. To fix the sign, use Proposition 2.4:
$\det(f)/J^2 = \varphi(D)\chi(-D)R$ with $R = g(\chi^2)^2/(g(\chi)g(\chi^3)) = J(\chi,\chi^2)/J(\chi,\chi)$.
Work modulo $1-\zeta$, where $\chi \equiv \varphi$ on $\mathbb{F}_q^\times$ and $\chi^2 \equiv 1$. Then
$J(\chi,\chi^2) \equiv \sum_{x \ne 0,1}\varphi(x) = -1$ and $J(\chi,\chi) \equiv J(\varphi,\varphi) =
-\varphi(-1)$, a unit. So $R \equiv \varphi(-1)$ and
$\det(f)/J^2 \equiv \varphi(D)\varphi(-D)\varphi(-1) = 1$. Since $-1 \not\equiv 1 \pmod{1-\zeta}$,
$\det(f)/J^2 \in \mu_5$. $\square$

**Proof of Theorem D.** By Theorem A, $\gamma_1,\gamma_2$ are roots of unity and
$\beta = -(\gamma_1+\gamma_2) \in \mathbb{Z}[\zeta]$. Write $\gamma_2/\gamma_1 = e^{i\theta}$ and
$\eta = \gamma_1e^{i\theta/2}$. Then $\eta^2 = \gamma_1\gamma_2 \in \mu_5$ by Lemma 4.9, so
$\eta \in \mu_{10} \subset \mathbb{Q}(\zeta)$, and $\beta = -\eta c$ with $c = 2\cos(\theta/2)$. Thus
$c$ is a real element of $\mathbb{Q}(\zeta)$, i.e. $c \in \mathbb{Q}(\sqrt5)$, and $c = \xi+\xi^{-1}$ for
a root of unity $\xi$ of some order $n > 2$. Since $[\mathbb{Q}(c):\mathbb{Q}] = \varphi(n)/2 \le 2$ and
$\sqrt2,\sqrt3 \notin \mathbb{Q}(\sqrt5)$, we get
$c \in \{0,\pm1,\pm2,\pm\varphi_g,\pm\varphi_g^{-1}\}$. Hence
$|S|^2/q = c^2 \in \{0,1,4,\varphi_g^2,\varphi_g^{-2}\}$.

Modulo $1-\zeta$ we have $\beta \equiv \varphi(-1)a_f$, as in Lemma 4.3. On the other hand
$\eta \equiv \pm1$, $\varphi_g \equiv 3$ and $\varphi_g^{-1} \equiv 2 \pmod 5$, so $\beta$ mod
$(1-\zeta)$ is 0 iff $c = 0$, $\pm1$ iff $c = \pm1$, and $\pm2$ iff
$c \in \pm\{2,\varphi_g,\varphi_g^{-1}\}$. Comparing with $\beta \equiv \varphi(-1)a_f$ gives the three
equivalences. $\square$

**Remark 4.10** ($E_f[5]$). Theorem F refines Theorem D: normalised Frobenius on the $\chi$-part reduces
modulo $1-\zeta_5$ to Frobenius on $E_f[5]$, through $\mathrm{G16} \cong \mu_5 \times
\mathrm{SL}_2(\mathbb{F}_5)$. In $\mathrm{SL}_2(\mathbb{F}_5)$, trace 0, trace $\pm1$ and trace $\pm2$
correspond to elements of order 4, of order 3 or 6, and to $\pm1$ or $\pm$unipotent; their
$|\mathrm{tr}|^2$ in $2I$ are $0$, $1$ and $\{4,\varphi_g^2,\varphi_g^{-2}\}$ respectively. Theorem G
decides between $\varphi_g^2$ and $\varphi_g^{-2}$ and gives the exact counts.

### 4.4 The cases d = 4 and d = 5

**Proposition 4.11.** Let $m = 6$ and $d \in \{3,4,5\}$, and $q \equiv 1 \pmod 6$. Then $|S(f)|^2/q$ is
an integer with

(i) $|S(f)|^2/q \equiv (\sum_x \varphi(f(x)))^2 \pmod 3$;

(ii) $|S(f)|^2/q$ is even iff $n_0 \equiv n_1 \equiv n_2 \pmod 2$, where
$n_j = \#\{x \in \mathbb{F}_q : \psi(f(x)) = \omega^j\}$.

Hence $|S(f)|^2/q \in \{0,1,3,4,7,9\}$ for $d = 4$, and
$\in \{0,1,3,4,7,9,12,13,16\}$ for $d = 5$.

*Proof.* (i) $N(\beta) = \beta\bar\beta \equiv \beta^2 \pmod{1-\omega}$; use Lemma 4.3 and
$(1-\omega) \cap \mathbb{Z} = 3\mathbb{Z}$. (ii) Since 2 is inert, $N(\beta)$ is even iff
$\beta \in 2\mathbb{Z}[\omega]$. By Lemma 4.4 this holds iff
$\sum_x \bar\psi(f(x)) = n_0+n_1\bar\omega+n_2\omega \equiv 0 \pmod 2$, i.e. iff
$n_0 \equiv n_1 \equiv n_2$. The last sentence lists the Löschian numbers $\le (d-1)^2$. $\square$

For $d = 4$, $\sum_x \varphi(f(x)) = \#C_f(\mathbb{F}_q)-q-2$ for the genus-one curve
$C_f : y^2 = f(x)$, which has two rational points at infinity. Since $q+2 \equiv 0 \pmod 3$, (i) says:
$3 \mid |S|^2/q$ iff $3 \mid \#C_f(\mathbb{F}_q)$. This is consistent with Theorem F(ii). For $d = 5$ and
the genus-2 curve $y^2 = f(x)$, (i) relates $|S|^2/q$ modulo 3 to $a_1(\mathrm{Jac})$. The values 4 and 7
for $d = 4$, and 9, 12, 13 for $d = 5$, are compatible with all the elementary constraints above but
never occur in the data; Theorem E excludes them.

## 5. Monodromy: proof of Theorem E

Fix one of the five pairs $(m,d)$ and a prime $p > d$ with $p \nmid m$; let $q_0 = p^r$, where $r$ is the
order of $p$ in $(\mathbb{Z}/m)^\times$, and let $\chi$ be a character of order $m$ of
$\mathbb{F}_{q_0}^\times$. Let $k$ be the order of $\varphi\chi$ ($k = 3,4,5$ for $m = 6,4,10$). Let
$X = X_d$ be the scheme of monic squarefree polynomials of degree $d$ over $\mathbb{F}_{q_0}$, the
complement in $\mathbb{A}^d$ of the discriminant hypersurface $\Delta = \{D = 0\}$. Fix $\ell \ne p$, a
finite extension $E_\lambda$ of $\mathbb{Q}_\ell$ containing $\zeta_m$, and its valuation ring
$\mathcal{O}$. Let $\mathcal{F}_\chi = R^1\pi_!L_\chi(f(x))$, where $\pi : \mathbb{A}^1 \times X \to X$.
This is a lisse sheaf of rank $d-1$, pure of weight 1, with
$\mathrm{tr}(\mathrm{Frob}_f \mid \mathcal{F}_\chi) = -S(f)$ for $f \in X(\mathbb{F}_{q_0^n})$ by
Grothendieck–Lefschetz, since $H_c^0 = H_c^2 = 0$. Let
$\mathcal{F}' = \mathcal{F}_\chi \otimes (-J_0)^{-\deg}$ with $J_0 = J(\chi,\chi)$ over $\mathbb{F}_{q_0}$.
By Hasse–Davenport, $J$ over $\mathbb{F}_{q_0^n}$ is $-(-J_0)^n$, so the Frobenius eigenvalues of
$\mathcal{F}'$ at $f \in X(\mathbb{F}_{q_0^n})$ are $-\alpha_i/J = -\gamma_i$. Write $V$ for the geometric
generic stalk, and $G = G_{\mathrm{geom}} \subseteq G_{\mathrm{arith}} \subseteq \mathrm{GL}(V)$ for the
monodromy groups of $\mathcal{F}'$.

**Lemma 5.1** (finiteness). $G_{\mathrm{geom}}$ is finite.

*Proof.* By Theorem A over every $\mathbb{F}_{q_0^n}$, and Corollary 3.4(i), the Frobenius eigenvalues of
$\mathcal{F}'$ are roots of unity, each a root of a polynomial of degree $d-1$ over
$\mathbb{Q}(\zeta_m)$. Their orders therefore divide a fixed integer $N$. So
$(\mathrm{Frob}^Nx-1)^{d-1} = 0$ for every closed point $x$. This is a Zariski-closed condition, and
Frobenius elements are dense in $G_{\mathrm{arith}}$ (Chebotarev), so $g^N$ is unipotent for every
$g \in G_{\mathrm{arith}}$. By Weil II, $G_{\mathrm{geom}}^0$ is semisimple. A maximal torus of it
consists of semisimple elements with $t^N = 1$, hence is trivial, so $G_{\mathrm{geom}}^0 = 1$. $\square$

**Lemma 5.2** (irreducibility). $V$ is an irreducible representation of $G_{\mathrm{geom}}$.

*Proof.* Write $Q = q_0^n$. For $x \ne y$ in $\mathbb{F}_Q$ the pair $(f(x),f(y))$ is equidistributed over
$\mathbb{F}_Q^2$ as $f$ runs over monic polynomials of degree $d \ge 2$. Hence
$\sum_{f\ \text{monic}}|S(f)|^2 = Q^d(Q-1)$. The $Q^{d-1}$ non-squarefree $f$ contribute $O(Q^d)$ by
Weil's bound. So $\sum_{x \in X(\mathbb{F}_Q)}|\mathrm{tr}(\mathrm{Frob}_x \mid \mathcal{F}')|^2 =
Q^d(1+O(Q^{-1}))$. On the other hand, by Grothendieck–Lefschetz and Weil II this sum is
$Q^d\sum_j e_j^n + O(Q^{d-1/2})$, where the $e_j$ (of absolute value 1) are the eigenvalues of
Frobenius on $\mathrm{End}(V)^{G_{\mathrm{geom}}}$, a space of dimension
$r = \dim \mathrm{End}_{G_{\mathrm{geom}}}(V)$. Hence $\sum_j e_j^n \to 1$, and the Cesàro mean of
$|\sum_j e_j^n|^2$, which is at least $r$, equals 1. So $r = 1$. Since $G_{\mathrm{geom}}$ is finite, $V$
is semisimple, hence irreducible. $\square$

**Lemma 5.3** (no $p$-torsion). $G_{\mathrm{arith}}$ is finite, and $p \nmid |G_{\mathrm{geom}}|$.

*Proof.* $G_{\mathrm{arith}}$ normalises the finite irreducible group $G_{\mathrm{geom}}$. Its image in
$\mathrm{PGL}(V)$ embeds in $\mathrm{Aut}(G_{\mathrm{geom}})$ by Schur's lemma, and its scalars have
bounded order because $\det\mathcal{F}'$ has Frobenius traces in a finite set of roots of unity. So
$G_{\mathrm{arith}}$ is finite and $G_{\mathrm{arith}}/G_{\mathrm{geom}}$ is cyclic of some order $k_0$.
Let $n$ be a multiple of $k_0$ and large. Chebotarev's theorem for the finite étale
$G_{\mathrm{arith}}$-torsor trivialising $\mathcal{F}'$ (Lang–Weil) shows that every
$g \in G_{\mathrm{geom}}$ is $\mathrm{Frob}_x$ for some $x \in X(\mathbb{F}_{q_0^n})$. Its eigenvalues
are then of the form $-\gamma$ with $[\mathbb{Q}(\zeta_m,\gamma):\mathbb{Q}(\zeta_m)] \le d-1$. An
element of order $p$ would have an eigenvalue $\zeta_p$, and
$[\mathbb{Q}(\zeta_m,\zeta_p):\mathbb{Q}(\zeta_m)] = p-1 > d-1$ because $p \nmid m$ and $p > d$. (This is
the only place where $p > d$ enters directly; everything in §5–§7 depends on it through
$p \nmid |G_{\mathrm{geom}}|$, which is what makes the sheaf tame along $\Delta$ in Lemma 5.5 and the
quotient torsor trivial in Theorem 5.7. It fails exactly for $p = 3$ in the cases $(4,3),(10,3)$ and for
$p = 5$ in the case $(6,5)$; there $p$ divides $|\mathrm{G8}| = 96$, $|\mathrm{G16}| = 600$,
$|\mathrm{G32}| = 155520$, so a different argument would be needed.) $\square$

**Lemma 5.4.** Let $k$ be algebraically closed of characteristic $p$. Every connected $\Gamma$-torsor over
$\mathbb{A}^d_k$ with $p \nmid |\Gamma|$ is trivial.

*Proof.* For $d = 1$ the cover is tamely ramified at $\infty$, and Riemann–Hurwitz gives
$2g-2 = -2n+(n-n/e) < 0$, so $g = 0$ and $n = 1$. For $d \ge 2$ the preimage of a general line is
irreducible by Bertini's theorem, and it is a prime-to-$p$ torsor over $\mathbb{A}^1_k$, hence trivial. $\square$

**Lemma 5.5** (local monodromy at the discriminant). Let $T$ generate the image in
$G_{\mathrm{geom}}$ of the tame inertia group at the generic point of $\Delta$. Then $T$ is a complex
reflection whose nontrivial eigenvalue has order $k$.

*Proof.* *Determinant.* By Proposition 2.4 and Hasse–Davenport,
$\det(\mathrm{Frob}_f \mid \mathcal{F}_\chi) = c^n\cdot(\varphi\chi)(N_D(f))$ for
$f \in X(\mathbb{F}_{q_0^n})$, with $c$ independent of $f$ and $n$ (the $n$-independent signs cancel:
$(-1)^{d-1}(-1)^{d+1} = 1$). By Chebotarev,
$\det\mathcal{F}_\chi \cong L_{\varphi\chi}(D) \otimes c^{\deg}$. The discriminant vanishes to order
exactly 1 along $\Delta$: on the curve $f_s = (x^2-s)g(x)$ one has
$D(f_s) = 4s\cdot\mathrm{disc}(g)\cdot\mathrm{Res}(x^2-s,g)^2$. Hence $\det T$ is a primitive $k$-th root
of unity.

*Invariants.* Take $g$ squarefree with $g(0) \ne 0$, put $f_0 = x^2g$, and let $S$ be the strict
henselisation at $s = 0$ of the curve $s \mapsto f_s = (x^2-s)g$, which meets $\Delta$ transversally at
$f_0$. Since $p \nmid |G_{\mathrm{geom}}|$, the sheaf is tamely ramified along $\Delta$, and by
Abhyankar's lemma the inertia of $S$ at its closed point maps onto the group generated by a conjugate of
$T$. Let $K = j_!L_\chi(f_s(x))$ on $\mathbb{P}^1_S$. Away from $(x,s) = (0,0)$ the branch divisor is
étale over $S$ and $K$ is tame along it, so $K$ is locally acyclic there. At $(0,0)$ we have
$K_{(0,0)} = 0$, and $\Psi_0K = 0$: on the Milnor fibre, $K$ has nontrivial monodromy around each of the
two branches $x = \pm\sqrt{s}$. Hence $\Phi_0K = 0$, and the exact sequence of vanishing cycles shows
that the specialisation map $H_c^1(\mathbb{A}^1, L_\chi(f_0)) \to V^{\langle T\rangle}$ is injective. The
source has dimension $d-2$: $L_\chi(x^2g)$ is ramified at the $d-1$ points $0$ and the roots of $g$ (as
$\chi^2 \ne 1$) and at $\infty$. So $\dim V^T \ge d-2$. Since $T$ has finite order it is diagonalisable,
and $\det T \ne 1$ forces $T$ to be a reflection with eigenvalue $\det T$. $\square$

**Lemma 5.6** (normalisers; exact computation). Let $G \subset \mathrm{GL}_r(\mathbb{Z}[\omega])$ be the
image of $B_{r+1}$ under the reduced Burau representation at $t = -\omega$, $r = 2,3,4$. Then
$|G| = 24, 648, 155520$ ($G = \mathrm{G4}, \mathrm{G25}, \mathrm{G32}$), and
$N_{\mathrm{GL}_r(\mathbb{C})}(G) = \mathbb{C}^\times G$.

*Proof.* The orders are computed by enumeration (`burau.py`). An element of the normaliser induces an
automorphism $\alpha$ of $G$ preserving the character of $\mathbb{C}^r$. Such an $\alpha$ maps the
generating reflections $r_i$ to reflections $s_i$ with the same character value that satisfy Coxeter's
relations ($s_i^3 = 1$, braid relations for adjacent indices, commutation otherwise) and generate $G$.
Every normalising automorphism gives such a tuple, and the tuples coming from inner automorphisms are
exactly $|G/Z(G)|$ in number, namely 12, 216 and 25920; the exhaustive search (`normalizer.py`) finds
exactly that many, so every such $\alpha$ is inner. For $r = 2$ the same count is 12, and the outer
element of $S_4 = N_{\mathrm{PGL}_2}(A_4)$ swaps the two classes of order-3 reflections, which have
eigenvalues $\omega$ and $\omega^2$, so it does not preserve the character of $\mathbb{C}^2$ and is
excluded by the search. By Schur's lemma the normaliser is then $\mathbb{C}^\times G$. $\square$

**Theorem 5.7** (= Theorem E). In the five cases, with $p > d$, $G_{\mathrm{geom}}$ is an irreducible
finite complex reflection group generated by reflections of order $k$, namely G25, G32, G8, G16 for
$(6,4),(6,5),(4,3),(10,3)$, and G4 or G5 for $(6,3)$. Moreover
$G_{\mathrm{arith}} \subseteq \bar{\mathbb{Q}}_\ell^\times G_{\mathrm{geom}}$, except possibly for
$(6,3)$ with $G_{\mathrm{geom}} = \mathrm{G5}$.

*Proof.* By Lemmas 5.1–5.3, $G = G_{\mathrm{geom}}$ is finite, irreducible and of order prime to $p$.
Let $H \triangleleft G$ be generated by the conjugates of $T$. The torsor over $X_{\overline{\mathbb{F}}_p}$
trivialising $\mathcal{F}'$, divided by $H$, is a $G/H$-torsor that is unramified at the generic point of
$\Delta$. By Zariski–Nagata purity it extends to an étale torsor over $\mathbb{A}^d$, which is trivial by
Lemma 5.4. So $G = H$ is generated by reflections of order $k$ (Lemma 5.5).

In an imprimitive group $G(m',p',n)$ every reflection of order $> 2$ is diagonal, and a group generated
by diagonal reflections is reducible. So $G$ is primitive, and the Shephard–Todd tables give the
possibilities:

- rank 3, reflection order 3: only G25 (the reflections of order 3 in G26 generate G25);
- rank 4, reflection order 3: only G32;
- rank 2, reflection order 4: only G8;
- rank 2, reflection order 5: only G16;
- rank 2, reflection order 3: G4, G5, G20.

G20 contains elements of order 5, and as in the proof of Lemma 5.3 these would give Frobenius eigenvalues
of degree $4 > d-1 = 2$ over $\mathbb{Q}(\omega)$.

For the normaliser: in ranks 3, 4 and for G4, Lemma 5.6 applies; all these groups are conjugate over
$\bar{\mathbb{Q}}_\ell \cong \mathbb{C}$ to the Burau models. For G8 and G16, the image in
$\mathrm{PGL}_2$ is $S_4$, resp. $A_5$, which is a maximal finite subgroup of
$\mathrm{PGL}_2(\mathbb{C})$. Since $G_{\mathrm{arith}}$ is finite and normalises $G$, we get
$G_{\mathrm{arith}} \subseteq \bar{\mathbb{Q}}_\ell^\times G$. $\square$

**Corollary 5.8** (value sets and equidistribution). Let $q \equiv 1 \pmod m$ with $p > d$. For every
squarefree $f$: $|S(f)|^2/q \in \{0,1,3,9\}$ if $(m,d) = (6,4)$, and $\in \{0,1,3,4,7,16\}$ if
$(m,d) = (6,5)$. As $q \to \infty$ through powers of a fixed $p$, the proportion of $f$ with
$|S(f)|^2/q = v$ tends to the Haar frequency of $\{g \in G : |\mathrm{tr}\,g|^2 = v\}$:

| (m,d) | k | group | order | image in PGL | \|tr\|² (Haar frequency) |
|---|---|---|---|---|---|
| (6,3) | 3 | G4 ≅ SL₂(F₃) (G5: same) | 24 | A₄ | 0 (1/4), 1 (2/3), 4 (1/12) |
| (4,3) | 4 | G8 | 96 | S₄ | 0 (3/8), 1 (1/3), 2 (1/4), 4 (1/24) |
| (10,3) | 5 | G16 ≅ μ₅ × SL₂(F₅) | 600 | A₅ | 0 (1/4), φ_g^{−2} (1/5), 1 (1/3), φ_g² (1/5), 4 (1/60) |
| (6,4) | 3 | G25 | 648 | Hessian, order 216 | 0 (7/27), 1 (5/8), 3 (1/9), 9 (1/216) |
| (6,5) | 3 | G32 ≅ μ₃ × Sp₄(F₃) | 155520 | PSp₄(F₃) | 0 (53/192), 1 (82/135), 3 (1/12), 4 (13/432), 7 (1/324), 16 (1/25920) |

*Proof.* Normalised Frobenius is $\lambda g$ with $|\lambda| = 1$, so $|S(f)|^2/q = |\mathrm{tr}\,g|^2$.
The table lists the values, computed in `refgroups2.py` and `burau.py`. Each row satisfies both moment
checks $\sum_v \mathrm{freq}(v) = 1$ and $\sum_v v\cdot\mathrm{freq}(v) = 1$, the second because $V$ is
irreducible; for G32 the counts $(7155, 15744, 2160, 780, 80, 1)$ sum to 25920 and their weighted sum is
also 25920. All Frobenii of degree-$n$ points lie in one coset $\lambda^nG$, and Chebotarev gives
equidistribution in that coset. The function $|\mathrm{tr}|^2$ has the same distribution on $\lambda^nG$
as on $G$. For $(6,3)$ the two candidates G4 and G5 have the same $|\mathrm{tr}|^2$ distribution
(`rank2_groups.py`), so the limit does not depend on which of them is $G_{\mathrm{geom}}$; the
equidistribution statement itself is subject to the normaliser exception of Theorem 5.7. $\square$

**Remark 5.9.** Hypothesis M of version 1 ("geometric monodromy in characteristic $p$ equals the complex
one") is no longer needed. The argument never compares with characteristic 0: the arithmetic input of
Theorem A replaces the specialisation theorem. For $(6,3)$, G4 and G5 have the same $|\mathrm{tr}|^2$
distribution, so Theorem B cannot distinguish them, and it does not matter for the value set.

**Remark 5.10** (Katz–Tiep). Katz and Tiep [Katz–Tiep 2025] prove that these five pairs are exactly the
pairs for which the universal family has finite monodromy (their Theorem 5.2), and they identify
$G_{\mathrm{geom}}$ in Theorem 7.2: ST32 for $(6,5)$, a group of order 648 for $(6,4)$, and for the cubic
cases partial information only — at $p = 3$, ST8 for $(4,3)$ and ST16 for $(10,3)$; otherwise a normal
$\mathrm{Q}_8$ with bounds on the centre, respectively the alternative of a group of order at most 240.
The two groups they name are the ones called G32 and G25 here. Their argument is character-theoretic,
through the classification of finite linear groups and their earlier work on Kloosterman sheaves;
Theorem 5.7 is independent of it and completes the cubic cases for $p > 3$. With [Katz–Tiep 2025] this
determines the group in all five cases for every prime $p \nmid m$.

## 6. Torsion: proof of Theorem F

Now take $\ell = 3$ if $m = 6$ and $\ell = 5$ if $m = 10$ (so $\ell \ne p$). Let
$\mathcal{O} = \mathbb{Z}_\ell[\zeta_m]$, with uniformiser $\varpi = 1-\omega$, resp. $1-\zeta_5$, and
residue field $\mathbb{F}_\ell$. Put $\Lambda_f = H_c^1(\mathbb{A}^1_{\mathbb{F}_q}, L_\chi(f) \otimes
\mathcal{O})$, a module for $G_{\mathrm{arith}}$.

**Lemma 6.1** (the congruence). $\Lambda_f$ is free of rank $d-1$ over $\mathcal{O}$, and there is a
canonical isomorphism, equivariant for geometric and arithmetic monodromy,
$\Lambda_f/\varpi\Lambda_f \cong H_c^1(\mathbb{A}^1_{\mathbb{F}_q}, L_\varphi(f) \otimes
\mathbb{F}_\ell)$.

*Proof.* The composite of $\chi : \mathbb{F}_q^\times \to \mu_m \subset \mathcal{O}$ with
$\mathcal{O} \to \mathbb{F}_\ell$ is $\varphi$: $\omega$, resp. $\zeta_5$, maps to 1, and $-1$ to $-1$. So
$L_\chi \otimes \mathcal{O}/\varpi \cong L_\varphi \otimes \mathbb{F}_\ell$. In the long exact sequence
for $0 \to L_\chi \otimes \mathcal{O} \to L_\chi \otimes \mathcal{O} \to L_\varphi \otimes \mathbb{F}_\ell
\to 0$, we have $H_c^0 = 0$ (affine curve). Also $H_c^2(L_\chi \otimes \mathcal{O}) = 0$: the
coinvariants are killed by $\zeta_m-1$, a unit in $\mathcal{O}$ for $m = 6,10$. So $H_c^1$ is torsion-free
and $H_c^1(L_\chi \otimes \mathcal{O})/\varpi \cong H_c^1(L_\varphi \otimes \mathbb{F}_\ell)$. $\square$

**Lemma 6.2** (the curve $y^2 = f(x)$). Let $C_f$ be the smooth projective curve $y^2 = f(x)$, $U_f$ its
affine part, and $J_f = \mathrm{Jac}(C_f)$. Then
$H_c^1(\mathbb{A}^1, L_\varphi \otimes \mathbb{F}_\ell) \cong H_c^1(U_f, \mathbb{F}_\ell)$,
equivariantly.

(a) If $d$ is odd, this is $H^1(C_f,\mathbb{F}_\ell) \cong J_f[\ell](-1) \cong J_f[\ell]$; the last step
uses $\mu_\ell \subset \mathbb{F}_q$.

(b) If $d = 4$, there is an extension $0 \to \mathbb{F}_\ell e \to H_c^1(U_f,\mathbb{F}_\ell) \to
E_f[\ell] \to 0$, where $e$ is the image of $1_{\infty_+}$ in
$H^0(\{\infty_+,\infty_-\})/\mathbb{F}_\ell$ and is fixed by geometric and arithmetic monodromy. Under
Poincaré duality the affine plane $\{\xi : \xi(e) = 1\}$ in $H_c^1(U_f,\mathbb{F}_3)^\vee =
H^1(U_f,\mu_3)$ corresponds, Frobenius-equivariantly, to the $E_f[3]$-torsor of geometric points $R$ with
$3R = [\infty_- - \infty_+]$; its Frobenius-fixed points are the $\mathbb{F}_q$-rational ones.

*Proof.* $x : U_f \to \mathbb{A}^1$ is a double cover with $x_*\mathbb{F}_\ell = \mathbb{F}_\ell \oplus
(L_\varphi \otimes \mathbb{F}_\ell)$ ($\ell$ odd), and $H_c^1(\mathbb{A}^1,\mathbb{F}_\ell) = 0$. (a)
Removing one point does not change $H^1$. (b) The localisation sequence gives the extension; since $f$ is
monic, $\infty_\pm$ are rational. By Kummer theory $H^1(U_f,\mu_3)$ consists of classes of functions $h$
with $\mathrm{div}(h)|_{U_f} \in 3\,\mathrm{Div}$, modulo cubes. Pairing with $e$ gives
$\mathrm{ord}_{\infty_+}(h) \bmod 3$ up to the overall duality sign. So $\xi(e) = 1$ means
$\mathrm{div}(h) = -3D+\infty_+-\infty_-$, i.e. $3[D] = [\infty_+-\infty_-]$ with $[D]$ well defined in
$\mathrm{Pic}^0$. Replacing $D$ by $-D$ (or $e$ by $-e$) gives the opposite torsor; negation identifies
the two equivariantly and the count of rational points is the same. $\square$

**Lemma 6.3** (finite-group facts; exact computation). Let $\mathcal{O}$ and $\varpi$ be as above, and let
$G \subset \mathrm{GL}_r(\mathbb{Z}[\zeta_m])$ be the Burau model (at $t = -\omega$ or $t = -\omega^2$ for
$m = 6$, at $t = -\zeta_5$ for $m = 10$).

(a) G25: there are exactly two $G$-stable $\mathcal{O}$-lattices up to homothety. For exactly one of
them, $\Lambda_0$, the reduction $\Lambda_0/\varpi\Lambda_0$ has a nonzero $G$-fixed vector $e$, which
spans the fixed space. For every $g \in G$, $|\mathrm{tr}\,g|^2 = \#\{\xi \in
(\Lambda_0/\varpi\Lambda_0)^\vee : \xi(e) = 1,\ \xi \circ \bar g = \xi\}$.

(b) G32: the stable lattice is unique up to homothety. Reduction $G \to \mathrm{GL}_4(\mathbb{F}_3)$ has
kernel $\mu_3$ and image $\mathrm{Sp}_4(\mathbb{F}_3)$ (for an invariant alternating form), and
$|\mathrm{tr}\,g|^2$ depends only on $\bar g$. Equivalently, $|\mathrm{tr}\,g|^2 = |\chi_4(\bar g)|^2$,
where $\chi_4$ is the character of the representation of $[G,G] \cong \mathrm{Sp}_4(\mathbb{F}_3)$ on
$\mathbb{C}^4$.

(c) G4: the lattice is unique; reduction is onto $\mathrm{SL}_2(\mathbb{F}_3)$; $|\mathrm{tr}\,g|^2$ is
the number of $\bar g$-stable lines in $\mathbb{F}_3^2$.

(d) G16: the reduction modulo $1-\zeta_5$ of the standard lattice is irreducible, so the lattice is
unique. Reduction maps onto $\mathrm{SL}_2(\mathbb{F}_5)$ with kernel $\mu_5$, $|\mathrm{tr}\,g|^2$
depends only on $\bar g$, and it equals 4 iff $\bar g = \pm1$.

*Proof.* Exact enumeration with integer models (`lattices.py`, `lemma_test.py`, `g32_classfn.py`,
`g16_reduction.py`). Stable lattices up to homothety are found by repeatedly passing from $L$ to
$\varpi L +$ (lift of a $G$-stable subspace of $L/\varpi L$) until no new lattice appears. In (a) all 648
elements were checked, for both conjugate models. In (b) the 155520 elements have exactly 51840 distinct
reductions, with no clash of $|\mathrm{tr}|^2$. The commutator subgroup
$[G,G] \cong \mathrm{Sp}_4(\mathbb{F}_3)$ meets the kernel $\mu_3$ trivially, which gives the character
description. $\square$

**Proof of Theorem F.** For parts (ii), (iii) and $m = 10$ we use Theorem 5.7, so we need $p > d$. For
(ii) this is automatic ($p \ge 5$), and for (iii) and $m = 10$ it is the hypothesis $p \ne 5$, resp.
$p \ne 3$. Part (i) was proved elementarily in Corollary 4.5; it also follows from Lemma 6.3(c) when
$G_{\mathrm{geom}} = \mathrm{G4}$. We do $d = 4$ in detail. Part (iii) and the case $m = 10$ are the same,
with Lemma 6.2(a) and Lemma 6.3(b),(d) replacing Lemma 6.2(b) and Lemma 6.3(a).

By Theorem 5.7, $G_{\mathrm{geom}}$ acts on $\Lambda_f \otimes \mathcal{O}[1/\varpi]$ through a
reflection representation of G25. The representation is absolutely irreducible and defined over
$\mathbb{Q}_3(\omega)$, so it is isomorphic over $\mathbb{Q}_3(\omega)$ to one of the two Burau models.
Thus $\Lambda_f$ corresponds to a $G$-stable lattice. Its reduction is
$H_c^1(U_f,\mathbb{F}_3)$ (Lemmas 6.1 and 6.2), which contains the $G$-fixed vector $e$. By Lemma
6.3(a), $\Lambda_f \cong \Lambda_0$.

Theorem 5.7 gives $\mathrm{Frob}_f = (-J)\lambda g$ on $\Lambda_f$ with $g \in G$ and $\lambda$ a root of
unity. As $\mathrm{Frob}_f$, $g$ and $J$ preserve $\Lambda_f$, $\lambda$ is a unit of $\mathcal{O}$ whose
image in the residue field is a root of unity; reducing modulo $\varpi$, $\mathrm{Frob}_f = \pm\bar g$.
Both $\mathrm{Frob}_f$ and $\bar g$ fix $e$, so the sign is $+$.

Hence $|S(f)|^2/q = |\mathrm{tr}\,g|^2 = \#\{\xi : \xi(e) = 1,\ \xi \circ \mathrm{Frob}_f = \xi\} =
\#\{R \in E_f(\mathbb{F}_q) : 3R = [\infty_--\infty_+]\}$, by Lemma 6.3(a) and Lemma 6.2(b).

For $d = 5$ the same argument gives $|S(f)|^2/q = |\chi_4(\pm\mathrm{Frob}_f)|^2 =
|\chi_4(\mathrm{Frob} \mid J_f[3])|^2$, since $-1 \in \mathrm{Sp}_4(\mathbb{F}_3)$ lifts to
$-1 \in \mathrm{G32}$. The invariant alternating forms on $V$ form a 1-dimensional space
(`g32_classfn.py`), so the $G$-invariant form is a multiple of the Weil pairing. Hence
$\mathrm{Sp}(V) = \mathrm{Sp}(J_f[3])$. The two characters of degree 4 are exchanged by the outer
automorphism of $\mathrm{Sp}_4(\mathbb{F}_3)$ and have the same $|\chi_4|^2$, so the statement does not
depend on the identification $\mathrm{Sp}(J_f[3]) \cong \mathrm{Sp}_4(\mathbb{F}_3)$.

For $m = 10$, use $\ell = 5$, Lemma 6.3(d) and the normaliser statement of Theorem 5.7. Here the scalar
$a = (-J)\lambda$ satisfies $\bar a^2 = 1$: both $\mathrm{Frob}_f$ and $\bar g$ have determinant 1 on
$E_f[5]$, the first because $q \equiv 1 \pmod 5$, the second by Lemma 6.3(d) (the reduction has image in
$\mathrm{SL}_2(\mathbb{F}_5)$). Hence $\mathrm{Frob}_f = \pm\bar g$, which is all that is needed; it is
not true that every unit of $\mathbb{Z}_5[\zeta_5]$ reduces to $\pm1$, since $\mathbb{Q}_5(\zeta_5)$
contains the fourth roots of unity. $\square$

**Remark 6.4** (numerical confirmation). Each part of Theorem F was also checked directly against point
counts and group structures: (ii) all squarefree quartics for $q = 7,13,19$ (`torsor_exhaustive.py`);
(iii) 520 random quintics for $q = 7,13,19$, computing $\dim J_f(\mathbb{F}_q)[3]$ and
$\dim J_f^{tw}(\mathbb{F}_q)[3]$ by Cantor's algorithm and the characteristic polynomial of Frobenius on
$J_f[3]$ (`genus2_theorem_check.py`); the $m = 10$ part all cubics for $q = 11,31,41$
(`m10_e5_check.py`). These are sampled or exhaustive at small $q$, not proofs.

**Remark 6.5** (the 2-adic side). Modulo 2 the sextic character becomes the cubic character $\bar\psi$,
and $H_c^2(L_\chi \otimes \mathbb{Z}_2[\omega]) = 0$ because $\zeta_6-1 = \omega^2$ is a unit. So the
same argument identifies $\Lambda_f/2\Lambda_f$ with $H_c^1(\mathbb{A}^1, L_{\bar\psi}(f) \otimes
\mathbb{F}_4)$, i.e. with the cohomology of the trigonal curve $y^3 = f(x)$. For $d = 3$ this is the
source of the "$2D$ is a cube" condition in Theorem B: that condition is the parity of the mod-2
reduction of $\beta$, and the mod-2 reduction of the $\chi$-part is the corresponding character summand of the
cohomology of the trigonal curve $y^3 = f(x)$, while the "$3 \mid a_f$" condition comes from $E_f[3]$.

## 7. Order 10: the two unipotent classes, and the counts

Throughout, $m = 10$, $d = 3$, $q \equiv 1 \pmod{10}$, $\zeta = e^{2\pi i/5}$, and $\iota_\chi$,
$\zeta_\chi$ are as in §1.1: $\chi^2(y) = \iota_\chi(y^{(q-1)/5})$ and $\iota_\chi(\zeta_\chi) = \zeta$. If
$\chi$ is replaced by $\chi \circ N$ over an extension field, $\iota_\chi$ does not change, because
$(Ny)^{(q-1)/5} = y^{(q^n-1)/5}$.

### 7.1 The Weil-pairing invariant of a unipotent element

Let $M$ be a 2-dimensional $\mathbb{F}_5$-vector space with a nondegenerate alternating pairing
$e : M \times M \to \mu_5$ (below, $M = E[5]$ with the Weil pairing). For $u \in \mathrm{SL}(M)$ with
$(u-1)^2 = 0$ put $w(u) = e(Q,uQ)$ for any $Q$ with $uQ \ne Q$, and $w(1) = 1$.

**Lemma 7.1.** $w(u)$ is well defined up to $w \mapsto w^{-1}$, and the pair $\{w(u),w(u)^{-1}\}$
depends only on the $\mathrm{SL}(M)$-conjugacy class of $u$. The nontrivial unipotent elements form two
conjugacy classes. If $(P,Q)$ is a basis with $e(P,Q) = \xi$ and $u = \begin{pmatrix}1&b\\0&1\end{pmatrix}$,
then $w(u) = \xi^{-b}$. So one class has $w \in \{\xi^{\pm1}\}$ ($b = \pm1$) and the other
$w \in \{\xi^{\pm2}\}$ ($b = \pm2$). Moreover $w(u^{-1}) = w(u)^{-1}$.

*Proof.* Write $u = 1+N$, $N \ne 0$, $N^2 = 0$, so $\ker N = \mathrm{im}\,N = L$ is a line and
$w = e(Q,NQ)$. Any other choice is $Q' = cQ+l$ with $c \in \mathbb{F}_5^\times$, $l \in L$, and
$e(Q',NQ') = e(cQ+l,cNQ) = w^{c^2}$, since $e$ vanishes on $L \times L$. As $c^2 = \pm1$ in $\mathbb{F}_5$,
$w^{c^2} \in \{w,w^{-1}\}$. Conjugation by $h \in \mathrm{SL}(M)$ preserves $e$, so
$w(huh^{-1}) = w(u)$. The formula $w(u) = e(Q,Q+bP) = \xi^{-b}$ is immediate. Finally, there are 24
nontrivial unipotents in $\mathrm{SL}_2(\mathbb{F}_5)$, each with centraliser
$\{\pm1\} \times \{$unipotents$\}$ of order 10, so they form two classes of 12. $\square$

### 7.2 The rule

**Proposition 7.2.** Let $p \ne 3$. Let $G = G_{\mathrm{geom}} \cong \mathrm{G16}$ act on $\Lambda$ as in
§6 (with $\ell = 5$), and let $g \mapsto \bar g \in \mathrm{SL}(E_f[5])$ be the reduction modulo
$\varpi = 1-\zeta_5$, transported to $E_f[5]$ by the isomorphism of Lemmas 6.1 and 6.2(a). If
$\bar g = \pm u$ with $u$ unipotent, then

$$
|\mathrm{tr}\,g|^2 = \big|\iota_\chi(w(u))+\iota_\chi(w(u))^{-1}\big|^2,
$$

where $w$ is formed with the Weil pairing of $E_f[5]$.

*Proof.* By Lemma 6.3(d), $|\mathrm{tr}\,g|^2$ depends only on $\bar g$; call it $\Phi(\bar g)$. Then
$\Phi$ is a class function on $\mathrm{SL}(E_f[5])$ with $\Phi(-x) = \Phi(x)$ (the element $-1$ of
$\mathrm{SL}_2(\mathbb{F}_5)$ lifts to $-1 \in G$). The right-hand side, $F(u)$, is also a class function
by Lemma 7.1, and $F(1) = 4 = \Phi(1)$. So it suffices to find, for each of the two nontrivial unipotent
classes, one element on which $\Phi$ and $F$ agree. We take local monodromy at the discriminant.

Let $\sigma$ be an element of the inertia group at the generic point of $\Delta$ (Lemma 5.5), and let
$t_5(\sigma) \in \mu_5(\mathbb{F}_q)$ be its tame character: $\sigma(D^{1/5}) = t_5(\sigma)D^{1/5}$ for
the local equation $D$ of $\Delta$. As $\sigma$ varies, $t_5(\sigma)$ takes every value in $\mu_5$.

*The $\chi$-side.* By Lemma 5.5, $\sigma$ acts on $V$ as a reflection $T$ whose nontrivial eigenvalue is
$\det T$. By its proof, $\det\mathcal{F}_\chi \cong L_{\varphi\chi}(D) \otimes (\text{constant})$, and
$\varphi\chi = \chi^6 = (\chi^2)^3$. Inertia acts on a Kummer sheaf $L_\psi(D)$, for $\psi$ of order 5,
through $\psi$ evaluated at the tame character, raised to a universal exponent $\epsilon_0 = \pm1$ that
depends only on conventions. Hence $\det T = \iota_\chi(t_5(\sigma))^{3\epsilon_0}$. Put
$z = \iota_\chi(t_5(\sigma))$. If $z \ne 1$ then $|\mathrm{tr}\,T|^2 = |1+z^{\pm3}|^2 =
|1+z^{\mp2}|^2 = |z+z^{-1}|^2$.

*The $E_f[5]$-side.* At the generic point of $\Delta$ two roots of $f$ collide, $E_f$ acquires a node, and
$\Delta_{E_f} = 16D$ vanishes to order 1. Over the completion of the strict henselisation, $E_f$ is a Tate
curve $G_m/q_T^{\mathbb{Z}}$ with $v(q_T) = v(\Delta_{E_f}) = 1$, so $q_T = D\cdot(\text{unit})$ and
$t_5$ computed with $q_T$ equals $t_5$ computed with $D$. Then $E_f[5]$ is spanned by $\mu_5$ and
$Q_0 = q_T^{1/5}$, and $\sigma(Q_0) = t_5(\sigma)\cdot Q_0$. So $\sigma$ acts on $E_f[5]$ as a
transvection $u_\sigma$ with $w(u_\sigma) = e_5(Q_0,t_5(\sigma)Q_0) = e_5(Q_0,t_5(\sigma)) =
t_5(\sigma)^{\pm1}$ (Weil pairing on the Tate curve: $e_5(\xi,q_T^{1/5}) = \xi^{\pm1}$ for
$\xi \in \mu_5$). The sign is again a universal convention.

The isomorphism $\Lambda/\varpi\Lambda \cong E_f[5]$ is one of sheaves on $X$, so it is equivariant for
$\sigma$, and $\bar T = u_\sigma$. Thus $\Phi(u_\sigma) = |\mathrm{tr}\,T|^2 = |z+z^{-1}|^2 = F(u_\sigma)$,
the signs $\epsilon_0$ and $\pm$ being irrelevant. By Lemma 7.1, $u_\sigma$ lies in the class with
$w \in \{\zeta_\chi^{\pm1}\}$ when $t_5(\sigma) = \zeta_\chi^{\pm1}$, and in the other class when
$t_5(\sigma) = \zeta_\chi^{\pm2}$. Both classes are reached. $\square$

**Remark 7.3.** The proof gives more. The element $s = \lambda^{-3}T$ (with $\lambda = \det T$) is the
unique element of order 5 of $[G,G] \cong 2I$ over $u_\sigma$, and its eigenvalues are $z^{\pm1}$. So the
lift $\rho : \mathrm{SL}_2(\mathbb{F}_5) \to 2I$ of Theorem F is the one with
$\mathrm{tr}\,\rho(u) = \iota_\chi(w(u)) + \iota_\chi(w(u))^{-1}$ for unipotent $u \ne 1$ of order 5. In a
basis with $e_5(P,Q) = \zeta_\chi$: $\mathrm{tr}\,\rho\begin{pmatrix}1&b\\0&1\end{pmatrix} =
\zeta^b+\zeta^{-b}$. Replacing $\chi$ by $\chi^3$ (the Galois conjugate $\sqrt5 \mapsto -\sqrt5$) replaces
$\iota_\chi$ by $\iota_\chi^3$ and swaps the two classes, as it must.

**Proof of the first part of Theorem G.** By Theorem 5.7, normalised Frobenius $-\mathrm{Frob}_f/J$ on
$\Lambda$ is $\lambda g$ with $g \in G$ and $\lambda$ a unit of $\mathcal{O}$; modulo $\varpi$,
$\lambda \equiv \pm1$ and $-J \equiv \varphi(-1)$, so $\bar g = \pm\mathrm{Frob}|_{E_f[5]}$ (the
determinant argument of the proof of Theorem F gives this without the false claim
$\lambda \in \mu_{10}$). If $a_f \equiv 2\varepsilon \pmod 5$, the characteristic polynomial of Frobenius
on $E_f[5]$ is $X^2-2\varepsilon X+1 = (X-\varepsilon)^2$, so $\varepsilon\mathrm{Frob} = u$ is unipotent
and $w(u) = e_5(Q,\varepsilon\mathrm{Frob}(Q))$. Proposition 7.2 gives the formula. The three cases follow
from $|\zeta^{\pm1}+\zeta^{\mp1}|^2 = (2\cos72^\circ)^2 = \varphi_g^{-2}$ and
$|\zeta^{\pm2}+\zeta^{\mp2}|^2 = (2\cos144^\circ)^2 = \varphi_g^2$. The matrix form is Lemma 7.1 with
$\xi = \zeta_\chi$. $\square$

### 7.3 The exact counts

**Lemma 7.4.** For a set $C$ of $\mathbb{F}_q$-isomorphism classes of elliptic curves, the number of
monic squarefree cubics $f$ with $E_f \in C$ is $q(q-1)\sum_{E \in C} 1/\#\mathrm{Aut}_{\mathbb{F}_q}(E)$.

*Proof.* The group of parameter pairs $(u,t) \in \mathbb{F}_q^\times \times \mathbb{F}_q$, acting on models by
$f(x) \mapsto u^{-6}f(u^2x+t)$ (the distinct substitutions of $x$ identify $u$ with $-u$), has order
$q(q-1)$. Its orbits on monic squarefree cubics are the
$\mathbb{F}_q$-isomorphism classes of elliptic curves, because $p$ is odd and every isomorphism between
models $y^2 = f(x)$ has the form $(x,y) \mapsto (u^2x+t,u^3y)$. The stabiliser of $f$ is
$\mathrm{Aut}_{\mathbb{F}_q}(E_f)$. $\square$

For $g \in \mathrm{SL}_2(\mathbb{F}_5)$ let $Z(g)$ be its centraliser and $c(g)$ the number of pairs
$\pm v$, $v \in \mathbb{F}_{25}\setminus 0$, with $gv = \pm v$. Identify each $E[5]$ with
$\mathbb{F}_{25}$ by symplectic bases $(P,Q)$ with $e_5(P,Q) = \zeta_\chi$. For a conjugacy class $C$ of
$\mathrm{SL}_2(\mathbb{F}_5)$ put $M_C = \sum 1/\#\mathrm{Aut}_{\mathbb{F}_q}(E)$ over the
$E/\mathbb{F}_q$ whose Frobenius on $E[5]$ lies in $C$. (This is independent of the basis, since
symplectic bases form an $\mathrm{SL}_2(\mathbb{F}_5)$-torsor.)

**Proposition 7.5.** For every $q \equiv 1 \pmod 5$ and every $g \in \mathrm{SL}_2(\mathbb{F}_5)$,
$M_{C(g)} = (q+1-c(g))/|Z(g)|$.

*Proof.* Let $Y(5)$ be the moduli scheme over $\mathbb{Z}[1/5,\zeta_5]$ of pairs $(E,\phi)$,
$\phi : (\mathbb{Z}/5)^2 \cong E[5]$ with $e_5(\phi e_1,\phi e_2) = \zeta_5$. It is fine because $5 \ge 3$,
and its compactification $X(5)$ is a smooth proper curve of genus 0 with 12 cusps. The cusps are defined
over $\mathbb{Z}[1/5,\zeta_5]$, and $\mathrm{SL}_2(\mathbb{F}_5)$ permutes them as it permutes the pairs
$\pm v$. Base change along $\zeta_5 \mapsto \zeta_\chi$ gives a curve over $\mathbb{F}_q$ with all cusps
rational. Let $X(5)_g$ be its twist by $g$, so that $\mathbb{F}_q$-points of $Y(5)_g$ are
$\mathbb{F}_q$-isomorphism classes of pairs $(E,\phi)$ with $E/\mathbb{F}_q$ and
$\phi^{-1}\circ\mathrm{Frob}_E\circ\phi = g$.

Pairs have no nontrivial automorphisms, so $\mathrm{Aut}_{\mathbb{F}_q}(E)$ acts freely on such $\phi$,
and $\#Y(5)_g(\mathbb{F}_q) = \sum_E \#\{\phi : \phi^{-1}\mathrm{Frob}_E\phi = g\}/
\#\mathrm{Aut}_{\mathbb{F}_q}(E) = |Z(g)|M_{C(g)}$, because the symplectic $\phi$ form an
$\mathrm{SL}_2(\mathbb{F}_5)$-torsor and $\phi^{-1}\mathrm{Frob}_E\phi$ runs through the class of
$\mathrm{Frob}_E$ with fibres of size $|Z(g)|$. On the other hand $X(5)_g$ is a smooth projective curve
of genus 0 over a finite field, so $X(5)_g \cong \mathbb{P}^1$ and has $q+1$ points. Its rational cusps
are the cusps fixed by $g$, of which there are $c(g)$. So $\#Y(5)_g(\mathbb{F}_q) = q+1-c(g)$. $\square$

**Proof of the counts in Theorem G.** The classes of $\mathrm{SL}_2(\mathbb{F}_5)$ (order 120) and the
data needed are:

| class | size | \|Z(g)\| | c(g) | M_C | \|S\|²/q | reason |
|---|---|---|---|---|---|---|
| 1, −1 | 1, 1 | 120 | 12 | (q−11)/120 each | 4 | Thm. F |
| ±u, w ∈ {ζ_χ^{±1}} | 12, 12 | 10 | 2 | (q−1)/10 each | φ_g^{−2} | Prop. 7.2 |
| ±u, w ∈ {ζ_χ^{±2}} | 12, 12 | 10 | 2 | (q−1)/10 each | φ_g² | Prop. 7.2 |
| order 4 (trace 0) | 30 | 4 | 0 | (q+1)/4 | 0 | Thm. D |
| order 3, 6 (trace ∓1) | 20, 20 | 6 | 0 | (q+1)/6 each | 1 | Thm. D |

Here $c(g)$ counts the fixed lines of $g$ when $g = \pm u$ (one line, i.e. two pairs $\pm v$), and
$c(g) = 0$ when $g$ has no eigenvalue $\pm1$. As a check, $\sum_C M_C = q = \sum_E 1/\#\mathrm{Aut}(E)$.
Lemma 7.4 multiplies each $M_C$ by $q(q-1)$, giving $N_0 = q(q-1)(q+1)/4$, $N_1 = q(q-1)\cdot2(q+1)/6$,
$N_4 = q(q-1)\cdot2(q-11)/120$ and $N_{\varphi_g^{\mp2}} = q(q-1)\cdot2(q-1)/10$. $\square$

### 7.4 The counts in characteristic 3

For $p = 3$, Theorem D holds, so the values 0 and 1 keep their classes, but the pointwise identification
with $E_f[5]$ is not proved by the argument of §7.2 (Theorem 5.7 does not apply when $p = d$); nothing
here shows that it is false. The counts nevertheless follow from what is
proved.

**Proposition 7.6.** Let $q \equiv 1 \pmod{10}$, $p = 3$. Then $N_0 = q(q^2-1)/4$, $N_1 = q(q^2-1)/3$,
$N_{\varphi_g^{-2}} = N_{\varphi_g^2} = q(q-1)^2/5$ and $N_4 = q(q-1)(q-11)/60$.

*Proof.* The squarefree second moment $\sum_{\text{sqfree}}|S|^2/q = q(q-1)^2$ is rational: it is the
second-moment computation of Corollary 4.6(b), applied to the decic character, where $\chi,\chi^2,\chi^3$
are all nontrivial. Conjugating that rational total (equivalently, applying the nontrivial automorphism
of $\mathbb{Q}(\sqrt5)$ term by term) shows that the multiplicities of $\varphi_g^2$ and $\varphi_g^{-2}$
are equal; call them $n$. For the classes with values $0$ and $1$, Theorem D *identifies* the classes and
Lemma 7.4 with the trace-$0$ and trace-$\pm1$ rows of Proposition 7.5 *counts* them — both are valid at
$p = 3$ — giving $N_0 = q(q^2-1)/4$ and $N_1 = q(q^2-1)/3$. Then

$$
2n + N_4 = \frac{q(q-1)(5q-7)}{12}, \qquad 3n + N_1 + 4N_4 = q(q-1)^2,
$$

the first from the total $q^2(q-1)$, the second from the second moment and
$\varphi_g^2+\varphi_g^{-2} = 3$. Solving gives $n = q(q-1)^2/5$ and $N_4 = q(q-1)(q-11)/60$. $\square$

**Remark 7.7.** (1) The same argument with $X(3)$ (4 cusps) and Corollary 4.5 reproves Corollary 4.6:
$M_{\pm1} = (q-3)/24$, $M_{\pm u} = q/6$ for the four classes of elements of order 3 and 6, and
$M = (q+1)/4$ for trace 0. Distributions of Frobenius modulo $N$ over all $E/\mathbb{F}_q$ have been
studied before, so Proposition 7.5 is presumably known; we include the short proof to keep the paper
self-contained, and claim no novelty for the counting method.

(2) The exhaustive census over $\mathbb{F}_{81}$ agrees: $N_{\varphi_g^{-2}} = N_{\varphi_g^2} = 103680 =
q(q-1)^2/5$ and $N_4 = 7560 = q(q-1)(q-11)/60$.

## 8. Verification

### 8.1 What was computed, and what it shows

The claims of Theorems B, C and G were re-checked from scratch, independently of the support archive. The
script `checks/independent_smallq.py` (pure Python, own field arithmetic, own character tables, complex
roots of unity with exact exponents) enumerates every monic squarefree cubic over $\mathbb{F}_q$ and
computes $S(f)$ for a character of order $m$. It reproduces, without using `paperC_support.zip`:

```
m = 6,  q = 7:   294 cubics,  {0: 84, 1: 196, 4: 14},        second moment 252  = q(q−1)²
m = 6,  q = 13:  2028 cubics, {0: 546, 1: 1352, 4: 130},     second moment 1872 = q(q−1)²
m = 6,  q = 19:  6498 cubics, {0: 1710, 1: 4332, 4: 456},    second moment 6156 = q(q−1)²
m = 4,  q = 5:   100 cubics,  {0: 40, 1: 40, 2: 20},         second moment 80
m = 4,  q = 13:  2028 cubics, {0: 780, 1: 728, 2: 468, 4: 52}, second moment 1872
m = 10, q = 11:  1210 cubics, {0: 330, φ_g^{−2}: 220, 1: 440, φ_g²: 220}, second moment 1100
```

Each row matches the closed forms of Corollary 4.6, Theorem C and Theorem G exactly, and the second moment
matches $q(q-1)^2$. For $m = 6$ the script also counts the roots in $\mathbb{F}_q$ of the 3-division
polynomial of $E_f$ at every one of the 8820 cubics: $|S(f)|^2/q$ equals that count **without exception**
(Corollary 4.5), and $|S(f)|^2/q \in \{0,1,4\}$ throughout.

The larger censuses of the working notes — 352 870 squarefree cubics at $q = 71$ for $(10,3)$, and
27 705 630 squarefree quintics at $q = 31$ for $(6,5)$ — were produced by the support code and are not
re-run here; they agree with the closed forms.

### 8.2 What was proved in Lean

The Lean 4 development (`PaperCS/`) is pinned at commit `203fa75` (Lean 4.33.1, Mathlib `0df444a360`). It
has 4 modules, 297 lines, 4 definitions and 24 lemmas and theorems, and builds with no `sorry`, `admit` or
`native_decide`. Fifteen of the theorems — the ones this paper quotes — are axiom-checked individually.

| module | content |
|---|---|
| `PaperCS/Defs.lean` (26 lines) | `condC` (condition (C)), `charSum` ($S(f)$), `goodPairs` |
| `PaperCS/List.lean` (146) | the three counterexample families, the five positive cases, `condC_iff` |
| `PaperCS/Jacobi.lean` (44) | `jacobi_mul_inv`, `gauss_cubed`, `jacobi_congruence` |
| `PaperCS/Norms.lean` (77) | `enorm_le_four`, `enorm_le_nine`, the six counting identities |

Gate results: `lake build` gives `Build completed successfully (8711 jobs)` on jack and, from a clean copy
with the Mathlib path repointed, on john; `#print axioms` for all fifteen declarations reports exactly
`[propext, Classical.choice, Quot.sound]`; `grep -rn "sorry\|admit\|native_decide"` over the library
returns nothing. The three Jacobi-sum statements are instance claims: their proofs are Mathlib's general
theorems (`jacobiSum_mul_jacobiSum_inv`, `gaussSum_pow_eq_prod_jacobiSum`,
`exists_jacobiSum_eq_neg_one_add`) restated at the paper's level, and the paper claims no novelty for
them. The condition-(C) classification and the norm value sets are proved from scratch.

### 8.3 Layers 10–15

**10, definition bridges.** `charSum` is the paper's $S(f)$ with `f.eval`; `condC` is condition (C) with
`min k (m−k)` for the distance (the bridge is $d\min(k,m-k) < m \iff \|k/m\| < 1/d$ for $0 < k < m$,
used in the statement of `condC_iff`); `goodPairs` is the five-element list of Lemma 2.6; and `enorm a b
= a² − ab + b²` is the Eisenstein norm of §4.1, the polynomial the prose writes, so its bridge is
definitional. No other local definition occurs, and `charSum` is not used by any theorem: it records the
object the paper is about, and the statement sheet says so.

**11, name/line anchors.** Every Lean name in this paper was checked against the pinned tree; the paper
cites no line numbers, so no anchor can drift. The tree at the pin is clean.

**12, prose versus code.** The three-model review and its triage, §8.4.

**13, blind re-statement.** A model that wrote neither the proofs nor the reviews was given the prose of
§1.1 and §2.2 with all Lean names removed and asked to restate the formalisable statements in Lean; the
restatements and the comparison are recorded in `LAYER13_COMPARISON.md`. The comparison covers the
statements that exist in Lean; the cohomological theorems have no Lean counterpart and are not covered.

**14, restatement audit.** `LAYER13_COMPARISON.md` records, for each pair, whether the two statements are
equivalent by unfolding and by the arithmetic of $\mathbb{N}$, and flags the difference found: the prose's
"distance to the nearest integer" is $\min(k,m-k)/m$ only for $0 < k < m$, which is why `condC` carries
$k \in \mathrm{Ico}\,1\,m$.

**15, prior-art claims.** Every novelty sentence of §9 was checked against the search record of
`SCOUT.md`; the four claims that are not new (the five-pair list, the complex monodromy groups, the
quartic and quintic geometric monodromy groups [Katz–Tiep 2025], the Frobenius-class counting method)
are marked as such in the text. The priority split for the monodromy groups was re-checked against the
published Katz–Tiep PDF on 2026-12-04 (§9, and Gate 8 of `VERIFICATION.md`).

### 8.4 Review

The working notes were reviewed by three models before the rewrite (Astra high, Opus low, Neon) and the
finished paper was reviewed again by two models, one of which had seen the earlier reports and one of
which had not; every finding is dispositioned in `REVIEW_TRIAGE.md`. The review found one false statement
as printed — the conjugate $\bar\psi(D)$ in Theorem B(ii) and Lemma 4.1 — and a number of gaps in the
étale arguments, all of which are corrected in this version.

### 8.5 What the verification does not support

No numbered theorem of the paper is formalised in full, and the Lean content does not touch the
$L$-function, the cohomology, the monodromy groups or the moduli of elliptic curves. The two finite-group
lemmas (5.6, 6.3) are exact enumerations over explicit integral matrices, not Lean proofs, and their
scripts are in the support archive; a reader who wants to audit them should re-run `burau.py`,
`normalizer.py`, `lattices.py`, `lemma_test.py`, `g32_classfn.py` and `g16_reduction.py`. The large
censuses are sampled or exhaustive at small $q$, not proofs. The pointwise rule of Theorem G is tested on
340 sampled cubics; that is evidence, not a proof of the rule for every $f$.

## 9. Prior art

The search record is `SCOUT.md` (28 logged checks: arXiv metadata queries, zbMATH Open, hexagonmath.org,
GitHub `language:Lean` code search, and Mathlib at the pin, on 2026-12-03), with the 2026-12-04
re-check of [Katz–Tiep 2025] recorded in §6 of that file.

**What is classical.** The five pairs $(m,d)$ are Coxeter's [Coxeter 1957]; for $B_3$ the finite cases are
Funar–Kohno's [Funar–Kohno 2014]. The complex monodromy groups are the Shephard–Todd groups
[Shephard–Todd 1954], and their occurrence as monodromy of Lauricella/hypergeometric systems with
exponents $1/m$ is the Sasaki–Cohen–Wolfart–Beukers–Heckman–Deligne–Mostow theory. The determinant
formula, the Stickelberger congruences and the Hasse–Davenport relations are standard [Ireland–Rosen;
Berndt–Evans–Williams]. The counting of Frobenius classes on $E[n]$ through twists of $X(n)$ is a studied
subject [Castryck–Hubrechts 2013, and the references there]; Proposition 7.5 is included for
self-containedness and no novelty is claimed for the method.

**Katz–Tiep (2025).** Katz and Tiep [Katz–Tiep 2025] treat the same universal family: their Theorem 5.2
lists the five pairs as exactly the finite-monodromy cases, and their Theorem 7.2 identifies
$G_{\mathrm{geom}}$ for the quartic and quintic cases and gives partial information in the cubic ones.
Where the two results overlap the groups agree. Their method is character-theoretic; the argument of §5
is independent of it.

**What is new, as far as the search reaches.** The uniform criterion (C) and its all-$q$ proof (§3), with
the slope function $A(j)$; the identification of the geometric monodromy group in the three cubic cases
for $p > 3$, completing [Katz–Tiep 2025] (§5); the identities $|S(f)|^2/q =$ 3-division and 3-torsion data
(Theorems B, F); the order-10 Weil-pairing rule (Theorem G) and the value sets of Theorems C and D. The mechanism of Theorem A is the
classical finite-monodromy picture — finite monodromy of the Lauricella system at these exponents is
known, and Katz's criterion [Katz 1990, 8.14.4] is the standard route from finite monodromy to
algebraic-integral eigenvalues, in the form for semisimple lisse sheaves. No source found states the
criterion (C) for arbitrary $(m,d)$ with the crystalline proof, and the working notes' own §14 flags
Theorem 4.6 as the point at which a specialist should check the literature on Jacobi-sum Hecke characters
and Fermat curves.

**Coverage limits.** No paywalled full text was read: the verdicts rest on abstracts, zbMATH reviews and
arXiv full texts. Katz's *Exponential Sums and Differential Equations* and the Katz–Tiep book were not
read; the Katz–Tiep paper [Katz–Tiep 2025] was read in full from the published PDF on 2026-12-04, after
the first version of this paper, and its theorems are cited above by number. MathSciNet and Google
Scholar were not queried. The search is a 2026-12-03 snapshot of the sources listed in `SCOUT.md`, with
the 2026-12-04 addition recorded there, and no priority claim beyond "to our knowledge" is made.

## 10. What is not claimed

No priority is claimed for the list of five pairs, for the identification of the complex monodromy groups,
or for the method of counting Frobenius classes on $E[n]$. Nor is priority claimed for the quartic and
quintic groups G25 and G32, which are due to Katz and Tiep [Katz–Tiep 2025]; priority is claimed only for
the three cubic groups at $p > 3$ and for the resulting completion of the five-case determination.
Theorem A is a new general statement, but its
mechanism is the classical finite-monodromy picture, and a specialist should confirm that the specific
all-$q$ form is not in the literature. The characteristic-$p$ monodromy groups are proved here only for
$p > d$; the cases $p = 3$ of $(4,3)$ and $(10,3)$ and $p = 5$ of $(6,5)$ lie outside that range and are
settled by [Katz–Tiep 2025] (ST8, ST16 and ST32 respectively), so with Theorem E the group is known in all
five cases for every prime $p \nmid m$. The value sets of Theorems C
and D, and the exact counts of Theorems B, C and G, do hold there (Theorem G's counts for every
$q \equiv 1 \bmod 10$, by Proposition 7.6).
For $(6,3)$ the group is G4 or G5 and the paper does not decide which; both have the same
$|\mathrm{tr}|^2$ distribution, so no statement here depends on the answer, but the arithmetic-normaliser
statement of Theorem 5.7 is proved only outside that case. The exact counts for $d = 4$ and $d = 5$ are
not given: only the limiting frequencies are known. No theorem of the paper is formalised in Lean, and the
Lean content is the arithmetic of §2.2, §4.1, §4.4 and §7.3. Nothing in this paper is machine-checked
beyond what §8.2 lists.

## 11. Acknowledgements and use of AI

A large-language-model AI assistant was used to write the Lean proofs and the Python checking scripts, to
run the prior-art searches, the numerical checks and the verification battery, and to draft this paper.
The research idea, the choice of problem and the direction of the work were the author's, and the
assistant worked under the author's direction throughout. The author reviewed the paper, checked each
numbered statement against its informal counterpart by hand, and takes responsibility for all content.
Every formalised statement is checked by the Lean kernel; where a numbered result has no Lean
formalisation, the paper says so in its verification section.

## References

* H. S. M. Coxeter, *Factor groups of the braid group*, Proc. Fourth Canad. Math. Congress (Banff, 1957), Univ. of Toronto Press, 1959, 95–122.
* P. Deligne, G. D. Mostow, *Monodromy of hypergeometric functions and non-lattice integral monodromy*, Publ. Math. IHÉS 63 (1986) 5–89.
* P. Deligne, G. D. Mostow, *Commensurabilities among Lattices in PU(1,n)*, Ann. of Math. Studies 132, Princeton, 1993.
* P. Deligne, *La conjecture de Weil II*, Publ. Math. IHÉS 52 (1980) 137–252.
* F. Beukers, G. Heckman, *Monodromy for the hypergeometric function nFn−1*, Invent. Math. 95 (1989) 325–354.
* T. Sasaki, *On the finiteness of the monodromy group of the system of hypergeometric differential equations (FD)*, J. Fac. Sci. Univ. Tokyo 24 (1977) 565–573.
* P. Cohen, J. Wolfart, *Algebraic Appell–Lauricella functions*, Analysis 12 (1992) 359–376.
* L. Funar, T. Kohno, *On Burau's representations at roots of unity*, Geom. Dedicata 169 (2014) 145–163; arXiv:0907.0568.
* C. T. McMullen, *Braid groups and Hodge theory*, Math. Ann. 355 (2013) 893–946.
* G. C. Shephard, J. A. Todd, *Finite unitary reflection groups*, Canad. J. Math. 6 (1954) 274–304.
* G. I. Lehrer, D. E. Taylor, *Unitary Reflection Groups*, Austral. Math. Soc. Lecture Series 20, Cambridge, 2009.
* N. M. Katz, *Exponential Sums and Differential Equations*, Ann. of Math. Studies 124, Princeton, 1990.
* N. M. Katz, P. H. Tiep, *Multiplicative character sums and Kloosterman sheaves*, J. Algebra 684 (2025) 738–772, doi:10.1016/j.jalgebra.2025.07.019.
* N. M. Katz, B. Mazur, *Arithmetic Moduli of Elliptic Curves*, Ann. of Math. Studies 108, Princeton, 1985.
* N. M. Katz, W. Messing, *Some consequences of the Riemann hypothesis for varieties over finite fields*, Invent. Math. 23 (1974) 73–77.
* B. Mazur, *Frobenius and the Hodge filtration*, Bull. Amer. Math. Soc. 78 (1972) 653–667.
* P. Berthelot, A. Ogus, *Notes on Crystalline Cohomology*, Princeton Univ. Press, 1978.
* A. Grothendieck et al., *Revêtements étales et groupe fondamental (SGA 1)*, Lecture Notes in Math. 224, Springer, 1971.
* P. Deligne, N. Katz (eds.), *Groupes de monodromie en géométrie algébrique (SGA 7 II)*, Lecture Notes in Math. 340, Springer, 1973.
* J.-P. Jouanolou, *Théorèmes de Bertini et applications*, Progress in Math. 42, Birkhäuser, 1983.
* K. Ireland, M. Rosen, *A Classical Introduction to Modern Number Theory*, 2nd ed., Springer, 1990.
* B. C. Berndt, R. J. Evans, K. S. Williams, *Gauss and Jacobi Sums*, Wiley, 1998.
* A. Weil, *On some exponential sums*, Proc. Nat. Acad. Sci. U.S.A. 34 (1948) 204–207.
* W. M. Schmidt, *Equations over Finite Fields: An Elementary Approach*, 2nd ed., Kendrick Press, 2004.
* M. Rosen, *Number Theory in Function Fields*, GTM 210, Springer, 2002.
* I. I. Bouw, *The p-rank of ramified covers of curves*, Compositio Math. 126 (2001) 295–322.
* W. Castryck, H. Hubrechts, *The distribution of the number of points modulo an integer on elliptic curves over finite fields*, Ramanujan J. 30 (2013) 223–242.
* P. Deligne, M. Rapoport, *Les schémas de modules de courbes elliptiques*, in Modular Functions of One Variable II, Lecture Notes in Math. 349, Springer, 1973, 143–316.
* J. H. Silverman, *Advanced Topics in the Arithmetic of Elliptic Curves*, GTM 151, Springer, 1994.
* D. J. Wright, *Cubic character sums of cubic polynomials*, Proc. Amer. Math. Soc. 99 (1987) 409–413.
* D. Poulakis, *Évaluation d'une somme cubique de caractères* (1987).
* C. Davis, T. Occhipinti, *Explicit points on y² + xy − t^d y = x³ and related character sums*, arXiv:1409.7519.

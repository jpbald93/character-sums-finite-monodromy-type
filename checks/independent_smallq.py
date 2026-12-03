#!/usr/bin/env python3
"""From-scratch re-check of the paper's cheap computational claims.

Written for the paper's verification stage; shares no code with paperC_support.zip.
Pure Python, prime fields only, exact root-of-unity arithmetic carried as exponent
vectors modulo m and evaluated in C at the end.

Checks, for each (m, q):
  * S(f) = sum_x chi(f(x)) for every monic squarefree cubic, chi of order m;
  * the value set claimed by Theorem B / C / D;
  * Theorem B: |S|^2/q equals the number of roots in F_q of the 3-division
    polynomial of E_f (Corollary 4.5);
  * the exact multiplicities against Corollary 4.6 / Theorem C / Theorem G;
  * the second moment sum_{squarefree} |S|^2/q = q(q-1)^2.
"""
import cmath, sys
from itertools import product

def inv(a, q): return pow(a, q - 2, q)

def char_table(m, q, g):
    """chi(x) = zeta_m^{log_g x}; returns list of exponent vectors (or None for 0)."""
    log = {1: 0}
    cur = 1
    for k in range(1, q - 1):
        cur = cur * g % q
        log[cur] = k
    # chi(g) = zeta_m: order exactly m because g has order q-1, a multiple of m
    return [None] + [log[x] % m for x in range(1, q)]

def root(m, k): return cmath.exp(2j * cmath.pi * k / m)

def eval_sum(tab, m, vals):
    return sum(root(m, tab[v]) for v in vals if v != 0)

def is_squarefree_cubic(a, b, c, q):
    disc = (a*a*b*b - 4*b*b*b - 4*a*a*a*c - 27*c*c + 18*a*b*c) % q
    return disc % q != 0

def cubic_values(a, b, c, q):
    return [(x*x*x + a*x*x + b*x + c) % q for x in range(q)]

def roots_of(poly, q):
    return [x for x in range(q) if poly(x) % q == 0]

def isogeny_count(a, b, c, q):
    """Number of roots in F_q of psi_3 for y^2 = f, f monic cubic (depressed)."""
    p = (b - a*a*inv(3, q)) % q
    qq = (2*a*a*a*inv(27, q) - a*b*inv(3, q) + c) % q
    return len(roots_of(lambda x: (3*x**4 + 6*p*x*x + 12*qq*x - p*p) % q, q))

def primitive_root(q):
    for g in range(2, q):
        seen = set()
        cur = 1
        for _ in range(q - 1):
            cur = cur * g % q
            seen.add(cur)
        if len(seen) == q - 1:
            return g
    raise RuntimeError("no primitive root")

def census(m, q, phis, expect, label):
    g = primitive_root(q)
    tab = char_table(m, q, g)
    counts = {}
    isog_mismatch = 0
    second = 0
    total = 0
    for a, b, c in product(range(q), repeat=3):
        if not is_squarefree_cubic(a, b, c, q):
            continue
        total += 1
        S = eval_sum(tab, m, cubic_values(a, b, c, q))
        v = round((abs(S) ** 2) / q, 9)
        key = phis.get(round(abs(S) ** 2 / q, 6), round(abs(S) ** 2 / q, 6))
        counts[key] = counts.get(key, 0) + 1
        second += abs(S) ** 2 / q
        if m == 6:
            k = isogeny_count(a, b, c, q)
            if abs(round(abs(S) ** 2 / q) - k) > 1e-6:
                isog_mismatch += 1
    ok_total = total == q * q * (q - 1)
    ok_second = abs(second - q * (q - 1) ** 2) < 1e-6
    got = {k: counts[k] for k in sorted(counts)}
    print(f"[{label}] m={m} q={q}: squarefree={total} (q^2(q-1)={q*q*(q-1)}) "
          f"{'OK' if ok_total else 'MISMATCH'}")
    print(f"   value counts: {got}")
    if expect:
        print(f"   expected    : {expect}")
        print(f"   match: {got == expect}")
    print(f"   second moment {second:.6f} vs q(q-1)^2={q*(q-1)**2} "
          f"{'OK' if ok_second else 'MISMATCH'}")
    if m == 6:
        print(f"   |S|^2/q vs #roots(psi_3): mismatches = {isog_mismatch}")
    return got

if __name__ == '__main__':
    # Theorem B / Corollary 4.6: values 0,1,4 with counts q(q^2-1)/4, 2q^2(q-1)/3, q(q-1)(q-3)/12
    for q in (7, 13, 19):
        exp = {0: q*(q*q-1)//4, 1: 2*q*q*(q-1)//3, 4: q*(q-1)*(q-3)//12}
        census(6, q, {}, exp, "Thm B")
    # Theorem C, q = 5, 13 (m = 4): values 0,1,2,4
    for q in (5, 13):
        exp = {0: q*(q-1)*(3*q+1)//8, 1: (q**3-q)//3, 2: q*(q-1)**2//4}
        if q*(q-1)*(q-5)//24:
            exp[4] = q*(q-1)*(q-5)//24
        census(4, q, {}, exp, "Thm C")
    # Theorem G, q = 11 (m = 10): 4 -> 4; 0.381966 -> phi^-2; 2.618034 -> phi^2
    exp = {0: 11*(121-1)//4, 0.381966: 11*100//5, 1: 11*(121-1)//3, 2.618034: 11*100//5}
    census(10, 11, {0.381966: 0.381966, 2.618034: 2.618034}, exp, "Thm G")

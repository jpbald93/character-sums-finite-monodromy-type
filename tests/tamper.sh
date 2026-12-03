#!/bin/bash
# tests/tamper.sh — layer 2 for Paper C: six planted defects, each of which must be REJECTED.
#
# Every defect is planted in a fresh scratch copy under $TMPDIR; the real tree is never written
# (its sha256 is taken before and after and must be identical).
#
#  1 condC     `< m` -> `≤ m` in the definition of condition (C)   -> the build must fail in List.lean
#  2 pairs     drop (10, 3) from `goodPairs`                        -> the build must fail in List.lean
#  3 sorry     replace the proof of `enorm_le_nine` by `sorry`      -> the copy must BUILD, gate.sh
#                                                                      must FAIL on axioms
#  4 axiom     add `axiom cheat : False` and prove `counts_sextic` by it
#                                                                   -> gate.sh must FAIL on axioms
#  5 hypothesis delete `(h : enorm a b ≤ 4)` from `enorm_le_four`   -> the build must fail in Norms.lean
#  6 statement `q * (q - 1) ^ 2` -> `q * (q - 1)` in `second_moment_sextic`
#                                                                   -> the build must fail in Norms.lean
set -u
SRC="$(cd "$(dirname "$0")/.." && pwd)"
cd "$SRC" || exit 1
export PATH="$HOME/.elan/bin:$PATH"
TAG="pcs_tamper_$$"
WORK="$HOME"
PK="$(cd "$SRC/.lake/packages" && pwd -P)"
TO=1800

treesha() { (cd "$SRC" && find PaperCS checks gate.sh tests lakefile.toml lake-manifest.json lean-toolchain PaperCS.lean \
               -type f -print0 | LC_ALL=C sort -z | xargs -0 sha256sum | sha256sum | cut -c1-64); }
T0="$(treesha)"
echo "tree sha256 before: $T0"

mk() {  # the copy must sit directly under $HOME: lakefile.toml names ../paperN
  local d="$HOME/${TAG}_$1"; mkdir -p "$d/.lake"
  cp -r "$SRC/PaperCS" "$SRC/PaperCS.lean" "$SRC/checks" "$SRC/gate.sh" \
        "$SRC/lakefile.toml" "$SRC/lake-manifest.json" "$SRC/lean-toolchain" "$d/"
  mkdir -p "$d/tests"; cp "$SRC/tests/tamper.sh" "$d/tests/"
  ln -s "$PK" "$d/.lake/packages"
  cp -a "$SRC/.lake/build" "$d/.lake/build"
}

# replace exactly N occurrences of A by B in FILE
subst() {
  python3 - "$@" <<'PY'
import sys, pathlib
f, a, b, n = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
p = pathlib.Path(f); s = p.read_text()
if s.count(a) != n:
    print("plant: expected %d occurrence(s) of %r in %s, found %d" % (n, a, f, s.count(a))); sys.exit(1)
p.write_text(s.replace(a, b))
PY
}

# build in copy D must fail with an error whose file is EXPECT_FILE
build_rejects() {
  local d="$1" ef="$2" out rc
  out="$(cd "$d" && timeout "$TO" lake build 2>&1)"; rc=$?
  printf '%s\n' "$out" > "$d/build.log"
  WHY="build exit $rc"
  [ "$rc" -ne 0 ] || { WHY="build exit 0 (no error)"; return 1; }
  [ "$rc" -ne 124 ] || { WHY="build timed out"; return 1; }
  if printf '%s\n' "$out" | grep -qE "^(error: )?${ef}:[0-9]+:[0-9]+: "; then
    WHY="build failed in $ef: $(printf '%s\n' "$out" | grep -E "^(error: )?${ef}:[0-9]+:[0-9]+: " | head -1)"; return 0
  fi
  WHY="build failed, but not in $ef: $(printf '%s\n' "$out" | grep -E 'error: ' | head -2 | tr '\n' ' ')"
  return 1
}

# gate.sh in copy D must exit non-zero with no PASS line and last FAIL line starting with WANT
gate_rejects() {
  local d="$1" want="$2" st got
  (cd "$d" && timeout 3600 bash gate.sh > gate.log 2>&1); st=$?
  got="$(grep -E '^(PASS|FAIL)' "$d/gate.log" | tail -1)"
  WHY="gate exit $st: $got"
  [ "$st" -ne 0 ] && [[ "$got" == "$want"* ]] && ! grep -q '^PASS' "$d/gate.log"
}

# ---------------- control ----------------
mk control
cst=0
(cd "$HOME/${TAG}_control" && timeout 3600 bash gate.sh > gate.log 2>&1) || cst=1
grep -qE '^PASS \(15 declarations, standard axioms only\)$' "$HOME/${TAG}_control/gate.log" || cst=1
if [ "$cst" -ne 0 ]; then
  echo "CONTROL FAILED: the unmodified copy does not pass (see $HOME/${TAG}_control/gate.log); no test is meaningful"
  exit 2
fi
echo "control: unmodified copy passes gate.sh"
rm -rf "$HOME/${TAG}_control"

pass=0; k=0
report() {
  k=$((k+1))
  if [ "$1" -eq 0 ]; then pass=$((pass+1)); printf 'ok      %-10s rejected — REJECTED %d/6 %s: %s\n' "$2" "$k" "$3" "$WHY"
  else printf 'NOT OK  SURVIVED %d %s: %s (scratch kept: %s)\n' "$k" "$3" "$WHY" "$WORK"; KEEP=1; fi
}
KEEP=0

# 1 — weaken condC: < -> <=
d="$HOME/${TAG}_t1"; mk t1; r=1; WHY="could not plant"
subst "$d/PaperCS/Defs.lean" "Nat.Coprime k m → d * min k (m - k) < m" "Nat.Coprime k m → d * min k (m - k) ≤ m" 1 >/dev/null \
  && { build_rejects "$d" PaperCS/List.lean; r=$?; }
report $r condC "condC weakened (< -> <=)"
[ "$KEEP" -eq 1 ] || rm -rf "$d"

# 2 — drop (10, 3) from goodPairs
d="$HOME/${TAG}_t2"; mk t2; r=1; WHY="could not plant"
subst "$d/PaperCS/Defs.lean" "{(4, 3), (6, 3), (6, 4), (6, 5), (10, 3)}" "{(4, 3), (6, 3), (6, 4), (6, 5)}" 1 >/dev/null \
  && { build_rejects "$d" PaperCS/List.lean; r=$?; }
report $r pairs "goodPairs loses (10, 3)"
[ "$KEEP" -eq 1 ] || rm -rf "$d"

# 3 — proof of enorm_le_nine -> sorry ; copy must build, gate must fail
d="$HOME/${TAG}_t3"; mk t3; r=1; WHY="could not plant"
python3 - "$d/PaperCS/Norms.lean" <<'PY'
import sys, pathlib, re
p = pathlib.Path(sys.argv[1]); L = p.read_text().split('\n')
st = [i for i, l in enumerate(L) if l.startswith('theorem enorm_le_nine')]
assert len(st) == 1, st
a = st[0]; b = len(L) - 1
for j in range(a + 1, len(L)):
    if re.match(r'^(theorem|lemma|def|end)\b', L[j]): b = j - 1; break
L[a:b+1] = ['theorem enorm_le_nine {a b : ℤ} (h : enorm a b ≤ 9) :',
            '    enorm a b = 0 ∨ enorm a b = 1 ∨ enorm a b = 3 ∨ enorm a b = 4 ∨',
            '      enorm a b = 7 ∨ enorm a b = 9 := by sorry']
p.write_text('\n'.join(L))
PY
if [ $? -eq 0 ]; then
  gate_rejects "$d" "FAIL: nonstandard axioms"; r=$?
  if [ "$r" -eq 0 ] && ! grep -q '^Build completed successfully' "$d/gate.log"; then
    r=1; WHY="$WHY (but the planted copy did not build — expected it to compile)"
  else WHY="builds; $WHY"; fi
fi
report $r sorry "enorm_le_nine proof -> sorry"
[ "$KEEP" -eq 1 ] || rm -rf "$d"

# 4 — spurious axiom used on the trust path
d="$HOME/${TAG}_t4"; mk t4; r=1; WHY="could not plant"
subst "$d/PaperCS/Norms.lean" "namespace PaperCS" "namespace PaperCS

axiom cheat : False" 1 >/dev/null \
  && subst "$d/PaperCS/Norms.lean" "      = q ^ 2 * (q - 1) := by ring" "      = q ^ 2 * (q - 1) := by exact cheat.elim" 1 >/dev/null \
  && { gate_rejects "$d" "FAIL: nonstandard axioms"; r=$?; }
report $r axiom "spurious axiom used by counts_sextic"
[ "$KEEP" -eq 1 ] || rm -rf "$d"

# 5 — delete the hypothesis from enorm_le_four
d="$HOME/${TAG}_t5"; mk t5; r=1; WHY="could not plant"
subst "$d/PaperCS/Norms.lean" "theorem enorm_le_four {a b : ℤ} (h : enorm a b ≤ 4) :" \
                             "theorem enorm_le_four {a b : ℤ} :" 1 >/dev/null \
  && { build_rejects "$d" PaperCS/Norms.lean; r=$?; }
report $r hypothesis "enorm_le_four loses its hypothesis"
[ "$KEEP" -eq 1 ] || rm -rf "$d"

# 6 — change the statement of second_moment_sextic
d="$HOME/${TAG}_t6"; mk t6; r=1; WHY="could not plant"
subst "$d/PaperCS/Norms.lean" "2 * q ^ 2 * (q - 1) / 3 + 4 * (q * (q - 1) * (q - 3) / 12) = q * (q - 1) ^ 2 := by ring" \
                             "2 * q ^ 2 * (q - 1) / 3 + 4 * (q * (q - 1) * (q - 3) / 12) = q * (q - 1) := by ring" 1 >/dev/null \
  && { build_rejects "$d" PaperCS/Norms.lean; r=$?; }
report $r statement "second_moment_sextic RHS changed"
[ "$KEEP" -eq 1 ] || rm -rf "$d"

T1="$(treesha)"
echo
if [ "$T0" = "$T1" ]; then echo "tree sha256 after:  $T1 (unchanged)"; else echo "TREE CHANGED: $T0 -> $T1"; KEEP=1; fi
echo "REJECTED $pass/6"
[ "$KEEP" -eq 0 ] || { echo "scratch kept under $HOME: ${TAG}_*"; exit 1; }
rm -rf "$HOME/${TAG}_"*
[ "$pass" -eq 6 ] || exit 1
echo "ALL TAMPERING TESTS REJECTED (6/6, real tree unchanged)"

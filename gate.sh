#!/bin/bash
# gate.sh — battery entry point (layer 1) for Paper C (character sums, `PaperCS`).
#   1. `lake build` of the default target must exit 0;
#   2. `lake env lean checks/Axioms.lean` must print exactly one
#        '<name>' depends on axioms: [propext, Classical.choice, Quot.sound]
#      line for each of the 15 declarations and nothing else;
#   3. no `sorry`, `admit` or `native_decide` anywhere in the library.
# Final line: `PASS (15 declarations, standard axioms only)` and exit 0, or `FAIL: <reason>` exit 1.
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")" || exit 1
STD='[propext, Classical.choice, Quot.sound]'
fail() { echo "FAIL: $*"; exit 1; }

build=$(lake build 2>&1); bst=$?
printf '%s\n' "$build" | tail -1
[ "$bst" -eq 0 ] || { printf '%s\n' "$build" | grep -E 'error' | head -20; fail "build (lake build exit $bst)"; }

ax=$(lake env lean checks/Axioms.lean 2>&1); ast=$?
printf '%s\n' "$ax"
[ "$ast" -eq 0 ] || fail "axiom print (exit $ast)"
printf '%s\n' "$ax" | grep -qE '(^|:)[[:space:]]*error' && fail "Lean reported an error in checks/Axioms.lean"
n=$(printf '%s\n' "$ax" | grep -c 'depends on axioms')
[ "$n" -eq 15 ] || fail "expected 15 axiom reports, found $n"
bad=$(printf '%s\n' "$ax" | grep 'depends on axioms' | grep -vF "$STD" | head -5)
[ -z "$bad" ] || fail "nonstandard axioms: $bad"

hits=$(grep -rn --include='*.lean' -E '\b(sorry|admit)\b|native_decide' PaperCS/ PaperCS.lean || true)
[ -z "$hits" ] || { printf '%s\n' "$hits"; fail "forbidden construct"; }
echo "PASS ($n declarations, standard axioms only)"

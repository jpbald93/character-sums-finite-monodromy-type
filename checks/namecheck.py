#!/usr/bin/env python3
"""Layer 11 (name anchors) for Paper C.

Every Lean identifier the paper names in backticks must exist at the pinned tree:
- project names in `PaperCS/` (def, theorem, lemma, abbrev, instance);
- Mathlib names in the Mathlib checkout the pin builds against.
Paper files, scripts and archives (`.md`, `.py`, `.zip`) and the three literal keywords
(`sorry`, `admit`, `native_decide`) are not Lean names and are skipped.
Usage: python3 checks/namecheck.py [--lean DIR] [--mathlib DIR]
"""
import argparse
import pathlib
import re
import sys

DECL = re.compile(r'^\s*(?:noncomputable\s+|private\s+|protected\s+)*(def|theorem|lemma|abbrev|instance)\s+([A-Za-z_][A-Za-z0-9_\']*)')
SKIP = {'sorry', 'admit', 'native_decide'}


def declarations(root):
    names = {}
    for p in pathlib.Path(root).rglob('*.lean'):
        for i, line in enumerate(p.read_text(encoding='utf-8', errors='replace').split('\n'), 1):
            m = DECL.match(line)
            if m:
                names[m.group(2)] = f"{p}:{i}"
    return names


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--paper', default='PAPER.md')
    ap.add_argument('--lean', default='lean')
    ap.add_argument('--mathlib', default=str(pathlib.Path.home() / 'paperN/.lake/packages/mathlib/Mathlib'))
    a = ap.parse_args()

    text = pathlib.Path(a.paper).read_text(encoding='utf-8')
    cited = sorted({m for m in re.findall(r'`([A-Za-z_][A-Za-z0-9_.\']*)`', text)})
    local = declarations(a.lean)
    ml = declarations(a.mathlib)

    rows, fail = [], 0
    for name in cited:
        if name in SKIP or name.endswith(('.md', '.py', '.zip')) or '.' in name:
            continue
        if name in local:
            rows.append(('project', name, local[name]))
        elif name in ml:
            rows.append(('Mathlib', name, ml[name]))
        else:
            rows.append(('MISSING', name, ''))
            fail += 1
    for kind, name, where in rows:
        print(f"{kind:8s} {name:32s} {where}")
    print(f"\n{len(rows)} cited Lean names checked, {fail} missing")
    return 1 if fail else 0


if __name__ == '__main__':
    sys.exit(main())

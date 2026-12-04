# Pin

| item | value |
|---|---|
| Lean | `leanprover/lean4:v4.33.1` (elan) |
| Mathlib | `0df444a360eaa60ab8c11dca51a86af692955474` |
| package | `PaperCS`, default target `PaperCS` |
| `lake build` | `Build completed successfully (8711 jobs).` |
| `#print axioms` on all 15 declarations | `[propext, Classical.choice, Quot.sound]` only |
| modules | 4 files under `PaperCS/` plus the root `PaperCS.lean`, 297 lines |
| definitions / lemmas and theorems | 4 / 24 (28 top-level declarations, none private; 15 axiom-checked by `gate.sh`) |
| forbidden constructs | none (`sorry`, `admit`, `native_decide`) |
| Lean tree pin | commit `203fa75` of this repository (the first commit) |

The first commit of this repository is the Lean development `203fa75`; the next two commits add battery
tooling (`5d0ca42`: `gate.sh`, `tests/tamper.sh`, the layer-11 name check and the layer-13 certificate, and
`d4e3fcc`: the tamper report format), and the later commits add the paper, the verification record and the
review reports only. `git ls-files -s 203fa75` pins the sources the axiom print was taken on, and
`REPORT_COMPLETION.md` lists their SHA-256.

`lakefile.toml` as committed carries a local `path` dependency for Mathlib, the checkout the development
ran on. On another machine, replace the `[[require]]` block with the git pin:

    [[require]]
    name = "mathlib"
    git = "https://github.com/leanprover-community/mathlib4"
    rev = "0df444a360eaa60ab8c11dca51a86af692955474"

The paper's §8 cites this pin as `203fa75`; the tree at that commit is the one the paper describes.

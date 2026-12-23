| Skill | When to use |
|---|---|
| [test-creation](test-creation/SKILL.md) | How to write tests for the pnpprep and pnpcards LaTeX classes |
| [requirement-writing](requirement-writing/SKILL.md) | How to write requirement documents in doc/requirements/ using .template.md, one file per REQ ID | How to write tests for the pnpprep and pnpcards LaTeX classes; covers the LatexTesting fixture DSL, PDF extraction helpers, the two test styles, and the umlaut rule |
| [worktrees](worktrees/SKILL.md) | How to work with git worktrees under the project's feature-branch rules; branch from `main`, worktree under `kilo-worktrees/`, commit/push inside the worktree, never commit on `main` |
| [latextesting-finalize](latextesting-finalize.md) | Finalizing changes to the `latextesting` gem; anchors TDD and loops RSpec + mutation testing |
| [feature-done](feature-done/SKILL.md) | How to decide whether a feature is complete: the clean-build → `bundle exec rubocop` → `rake test` → `rake doc` → clean `git status` → commit/push-on-feature-branch checklist, plus a bounded fixing cycle (up to 5 iterations per check, then report and ask) |

## Glossary

| Location | Purpose |
|---|---|
| `doc/glossary/latex.md` | LaTeX / TeX box-model terms (\\vbox, \\vtop, \\vcenter, minipage, \\raisebox, \\strut, \\topskip, \\prevdepth, fil/fill, bounding rectangle, boundary) |
| `doc/glossary/typography/<term>.md` | Individual typography terms (baseline, x-height, cap height, ascender, descender, overshoot, stem, bowl, counter, aperture, arm, crossbar, serif, sans-serif, glyph, font-metrics, ascender-height, descent, bounding-box, leading, meanline, title-area, title-box, ascender-overhead, descender-overhead) |

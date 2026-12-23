| Skill | When to use |
|---|---|
| [test-creation](test-creation/SKILL.md) | How to write tests for the pnpprep and pnpcards LaTeX classes |
| [requirement-writing](requirement-writing/SKILL.md) | How to write requirement documents in doc/requirements/ using .template.md, one file per REQ ID | How to write tests for the pnpprep and pnpcards LaTeX classes; covers the LatexTesting fixture DSL, PDF extraction helpers, the two test styles, and the umlaut rule |
| [worktrees](worktrees/SKILL.md) | How to work with git worktrees under the project's feature-branch rules; branch from `main`, worktree under `kilo-worktrees/`, commit/push inside the worktree, never commit on `main` |
| [latextesting-finalize](latextesting-finalize.md) | Finalizing changes to the `latextesting` gem; anchors TDD and loops RSpec + mutation testing |
| [feature-done](feature-done/SKILL.md) | How to decide whether a feature is complete: the clean-build → `bundle exec rubocop` → `rake test` → `rake doc` → clean `git status` → commit/push-on-feature-branch checklist, plus a bounded fixing cycle (up to 5 iterations per check, then report and ask) |

## Glossary

| Document | Location | Purpose |
|---|---|---|
| [Typography & Glyph Metrics Glossary](../../doc/typography-glossary.md) | `doc/typography-glossary.md` | Defines typesetting nomenclature (baseline, x-height, cap height, ascender, descender, overshoot, bounding box, TeX box model terms, title-area terms) used when discussing vertical text alignment, title placement, and glyph fitting. Refer to it when writing or reviewing requirements, tests, agents, and skills that touch title areas, content areas, or any vertical alignment. |

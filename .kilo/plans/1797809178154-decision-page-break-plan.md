# Decision Environment Page-Break Behavior Plan

## Goal
Change the page-break behavior of the `decision` environment in `pnp-decision.sty` so it prefers breaks in this order:
- (a) Between pass and fail sections
- (b) Before the entire decision area
- (c) Between pass and fail when the decision doesn't fit on one page
- (d) Between multiple pass/fail areas
- (e) Within a single oversized area (last resort)

Currently it often breaks between the condition (header) and pass areas.

## Files to Modify

### `tex/latex/pnpprep/pnp-decision.sty` (production code)
In `__pnp_decision_render:`:
1. Add `\goodbreak` before the outer `\begin{tcolorbox}` to encourage breaking before the decision (rule b).
2. Between the condition tcolorbox and the pass tcolorbox, replace the separator with `\nobreak` (or `\penalty\@M`) to prevent breaking between header and pass areas.
3. Between the pass tcolorbox and the fail tcolorbox, add `\goodbreak` (or `\penalty-200`) to encourage breaking between pass and fail (rule a).

In `__pnp_decision_render_multi:NN`:
4. Add `\goodbreak` between entries so multiple pass/fail areas can be split (rule d).

Rule (e) is already handled by tcolorbox's `breakable` option on each section box — no change needed.

### Test Fixtures (new files, one `.tex` + one `.tests.rb` per rule)
All under `test/unit/pnpprep/pnpcards/`:

| # | File | Rule | Scenario |
|---|------|------|----------|
| 1 | `88-pnp-defaults-decision-pa-break-between-pass-fail.tex` + `.tests.rb` | (a) | Condition+pass fit at end of page; fail doesn't → only fail on next page |
| 2 | `89-pnp-defaults-decision-pb-break-before-decision.tex` + `.tests.rb` | (b) | Only condition fits at end of page → whole decision on next page |
| 3 | `90-pnp-defaults-decision-pc-break-between-pass-fail-too-big.tex` + `.tests.rb` | (c) | Only condition fits; condition+pass fit on one page; all too big → condition+pass on next page, fail on page after |
| 4 | `91-pnp-defaults-decision-pd-break-between-pass-areas.tex` + `.tests.rb` | (d) | Only condition fits; condition+multiple passes too big for one page → condition+some passes on next page, rest+fail on page after |
| 5 | `92-pnp-defaults-decision-pe-break-within-area.tex` + `.tests.rb` | (e) | Single area bigger than one page → split into two pages |

### Test Approach
Each `.tex` fixture uses `\vspace{<height>}` struts inside pass/fail/condition bodies to control exact vertical space consumption, combined with filler content before the decision to position it near the bottom of a card's front content area (~88mm available on A6 front). Ruby tests assert:
- Total page count
- Which text appears on which page (via `PDF_TEXT_IN_DRAW_ORDER`)
- That content ordering is preserved across pages

## Implementation Approach
Use TeX penalty-based page breaking:
- `\nobreak` (= `\penalty 10000`) between condition and pass: TeX avoids this break point
- `\goodbreak` (= `\penalty -200`) between pass and fail, before the decision, and between multi-entries: TeX prefers these break points
- TeX's page builder evaluates all break points using penalty + badness, naturally producing the priority-ordered behavior

Tcolorbox `breakable` boxes already permit splitting within an area, satisfying rule (e) without modification.

## Validation
1. Write all 5 test fixtures + Ruby test files (Red: confirm they fail on current code)
2. Apply changes to `pnp-decision.sty`
3. Run `rake test` (or individual fixture tasks) to confirm all new tests pass
4. Run existing decision test (`87-pnp-defaults-decision`) to confirm no regression
5. Run full test suite to confirm no regressions elsewhere

## Open Questions / Risks
- Whether `\goodbreak`/`\nobreak` penalties placed between inner tcolorboxes are visible to the outer breakable tcolorbox's page splitter. If not, an alternative is using `tcolorbox` `before upper`/`after upper` hooks or the `break at` option.
- Precise `\vspace` amounts in test fixtures may need tuning to match A6 front content height (~88mm) reliably across TeX engines.
- The outer breakable tcolorbox wraps all three sections; penalties between inner boxes should be seen by the outer box's page breaker since tcolorbox breakable mode processes content as vertical material.

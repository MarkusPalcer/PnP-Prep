---
status: "draft"
date: 2026-12-22
---

# Page Limit Natural Then Trailing Break

## Statement

The system shall provide page limit natural then trailing break behavior for pnpcards as verified by the Page Limit Natural Then Trailing Break fixture.

## Rationale

This requirement ensures correct behavior for the page limit natural then trailing break feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Page Limit Natural Then Trailing Break` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Page Limit Natural Then Trailing Break` in `test/unit/pnpprep/pnpcards/36-page-limit-natural-then-trailing-break.tests.rb` builds `36-page-limit-natural-then-trailing-break.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/36-page-limit-natural-then-trailing-break.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/36-page-limit-natural-then-trailing-break.tex`

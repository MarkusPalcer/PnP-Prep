---
status: "draft"
date: 2026-12-22
---

# Page Limit Natural Then Break

## Statement

The system shall provide page limit natural then break behavior for pnpcards as verified by the Page Limit Natural Then Break fixture.

## Rationale

This requirement ensures correct behavior for the page limit natural then break feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Page Limit Natural Then Break` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Page Limit Natural Then Break` in `test/unit/pnpprep/pnpcards/37-page-limit-natural-then-break.tests.rb` builds `37-page-limit-natural-then-break.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/37-page-limit-natural-then-break.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/37-page-limit-natural-then-break.tex`

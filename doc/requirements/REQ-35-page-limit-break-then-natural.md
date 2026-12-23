---
status: "draft"
date: 2026-12-22
---

# Page Limit Break Then Natural

## Statement

The system shall provide page limit break then natural behavior for pnpcards as verified by the Page Limit Break Then Natural fixture.

## Rationale

This requirement ensures correct behavior for the page limit break then natural feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Page Limit Break Then Natural` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Page Limit Break Then Natural` in `test/unit/pnpprep/pnpcards/35-page-limit-break-then-natural.tests.rb` builds `35-page-limit-break-then-natural.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/35-page-limit-break-then-natural.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/35-page-limit-break-then-natural.tex`

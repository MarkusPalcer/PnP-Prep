---
status: "draft"
date: 2026-12-22
---

# Page Limit Two Breaks

## Statement

The system shall provide page limit two breaks behavior for pnpcards as verified by the Page Limit Two Breaks fixture.

## Rationale

This requirement ensures correct behavior for the page limit two breaks feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Page Limit Two Breaks` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Page Limit Two Breaks` in `test/unit/pnpprep/pnpcards/32-page-limit-two-breaks.tests.rb` builds `32-page-limit-two-breaks.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/32-page-limit-two-breaks.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/32-page-limit-two-breaks.tex`

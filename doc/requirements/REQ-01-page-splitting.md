---
status: "draft"
date: 2026-12-22
---

# Page Splitting

## Statement

The system shall provide page splitting behavior for pnpcards as verified by the Page Splitting fixture.

## Rationale

This requirement ensures correct behavior for the page splitting feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Page Splitting` compiles and produces the expected PDF output.
- The test `The PDF has 6 pages` passes for the fixture.
- The test `Page 1 contains the short-content title and its content.` passes for the fixture.
- The test `Page 2 is a blank back page.` passes for the fixture.
- All 8 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `Page Splitting` in `test/unit/pnpprep/pnpcards/01-page-splitting.tests.rb` builds `01-page-splitting.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/01-page-splitting.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/01-page-splitting.tex`

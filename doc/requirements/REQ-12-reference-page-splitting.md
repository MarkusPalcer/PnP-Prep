---
status: "draft"
date: 2026-12-22
---

# Reference Page Splitting

## Statement

The system shall provide reference page splitting behavior for pnpcards as verified by the Reference Page Splitting fixture.

## Rationale

This requirement ensures correct behavior for the reference page splitting feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Reference Page Splitting` compiles and produces the expected PDF output.
- The test `References remain on their own fronts for explicit and natural breaks.` passes for the fixture.
- The test `Both APIs and debug mode preserve all text and positions on each side.` passes for the fixture.
- The test `Every content line is preserved in order within its front or back area.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Reference Page Splitting` in `test/unit/pnpprep/pnpcards/12-reference-page-splitting.tests.rb` builds `12-reference-page-splitting.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/12-reference-page-splitting.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/12-reference-page-splitting.tex`

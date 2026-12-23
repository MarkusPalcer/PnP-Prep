---
status: "draft"
date: 2026-12-22
---

# A5 Geometry

## Statement

The system shall provide a5 geometry behavior for pnpcards as verified by the A5 Geometry (Explicit) fixture.

## Rationale

This requirement ensures correct behavior for the a5 geometry (explicit) feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A5 Geometry (Explicit)` compiles and produces the expected PDF output.
- The test `All pages are A5 portrait format.` passes for the fixture.
- The test `The page 1 title is within the expected title boundary.` passes for the fixture.
- The test `All front content lines are within the page 1 content boundary.` passes for the fixture.
- All 29 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `A5 Geometry (Explicit)` in `test/unit/pnpprep/pnpcards/54-a5-geometry.tests.rb` builds `54-a5-geometry.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/54-a5-geometry.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/54-a5-geometry.tex`

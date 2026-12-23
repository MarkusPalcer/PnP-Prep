---
status: "draft"
date: 2026-12-22
---

# Explicit A6 Geometry

## Statement

The system shall provide explicit a6 geometry behavior for pnpcards as verified by the A6 Geometry (Explicit) fixture.

## Rationale

This requirement ensures correct behavior for the a6 geometry (explicit) feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A6 Geometry (Explicit)` compiles and produces the expected PDF output.
- The test `All pages are A6 landscape format (148 mm x 105 mm).` passes for the fixture.
- The test `The page 1 title is within the expected title boundary.` passes for the fixture.
- The test `All front content lines are within the page 1 content boundary.` passes for the fixture.
- All 29 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `A6 Geometry (Explicit)` in `test/unit/pnpprep/pnpcards/02-explicit-a6-geometry.tests.rb` builds `02-explicit-a6-geometry.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/02-explicit-a6-geometry.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/02-explicit-a6-geometry.tex`

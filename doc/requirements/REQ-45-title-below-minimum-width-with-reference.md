---
status: "draft"
date: 2026-12-22
---

# Title Below Minimum Width With Reference

## Statement

The system shall provide title below minimum width with reference behavior for pnpcards as verified by the Title Below Minimum Width With Reference fixture.

## Rationale

This requirement ensures correct behavior for the title below minimum width with reference feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Below Minimum Width With Reference` compiles and produces the expected PDF output.
- The test `The error identifies the 7 pt minimum and the horizontal cause.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Below Minimum Width With Reference` in `test/unit/pnpprep/pnpcards/45-title-below-minimum-width-with-reference.tests.rb` builds `45-title-below-minimum-width-with-reference.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/45-title-below-minimum-width-with-reference.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/45-title-below-minimum-width-with-reference.tex`

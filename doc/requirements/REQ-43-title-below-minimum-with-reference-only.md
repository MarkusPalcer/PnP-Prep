---
status: "draft"
date: 2026-12-22
---

# Title Below Minimum With Reference Only

## Statement

The system shall provide title below minimum with reference only behavior for pnpcards as verified by the Title Below Minimum With Reference Only fixture.

## Rationale

This requirement ensures correct behavior for the title below minimum with reference only feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Below Minimum With Reference Only` compiles and produces the expected PDF output.
- The test `The error identifies the 7 pt minimum and the horizontal cause.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Below Minimum With Reference Only` in `test/unit/pnpprep/pnpcards/43-title-below-minimum-with-reference-only.tests.rb` builds `43-title-below-minimum-reference-only.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/43-title-below-minimum-with-reference-only.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/43-title-below-minimum-reference-only.tex`

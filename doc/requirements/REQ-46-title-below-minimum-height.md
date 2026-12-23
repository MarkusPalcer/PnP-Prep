---
status: "draft"
date: 2026-12-22
---

# Title Below Minimum Height

## Statement

The system shall provide title below minimum height behavior for pnpcards as verified by the Title Below Minimum Height fixture.

## Rationale

This requirement ensures correct behavior for the title below minimum height feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Below Minimum Height` compiles and produces the expected PDF output.
- The test `The error identifies the 7 pt minimum and the vertical cause.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Below Minimum Height` in `test/unit/pnpprep/pnpcards/46-title-below-minimum-height.tests.rb` builds `46-title-below-minimum-height.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/46-title-below-minimum-height.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/46-title-below-minimum-height.tex`

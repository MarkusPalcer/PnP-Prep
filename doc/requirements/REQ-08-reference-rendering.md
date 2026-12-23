---
status: "draft"
date: 2026-12-22
---

# Reference Rendering

## Statement

The system shall provide reference rendering behavior for pnpcards as verified by the Reference Rendering fixture.

## Rationale

This requirement ensures correct behavior for the reference rendering feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Reference Rendering` compiles and produces the expected PDF output.
- The test `Normal and debug reference cards keep their page count and front/back order.` passes for the fixture.
- The test `A single-line reference prints completely within its own area.` passes for the fixture.
- The test `An explicit two-line reference keeps both lines in order and within the reference area.` passes for the fixture.
- All 12 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `Reference Rendering` in `test/unit/pnpprep/pnpcards/08-reference-rendering.tests.rb` builds `08-reference-rendering.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/08-reference-rendering.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/08-reference-rendering.tex`

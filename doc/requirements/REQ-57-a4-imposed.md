---
status: "draft"
date: 2026-12-22
---

# A4 Imposed

## Statement

The system shall provide a4 imposed behavior for pnpcards as verified by the A4 Imposed Layout fixture.

## Rationale

This requirement ensures correct behavior for the a4 imposed layout feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A4 Imposed Layout` compiles and produces the expected PDF output.
- The test `Three A5 page pairs become two A4 front/back pairs.` passes for the fixture.
- The test `A5 page pairs are held until two complete pairs are ready.` passes for the fixture.
- The test `All imposed pages are A4 landscape.` passes for the fixture.
- All 8 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `A4 Imposed Layout` in `test/unit/pnpprep/pnpcards/57-a4-imposed.tests.rb` builds `57-a4-imposed.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/57-a4-imposed.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/57-a4-imposed.tex`

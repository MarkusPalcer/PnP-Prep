---
status: "draft"
date: 2026-12-22
---

# A5 Imposed

## Statement

The system shall provide a5 imposed behavior for pnpcards as verified by the A5 Imposed Layout fixture.

## Rationale

This requirement ensures correct behavior for the a5 imposed layout feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A5 Imposed Layout` compiles and produces the expected PDF output.
- The test `Three cards are imposed as two front/back page pairs.` passes for the fixture.
- The test `The first page pair is emitted as soon as the second card is complete.` passes for the fixture.
- The test `All imposed pages are A5 portrait.` passes for the fixture.
- All 8 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `A5 Imposed Layout` in `test/unit/pnpprep/pnpcards/56-a5-imposed.tests.rb` builds `56-a5-imposed.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/56-a5-imposed.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/56-a5-imposed.tex`

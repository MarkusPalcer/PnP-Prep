---
status: "draft"
date: 2026-12-22
---

# Decision Multi Pass Tall

## Statement

The system shall provide decision multi pass tall behavior for pnpcards as verified by the Decision Multi Pass Tall fixture.

## Rationale

This requirement ensures correct behavior for the decision multi pass tall feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Decision Multi Pass Tall` compiles and produces the expected PDF output.
- The test `Produces a two-sided card.` passes for the fixture.
- The test `The decision content is present on one of the pages.` passes for the fixture.
- The test `Passes render in source order before the fail.` passes for the fixture.
- All 4 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `Decision Multi Pass Tall` in `test/unit/pnpprep/pnpcards/91-decision-multi-pass-tall.tests.rb` builds `91-decision-multi-pass-tall.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/91-decision-multi-pass-tall.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/91-decision-multi-pass-tall.tex`

---
status: "draft"
date: 2026-12-22
---

# Decision Split Pass Fail

## Statement

The system shall provide decision split pass fail behavior for pnpcards as verified by the Decision Split Pass Fail fixture.

## Rationale

This requirement ensures correct behavior for the decision split pass fail feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Decision Split Pass Fail` compiles and produces the expected PDF output.
- The test `Produces a two-sided card.` passes for the fixture.
- The test `Front page holds the condition, pass and fail sections.` passes for the fixture.
- The test `Sections render in condition, pass, fail order.` passes for the fixture.
- All 4 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `Decision Split Pass Fail` in `test/unit/pnpprep/pnpcards/87-decision-split-pass-fail.tests.rb` builds `87-decision-split-pass-fail.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/87-decision-split-pass-fail.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/87-decision-split-pass-fail.tex`

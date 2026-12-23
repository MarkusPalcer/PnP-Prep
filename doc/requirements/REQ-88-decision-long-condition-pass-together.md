---
status: "draft"
date: 2026-12-22
---

# Decision Long Condition Pass Together

## Statement

The system shall provide decision long condition pass together behavior for pnpcards as verified by the Decision Long Condition Pass Together fixture.

## Rationale

This requirement ensures correct behavior for the decision long condition pass together feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Decision Long Condition Pass Together` compiles and produces the expected PDF output.
- The test `Produces a two-sided card.` passes for the fixture.
- The test `Front page holds the long condition.` passes for the fixture.
- The test `Front page holds the pass so the condition is not stranded alone.` passes for the fixture.
- All 5 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `Decision Long Condition Pass Together` in `test/unit/pnpprep/pnpcards/90-decision-long-condition-pass-together.tests.rb` builds `90-decision-long-condition-pass-together.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/90-decision-long-condition-pass-together.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/90-decision-long-condition-pass-together.tex`

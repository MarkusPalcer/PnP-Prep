---
status: "draft"
date: 2026-12-22
---

# Decision Multi Pass Order

## Statement

The system shall provide decision multi pass order behavior for pnpcards as verified by the Decision Multi Pass Order fixture.

## Rationale

This requirement ensures correct behavior for the decision multi pass order feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Decision Multi Pass Order` compiles and produces the expected PDF output.
- The test `Produces a two-sided card.` passes for the fixture.
- The test `Front page holds condition, both passes and the fail.` passes for the fixture.
- The test `Passes render in source order before the fail.` passes for the fixture.
- All 5 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `Decision Multi Pass Order` in `test/unit/pnpprep/pnpcards/89-decision-multi-pass-order.tests.rb` builds `89-decision-multi-pass-order.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/89-decision-multi-pass-order.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/89-decision-multi-pass-order.tex`

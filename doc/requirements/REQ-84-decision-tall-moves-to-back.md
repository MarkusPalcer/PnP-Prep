---
status: "draft"
date: 2026-12-22
---

# Decision Tall Moves To Back

## Statement

The system shall provide decision tall moves to back behavior for pnpcards as verified by the Decision Tall Moves To Back fixture.

## Rationale

This requirement ensures correct behavior for the decision tall moves to back feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Decision Tall Moves To Back` compiles and produces the expected PDF output.
- The test `Produces a two-sided card.` passes for the fixture.
- The test `Front page holds only the card title, not the decision.` passes for the fixture.
- The test `Back page holds the full decision.` passes for the fixture.
- All 5 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `Decision Tall Moves To Back` in `test/unit/pnpprep/pnpcards/88-decision-tall-moves-to-back.tests.rb` builds `88-decision-tall-moves-to-back.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/88-decision-tall-moves-to-back.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/88-decision-tall-moves-to-back.tex`

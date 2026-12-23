---
status: "draft"
date: 2026-12-22
---

# A6 Card

## Statement

The system shall provide a6 card behavior for pnpcards as verified by the A6 Card API fixture.

## Rationale

This requirement ensures correct behavior for the a6 card api feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A6 Card API` compiles and produces the expected PDF output.
- The test `The environment, shortcut, and card alias each produce a two-sided card.` passes for the fixture.
- The test `All cards use A6 landscape pages.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `A6 Card API` in `test/unit/pnpprep/pnpcards/58-a6-card.tests.rb` builds `58-a6-card.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/58-a6-card.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/58-a6-card.tex`

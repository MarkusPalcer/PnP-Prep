---
status: "draft"
date: 2026-12-22
---

# A5 Card

## Statement

The system shall provide a5 card behavior for pnpcards as verified by the A5 Card API fixture.

## Rationale

This requirement ensures correct behavior for the a5 card api feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A5 Card API` compiles and produces the expected PDF output.
- The test `The environment, shortcut, and card alias each produce a two-sided card.` passes for the fixture.
- The test `All cards use full A5 portrait pages.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `A5 Card API` in `test/unit/pnpprep/pnpcards/57-a5-card.tests.rb` builds `57-a5-card.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/57-a5-card.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/57-a5-card.tex`

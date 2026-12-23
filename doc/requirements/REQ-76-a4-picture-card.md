---
status: "draft"
date: 2026-12-22
---

# A4 Picture Card

## Statement

The system shall provide a4 picture card behavior for pnpcards as verified by the A4 Imposed Picture Card fixture.

## Rationale

This requirement ensures correct behavior for the a4 imposed picture card feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A4 Imposed Picture Card` compiles and produces the expected PDF output.
- The test `The adaptive picture alias uses a full A5 pair before A4 imposition.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `A4 Imposed Picture Card` in `test/unit/pnpprep/pnpcards/75-a4-picture-card.tests.rb` builds `75-a4-picture-card.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/75-a4-picture-card.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/75-a4-picture-card.tex`

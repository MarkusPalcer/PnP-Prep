---
status: "draft"
date: 2026-12-22
---

# Adaptive Picture Card

## Statement

The system shall provide adaptive picture card behavior for pnpcards as verified by the Adaptive Picture Card fixture.

## Rationale

This requirement ensures correct behavior for the adaptive picture card feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Adaptive Picture Card` compiles and produces the expected PDF output.
- The test `The adaptive picture alias selects A5 directly instead of an imposed A6 slot.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Adaptive Picture Card` in `test/unit/pnpprep/pnpcards/71-adaptive-picture-card.tests.rb` builds `71-adaptive-picture-card.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/71-adaptive-picture-card.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/71-adaptive-picture-card.tex`

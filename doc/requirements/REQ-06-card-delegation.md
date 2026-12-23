---
status: "draft"
date: 2026-12-22
---

# Card Delegation

## Statement

The system shall provide card delegation behavior for pnpcards as verified by the Card Delegation fixture.

## Rationale

This requirement ensures correct behavior for the card delegation feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Card Delegation` compiles and produces the expected PDF output.
- The test `The Card command preserves legacy calls and delegates its optional reference, title, and content.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Card Delegation` in `test/unit/pnpprep/pnpcards/06-card-delegation.tests.rb` builds `06-card-delegation.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/06-card-delegation.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/06-card-delegation.tex`

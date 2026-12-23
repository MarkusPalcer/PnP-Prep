---
status: "draft"
date: 2026-12-22
---

# Card Specific Title Scaling

## Statement

The system shall provide card specific title scaling behavior for pnpcards as verified by the Card Specific Title Scaling fixture.

## Rationale

This requirement ensures correct behavior for the card specific title scaling feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Card Specific Title Scaling` compiles and produces the expected PDF output.
- The test `Short and long titles keep per-card sizes in both orders and through both APIs.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Card Specific Title Scaling` in `test/unit/pnpprep/pnpcards/42-card-specific-title-scaling.tests.rb` builds `42-card-specific-title-scaling.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/42-card-specific-title-scaling.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/42-card-specific-title-scaling.tex`

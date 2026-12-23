---
status: "draft"
date: 2026-12-22
---

# Card Reference State

## Statement

The system shall provide card reference state behavior for pnpcards as verified by the Card Reference State fixture.

## Rationale

This requirement ensures correct behavior for the card reference state feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Card Reference State` compiles and produces the expected PDF output.
- The test `Missing, empty, whitespace-only, and relax-only references are absent.` passes for the fixture.
- The test `Visible, formatted, macro-generated, and command references are present per card.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Card Reference State` in `test/unit/pnpprep/pnpcards/07-card-reference-state.tests.rb` builds `07-card-reference-state.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/07-card-reference-state.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/07-card-reference-state.tex`

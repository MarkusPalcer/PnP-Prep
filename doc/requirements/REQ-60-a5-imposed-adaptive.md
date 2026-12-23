---
status: "draft"
date: 2026-12-22
---

# A5 Imposed Adaptive

## Statement

The system shall provide a5 imposed adaptive behavior for pnpcards as verified by the A5 Imposed Adaptive Cards fixture.

## Rationale

This requirement ensures correct behavior for the a5 imposed adaptive cards feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A5 Imposed Adaptive Cards` compiles and produces the expected PDF output.
- The test `An A5 card is output immediately while a single A6 card remains pending.` passes for the fixture.
- The test `A later A6 card completes the imposed pair after the immediate A5 output.` passes for the fixture.
- The test `Explicit-break overflow falls back to A5 without moving the break.` passes for the fixture.
- All 4 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `A5 Imposed Adaptive Cards` in `test/unit/pnpprep/pnpcards/59-a5-imposed-adaptive.tests.rb` builds `59-a5-imposed-adaptive.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/59-a5-imposed-adaptive.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/59-a5-imposed-adaptive.tex`

---
status: "draft"
date: 2026-12-22
---

# A5 Imposed Too Long

## Statement

The system shall provide a5 imposed too long behavior for pnpcards as verified by the A5 Imposed Card Too Long fixture.

## Rationale

This requirement ensures correct behavior for the a5 imposed card too long feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A5 Imposed Card Too Long` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `A5 Imposed Card Too Long` in `test/unit/pnpprep/pnpcards/60-a5-imposed-too-long.tests.rb` builds `60-a5-imposed-too-long.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/60-a5-imposed-too-long.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/60-a5-imposed-too-long.tex`

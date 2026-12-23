---
status: "draft"
date: 2026-12-22
---

# Reference Near Boundary

## Statement

The system shall provide reference near boundary behavior for pnpcards as verified by the Reference Near Boundary fixture.

## Rationale

This requirement ensures correct behavior for the reference near boundary feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Reference Near Boundary` compiles and produces the expected PDF output.
- The test `Near-width reference text is visible at the right edge of its own reference area.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Reference Near Boundary` in `test/unit/pnpprep/pnpcards/14-reference-near-boundary.tests.rb` builds `14-reference-near-boundary.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/14-reference-near-boundary.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/14-reference-near-boundary.tex`

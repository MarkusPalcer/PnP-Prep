---
status: "draft"
date: 2026-12-22
---

# Debug Frame Equivalence

## Statement

The system shall provide debug frame equivalence behavior for pnpcards as verified by the Debug Frame Equivalence fixture.

## Rationale

This requirement ensures correct behavior for the debug frame equivalence feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Debug Frame Equivalence` compiles and produces the expected PDF output.
- The test `Normal and debug cards have identical text lines and positions.` passes for the fixture.
- The test `The Card command and card environment have identical text lines and positions.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Debug Frame Equivalence` in `test/unit/pnpprep/pnpcards/05-debug-frame-equivalence.tests.rb` builds `05-debug-frame-equivalence.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/05-debug-frame-equivalence.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/05-debug-frame-equivalence.tex`

---
status: "draft"
date: 2026-12-22
---

# Title Height Fitting

## Statement

The system shall provide title height fitting behavior for pnpcards as verified by the Title Height Fitting fixture.

## Rationale

This requirement ensures correct behavior for the title height fitting feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Height Fitting` compiles and produces the expected PDF output.
- The test `A title 0.1 mm higher than its area is scaled to fit.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Height Fitting` in `test/unit/pnpprep/pnpcards/21-title-height-fitting.tests.rb` builds `21-title-too-high.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/21-title-height-fitting.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/21-title-too-high.tex`

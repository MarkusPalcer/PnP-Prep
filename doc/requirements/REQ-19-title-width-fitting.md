---
status: "draft"
date: 2026-12-22
---

# Title Width Fitting

## Statement

The system shall provide title width fitting behavior for pnpcards as verified by the Title Width Fitting fixture.

## Rationale

This requirement ensures correct behavior for the title width fitting feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Width Fitting` compiles and produces the expected PDF output.
- The test `A title 0.1 mm wider than its area is scaled to fit.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Width Fitting` in `test/unit/pnpprep/pnpcards/19-title-width-fitting.tests.rb` builds `19-title-too-wide.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/19-title-width-fitting.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/19-title-too-wide.tex`

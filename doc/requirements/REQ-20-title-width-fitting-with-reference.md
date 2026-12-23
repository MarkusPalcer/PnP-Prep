---
status: "draft"
date: 2026-12-22
---

# Title Width Fitting With Reference

## Statement

The system shall provide title width fitting with reference behavior for pnpcards as verified by the Title Width Fitting With Reference fixture.

## Rationale

This requirement ensures correct behavior for the title width fitting with reference feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Width Fitting With Reference` compiles and produces the expected PDF output.
- The test `A referenced title 0.1 mm wider than its area stays separate from the reference.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Width Fitting With Reference` in `test/unit/pnpprep/pnpcards/20-title-width-fitting-with-reference.tests.rb` builds `20-title-too-wide-with-reference.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/20-title-width-fitting-with-reference.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/20-title-too-wide-with-reference.tex`

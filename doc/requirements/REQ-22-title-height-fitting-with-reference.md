---
status: "draft"
date: 2026-12-22
---

# Title Height Fitting With Reference

## Statement

The system shall provide title height fitting with reference behavior for pnpcards as verified by the Title Height Fitting With Reference fixture.

## Rationale

This requirement ensures correct behavior for the title height fitting with reference feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Height Fitting With Reference` compiles and produces the expected PDF output.
- The test `A referenced title 0.1 mm higher than its area is scaled to fit.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Height Fitting With Reference` in `test/unit/pnpprep/pnpcards/22-title-height-fitting-with-reference.tests.rb` builds `22-title-too-high-with-reference.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/22-title-height-fitting-with-reference.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/22-title-too-high-with-reference.tex`

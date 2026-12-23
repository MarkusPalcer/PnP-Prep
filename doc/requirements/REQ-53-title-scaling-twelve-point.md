---
status: "draft"
date: 2026-12-22
---

# Title Scaling Twelve Point

## Statement

The system shall provide title scaling twelve point behavior for pnpcards as verified by the Title Scaling Twelve Point fixture.

## Rationale

This requirement ensures correct behavior for the title scaling twelve point feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Scaling Twelve Point` compiles and produces the expected PDF output.
- The test `The 10 pt base is independent of the document default and long text shrinks above 7 pt.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Scaling Twelve Point` in `test/unit/pnpprep/pnpcards/52-title-scaling-twelve-point.tests.rb` builds `52-title-scaling-twelve-point.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/52-title-scaling-twelve-point.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/52-title-scaling-twelve-point.tex`

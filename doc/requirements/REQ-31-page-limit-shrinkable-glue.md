---
status: "draft"
date: 2026-12-22
---

# Page Limit Shrinkable Glue

## Statement

The system shall provide page limit shrinkable glue behavior for pnpcards as verified by the Page Limit Shrinkable Glue fixture.

## Rationale

This requirement ensures correct behavior for the page limit shrinkable glue feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Page Limit Shrinkable Glue` compiles and produces the expected PDF output.
- The test `Shrinkable spacing at the boundary remains valid.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Page Limit Shrinkable Glue` in `test/unit/pnpprep/pnpcards/31-page-limit-shrinkable-glue.tests.rb` builds `31-page-limit-shrinkable-glue.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/31-page-limit-shrinkable-glue.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/31-page-limit-shrinkable-glue.tex`

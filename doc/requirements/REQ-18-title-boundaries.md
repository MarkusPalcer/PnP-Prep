---
status: "draft"
date: 2026-12-22
---

# Title Boundaries

## Statement

The system shall provide title boundaries behavior for pnpcards as verified by the Title Boundaries fixture.

## Rationale

This requirement ensures correct behavior for the title boundaries feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Boundaries` compiles and produces the expected PDF output.
- The test `Normal titles scale from one 10 pt bold line and are height-limited with or without a reference.` passes for the fixture.
- The test `Titles just inside each width and the shared intermediate title are accepted.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Boundaries` in `test/unit/pnpprep/pnpcards/18-title-boundaries.tests.rb` builds `18-title-boundaries.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/18-title-boundaries.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/18-title-boundaries.tex`

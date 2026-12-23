---
status: "draft"
date: 2026-12-22
---

# Title Exact 7 Pt

## Statement

The system shall provide title exact 7 pt behavior for pnpcards as verified by the Title Exact 7 pt fixture.

## Rationale

This requirement ensures correct behavior for the title exact 7 pt feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Exact 7 pt` compiles and produces the expected PDF output.
- The test `Exactly 7 pt remains valid and fills each available title width.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Exact 7 pt` in `test/unit/pnpprep/pnpcards/48-title-exact-7-pt.tests.rb` builds `48-title-exact-7-pt.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/48-title-exact-7-pt.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/48-title-exact-7-pt.tex`

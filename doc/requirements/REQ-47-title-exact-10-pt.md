---
status: "draft"
date: 2026-12-22
---

# Title Exact 10 Pt

## Statement

The system shall provide title exact 10 pt behavior for pnpcards as verified by the Title Exact 10 pt fixture.

## Rationale

This requirement ensures correct behavior for the title exact 10 pt feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Exact 10 pt` compiles and produces the expected PDF output.
- The test `A title exactly at the 10 pt horizontal boundary keeps its base size.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Exact 10 pt` in `test/unit/pnpprep/pnpcards/47-title-exact-10-pt.tests.rb` builds `47-title-exact-10-pt.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/47-title-exact-10-pt.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/47-title-exact-10-pt.tex`

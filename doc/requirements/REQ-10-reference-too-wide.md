---
status: "draft"
date: 2026-12-22
---

# Reference Too Wide

## Statement

The system shall provide reference too wide behavior for pnpcards as verified by the Reference Too Wide fixture.

## Rationale

This requirement ensures correct behavior for the reference too wide feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Reference Too Wide` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Reference Too Wide` in `test/unit/pnpprep/pnpcards/10-reference-too-wide.tests.rb` builds `10-reference-too-wide.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/10-reference-too-wide.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/10-reference-too-wide.tex`

---
status: "draft"
date: 2026-12-22
---

# Reference First Line Too Wide

## Statement

The system shall provide reference first line too wide behavior for pnpcards as verified by the Reference First Line Too Wide fixture.

## Rationale

This requirement ensures correct behavior for the reference first line too wide feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Reference First Line Too Wide` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Reference First Line Too Wide` in `test/unit/pnpprep/pnpcards/13-reference-first-line-too-wide.tests.rb` builds `13-reference-first-line-too-wide.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/13-reference-first-line-too-wide.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/13-reference-first-line-too-wide.tex`

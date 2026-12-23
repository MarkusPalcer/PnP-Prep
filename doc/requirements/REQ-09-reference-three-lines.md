---
status: "draft"
date: 2026-12-22
---

# Reference Three Lines

## Statement

The system shall provide reference three lines behavior for pnpcards as verified by the Reference Three Lines fixture.

## Rationale

This requirement ensures correct behavior for the reference three lines feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Reference Three Lines` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Reference Three Lines` in `test/unit/pnpprep/pnpcards/09-reference-three-lines.tests.rb` builds `09-reference-three-lines.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/09-reference-three-lines.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/09-reference-three-lines.tex`

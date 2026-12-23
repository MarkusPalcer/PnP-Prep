---
status: "draft"
date: 2026-12-22
---

# Reference Too High

## Statement

The system shall provide reference too high behavior for pnpcards as verified by the Reference Too High fixture.

## Rationale

This requirement ensures correct behavior for the reference too high feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Reference Too High` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Reference Too High` in `test/unit/pnpprep/pnpcards/11-reference-too-high.tests.rb` builds `11-reference-too-high.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/11-reference-too-high.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/11-reference-too-high.tex`

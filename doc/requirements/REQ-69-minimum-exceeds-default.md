---
status: "draft"
date: 2026-12-22
---

# Minimum Exceeds Default

## Statement

The system shall provide minimum exceeds default behavior for pnpcards as verified by the Minimum Exceeds Default fixture.

## Rationale

This requirement ensures correct behavior for the minimum exceeds default feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Minimum Exceeds Default` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Minimum Exceeds Default` in `test/unit/pnpprep/pnpcards/68-minimum-exceeds-default.tests.rb` builds `68-minimum-exceeds-default.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/68-minimum-exceeds-default.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/68-minimum-exceeds-default.tex`

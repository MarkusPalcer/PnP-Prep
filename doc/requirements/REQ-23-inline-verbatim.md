---
status: "draft"
date: 2026-12-22
---

# Inline Verbatim

## Statement

The system shall provide inline verbatim behavior for pnpcards as verified by the Inline Verbatim fixture.

## Rationale

This requirement ensures correct behavior for the inline verbatim feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Inline Verbatim` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Inline Verbatim` in `test/unit/pnpprep/pnpcards/23-inline-verbatim.tests.rb` builds `23-inline-verbatim.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/23-inline-verbatim.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/23-inline-verbatim.tex`

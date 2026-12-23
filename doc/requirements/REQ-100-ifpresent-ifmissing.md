---
status: "draft"
date: 2026-12-22
---

# Ifpresent Ifmissing

## Statement

The system shall provide ifpresent ifmissing behavior for pnp-blueprint as verified by the IfPresent and IfMissing fixture.

## Rationale

This requirement ensures correct behavior for the ifpresent and ifmissing feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `IfPresent and IfMissing` compiles and produces the expected PDF output.
- The test `Object A is displayed.` passes for the fixture.
- The test `Object A shows 'Present: VALUE'.` passes for the fixture.
- The test `Object B is displayed.` passes for the fixture.
- All 14 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `IfPresent and IfMissing` in `test/unit/pnpprep/pnp-blueprint/07-ifpresent-ifmissing-tests.rb` builds `07-ifpresent-ifmissing.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnp-blueprint/07-ifpresent-ifmissing-tests.rb`
- Test fixture source: `test/unit/pnpprep/pnp-blueprint/07-ifpresent-ifmissing.tex`

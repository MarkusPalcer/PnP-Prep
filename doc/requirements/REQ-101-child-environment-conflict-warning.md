---
status: "draft"
date: 2026-12-22
---

# Child Environment Conflict Warning

## Statement

The system shall provide child environment conflict warning behavior for pnp-blueprint as verified by the Child Environment Conflicts fixture.

## Rationale

This requirement ensures correct behavior for the child environment conflicts feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Child Environment Conflicts` compiles and produces the expected PDF output.
- The test `Enemy: Goblin is displayed.` passes for the fixture.
- The test `CHILD - Leather is displayed.` passes for the fixture.
- The test `A child alias may shadow an existing environment.` passes for the fixture.
- All 14 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `Child Environment Conflicts` in `test/unit/pnpprep/pnp-blueprint/08-child-environment-conflict-warning-tests.rb` builds `08-child-environment-conflict-warning.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnp-blueprint/08-child-environment-conflict-warning-tests.rb`
- Test fixture source: `test/unit/pnpprep/pnp-blueprint/08-child-environment-conflict-warning.tex`

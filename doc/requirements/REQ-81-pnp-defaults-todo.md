---
status: "draft"
date: 2026-12-22
---

# Pnp Defaults Todo

## Statement

The system shall provide pnp defaults todo behavior for pnpcards as verified by the PnP-Defaults Todo Command in pnpcards fixture.

## Rationale

This requirement ensures correct behavior for the pnp-defaults todo command in pnpcards feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `PnP-Defaults Todo Command in pnpcards` compiles and produces the expected PDF output.
- The test `Todo command content appears on card front.` passes for the fixture.
- The test `Todo card back is blank.` passes for the fixture.
- The test `Todo front is visible and back is raster-white.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `PnP-Defaults Todo Command in pnpcards` in `test/unit/pnpprep/pnpcards/86-pnp-defaults-todo.tests.rb` builds `86-pnp-defaults-todo.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/86-pnp-defaults-todo.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/86-pnp-defaults-todo.tex`

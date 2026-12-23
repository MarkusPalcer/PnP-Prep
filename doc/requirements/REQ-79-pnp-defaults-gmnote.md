---
status: "draft"
date: 2026-12-22
---

# Pnp Defaults Gmnote

## Statement

The system shall provide pnp defaults gmnote behavior for pnpcards as verified by the PnP-Defaults GM Note Command in pnpcards fixture.

## Rationale

This requirement ensures correct behavior for the pnp-defaults gm note command in pnpcards feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `PnP-Defaults GM Note Command in pnpcards` compiles and produces the expected PDF output.
- The test `GM note command content appears on card front.` passes for the fixture.
- The test `GM note card back is blank.` passes for the fixture.
- The test `GM note front is visible and back is raster-white.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `PnP-Defaults GM Note Command in pnpcards` in `test/unit/pnpprep/pnpcards/83-pnp-defaults-gmnote.tests.rb` builds `83-pnp-defaults-gmnote.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/83-pnp-defaults-gmnote.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/83-pnp-defaults-gmnote.tex`

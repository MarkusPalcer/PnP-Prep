---
status: "draft"
date: 2026-12-22
---

# Pnp Defaults Gm

## Statement

The system shall provide pnp defaults gm behavior for pnpcards as verified by the PnP-Defaults GM Environment in pnpcards fixture.

## Rationale

This requirement ensures correct behavior for the pnp-defaults gm environment in pnpcards feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `PnP-Defaults GM Environment in pnpcards` compiles and produces the expected PDF output.
- The test `GM environment content appears on card front.` passes for the fixture.
- The test `GM card back is blank.` passes for the fixture.
- The test `GM front is visible and back is raster-white.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `PnP-Defaults GM Environment in pnpcards` in `test/unit/pnpprep/pnpcards/82-pnp-defaults-gm.tests.rb` builds `82-pnp-defaults-gm.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/82-pnp-defaults-gm.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/82-pnp-defaults-gm.tex`

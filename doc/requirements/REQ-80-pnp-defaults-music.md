---
status: "draft"
date: 2026-12-22
---

# Pnp Defaults Music

## Statement

The system shall provide pnp defaults music behavior for pnpcards as verified by the PnP-Defaults Music Command in pnpcards fixture.

## Rationale

This requirement ensures correct behavior for the pnp-defaults music command in pnpcards feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `PnP-Defaults Music Command in pnpcards` compiles and produces the expected PDF output.
- The test `Music command content appears on card front.` passes for the fixture.
- The test `Music card back is blank.` passes for the fixture.
- The test `Music front is visible and back is raster-white.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `PnP-Defaults Music Command in pnpcards` in `test/unit/pnpprep/pnpcards/85-pnp-defaults-music.tests.rb` builds `85-pnp-defaults-music.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/85-pnp-defaults-music.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/85-pnp-defaults-music.tex`

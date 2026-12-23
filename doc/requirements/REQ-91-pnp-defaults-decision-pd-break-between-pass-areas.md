---
status: "draft"
date: 2026-12-22
---

# Pnp Defaults Decision Pd Break Between Pass Areas

## Statement

The system shall provide pnp defaults decision pd break between pass areas behavior for pnpcards as verified by the PnP-Defaults Decision multiple passes and fail split fixture.

## Rationale

This requirement ensures correct behavior for the pnp-defaults decision multiple passes and fail split feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `PnP-Defaults Decision multiple passes and fail split` compiles and produces the expected PDF output.
- The test `All pass entries stay on the front and the fail section moves to the back.` passes for the fixture.
- The test `Both pages are visible.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `PnP-Defaults Decision multiple passes and fail split` in `test/unit/pnpprep/pnpcards/91-pnp-defaults-decision-pd-break-between-pass-areas.tests.rb` builds `91-pnp-defaults-decision-pd-break-between-pass-areas.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/91-pnp-defaults-decision-pd-break-between-pass-areas.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/91-pnp-defaults-decision-pd-break-between-pass-areas.tex`

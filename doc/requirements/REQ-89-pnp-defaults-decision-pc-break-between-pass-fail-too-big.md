---
status: "draft"
date: 2026-12-22
---

# Pnp Defaults Decision Pc Break Between Pass Fail Too Big

## Statement

The system shall provide pnp defaults decision pc break between pass fail too big behavior for pnpcards as verified by the PnP-Defaults Decision no break between condition and pass fixture.

## Rationale

This requirement ensures correct behavior for the pnp-defaults decision no break between condition and pass feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `PnP-Defaults Decision no break between condition and pass` compiles and produces the expected PDF output.
- The test `The condition is not stranded on the front when pass does not fit after it.` passes for the fixture.
- The test `Both pages are visible.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `PnP-Defaults Decision no break between condition and pass` in `test/unit/pnpprep/pnpcards/90-pnp-defaults-decision-pc-break-between-pass-fail-too-big.tests.rb` builds `90-pnp-defaults-decision-pc-break-between-pass-fail-too-big.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/90-pnp-defaults-decision-pc-break-between-pass-fail-too-big.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/90-pnp-defaults-decision-pc-break-between-pass-fail-too-big.tex`

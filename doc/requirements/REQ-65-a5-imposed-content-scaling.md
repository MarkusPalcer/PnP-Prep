---
status: "draft"
date: 2026-12-22
---

# A5 Imposed Content Scaling

## Statement

The system shall provide a5 imposed content scaling behavior for pnpcards as verified by the A5 Imposed Content Scaling fixture.

## Rationale

This requirement ensures correct behavior for the a5 imposed content scaling feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A5 Imposed Content Scaling` compiles and produces the expected PDF output.
- The test `A6 failure retries at A5 with fresh independent front and back scales.` passes for the fixture.
- The test `Scaled fallback lines stay within their front and back content areas.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `A5 Imposed Content Scaling` in `test/unit/pnpprep/pnpcards/64-a5-imposed-content-scaling.tests.rb` builds `64-a5-imposed-content-scaling.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/64-a5-imposed-content-scaling.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/64-a5-imposed-content-scaling.tex`

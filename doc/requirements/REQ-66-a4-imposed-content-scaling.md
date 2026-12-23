---
status: "draft"
date: 2026-12-22
---

# A4 Imposed Content Scaling

## Statement

The system shall provide a4 imposed content scaling behavior for pnpcards as verified by the A4 Imposed Content Scaling fixture.

## Rationale

This requirement ensures correct behavior for the a4 imposed content scaling feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A4 Imposed Content Scaling` compiles and produces the expected PDF output.
- The test `A6 failure retries at A5 and imposes the scaled pair on A4.` passes for the fixture.
- The test `The fallback title text stays completely inside the left A5 title area.` passes for the fixture.
- The test `Scaled fallback body lines stay within the left A5 front and back content areas.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `A4 Imposed Content Scaling` in `test/unit/pnpprep/pnpcards/65-a4-imposed-content-scaling.tests.rb` builds `65-a4-imposed-content-scaling.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/65-a4-imposed-content-scaling.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/65-a4-imposed-content-scaling.tex`

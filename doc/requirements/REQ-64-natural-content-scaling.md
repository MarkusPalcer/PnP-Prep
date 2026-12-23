---
status: "draft"
date: 2026-12-22
---

# Natural Content Scaling

## Statement

The system shall provide natural content scaling behavior for pnpcards as verified by the Natural Content Scaling fixture.

## Rationale

This requirement ensures correct behavior for the natural content scaling feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Natural Content Scaling` compiles and produces the expected PDF output.
- The test `Natural overflow uses one shared scale across both pages.` passes for the fixture.
- The test `Scaled natural-overflow lines stay within their front and back content areas.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Natural Content Scaling` in `test/unit/pnpprep/pnpcards/63-natural-content-scaling.tests.rb` builds `63-natural-content-scaling.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/63-natural-content-scaling.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/63-natural-content-scaling.tex`

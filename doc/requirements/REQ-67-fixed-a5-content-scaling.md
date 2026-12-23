---
status: "draft"
date: 2026-12-22
---

# Fixed A5 Content Scaling

## Statement

The system shall provide fixed a5 content scaling behavior for pnpcards as verified by the Fixed A5 Content Scaling fixture.

## Rationale

This requirement ensures correct behavior for the fixed a5 content scaling feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Fixed A5 Content Scaling` compiles and produces the expected PDF output.
- The test `A fixed A5 card scales its explicit back side independently.` passes for the fixture.
- The test `Scaled fixed-size lines stay within their front and back content areas.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Fixed A5 Content Scaling` in `test/unit/pnpprep/pnpcards/66-fixed-a5-content-scaling.tests.rb` builds `66-fixed-a5-content-scaling.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/66-fixed-a5-content-scaling.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/66-fixed-a5-content-scaling.tex`

---
status: "draft"
date: 2026-12-22
---

# Content Scaling

## Statement

The system shall provide content scaling behavior for pnpcards as verified by the Explicit Content Scaling fixture.

## Rationale

This requirement ensures correct behavior for the explicit content scaling feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Explicit Content Scaling` compiles and produces the expected PDF output.
- The test `An explicit back side that fits at the minimum font size is rendered.` passes for the fixture.
- The test `The front and back are scaled independently and local font sizes keep their ratio.` passes for the fixture.
- The test `The default 7 pt minimum is the lowest regular text size used.` passes for the fixture.
- All 4 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `Explicit Content Scaling` in `test/unit/pnpprep/pnpcards/62-content-scaling.tests.rb` builds `62-explicit-content-scaling.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/62-content-scaling.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/62-explicit-content-scaling.tex`

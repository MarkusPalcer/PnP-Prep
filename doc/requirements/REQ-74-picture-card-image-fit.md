---
status: "draft"
date: 2026-12-22
---

# Picture Card Image Fit

## Statement

The system shall provide picture card image fit behavior for pnpcards as verified by the Picture Card Image Fit fixture.

## Rationale

This requirement ensures correct behavior for the picture card image fit feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Picture Card Image Fit` compiles and produces the expected PDF output.
- The test `Landscape and portrait images are maximized proportionally and centered in the back area.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Picture Card Image Fit` in `test/unit/pnpprep/pnpcards/73-picture-card-image-fit.tests.rb` builds `73-picture-card-image-fit.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/73-picture-card-image-fit.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/73-picture-card-image-fit.tex`

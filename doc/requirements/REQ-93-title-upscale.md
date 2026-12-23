---
status: "draft"
date: 2026-12-22
---

# Title Upscale

## Statement

The system shall provide title upscale behavior for pnpcards as verified by the Title upscale beyond natural size fixture.

## Rationale

This requirement ensures correct behavior for the title upscale beyond natural size feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title upscale beyond natural size` compiles and produces the expected PDF output.
- The test `A short title is upscaled beyond its natural size; there is no maximum scale cap.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title upscale beyond natural size` in `test/unit/pnpprep/pnpcards/92-title-upscale.tests.rb` builds `92-title-upscale.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/92-title-upscale.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/92-title-upscale.tex`

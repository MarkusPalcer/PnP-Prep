---
status: "draft"
date: 2026-12-22
---

# Supported Card Contents

## Statement

The system shall provide supported card contents behavior for pnpcards as verified by the Supported Card Contents fixture.

## Rationale

This requirement ensures correct behavior for the supported card contents feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Supported Card Contents` compiles and produces the expected PDF output.
- The test `Both APIs preserve text, paragraphs, formatting, lists, and tables in card order.` passes for the fixture.
- The test `All pages from both APIs retain A6 landscape dimensions.` passes for the fixture.
- The test `A printed front is visible and every short-card back is raster-white.` passes for the fixture.
- All 4 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `Supported Card Contents` in `test/unit/pnpprep/pnpcards/24-supported-card-contents.tests.rb` builds `24-supported-card-contents.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/24-supported-card-contents.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/24-supported-card-contents.tex`

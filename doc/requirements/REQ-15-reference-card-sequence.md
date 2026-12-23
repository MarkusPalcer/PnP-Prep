---
status: "draft"
date: 2026-12-22
---

# Reference Card Sequence

## Statement

The system shall provide reference card sequence behavior for pnpcards as verified by the Reference Card Sequence fixture.

## Rationale

This requirement ensures correct behavior for the reference card sequence feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Reference Card Sequence` compiles and produces the expected PDF output.
- The test `Each card has only its own reference and reference frame, never on the back.` passes for the fixture.
- The test `All pages in the normal and debug reference sequence retain A6 landscape dimensions.` passes for the fixture.
- The test `A printed debug front is visible and all short-card backs are raster-white.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Reference Card Sequence` in `test/unit/pnpprep/pnpcards/15-reference-card-sequence.tests.rb` builds `15-reference-card-sequence.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/15-reference-card-sequence.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/15-reference-card-sequence.tex`

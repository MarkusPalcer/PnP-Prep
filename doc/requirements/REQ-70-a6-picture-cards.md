---
status: "draft"
date: 2026-12-22
---

# A6 Picture Cards

## Statement

The system shall provide a6 picture cards behavior for pnpcards as verified by the A6 Picture Cards fixture.

## Rationale

This requirement ensures correct behavior for the a6 picture cards feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A6 Picture Cards` compiles and produces the expected PDF output.
- The test `The environments and shortcuts create one front-text page and one image back each.` passes for the fixture.
- The test `All picture-card pages retain A6 landscape dimensions.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `A6 Picture Cards` in `test/unit/pnpprep/pnpcards/69-a6-picture-cards.tests.rb` builds `69-a6-picture-cards.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/69-a6-picture-cards.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/69-a6-picture-cards.tex`

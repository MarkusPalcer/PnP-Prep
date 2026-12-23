---
status: "draft"
date: 2026-12-22
---

# A5 Picture Cards

## Statement

The system shall provide a5 picture cards behavior for pnpcards as verified by the A5 Picture Cards fixture.

## Rationale

This requirement ensures correct behavior for the a5 picture cards feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `A5 Picture Cards` compiles and produces the expected PDF output.
- The test `The A5 environment and shortcut create text fronts and image backs.` passes for the fixture.
- The test `All picture-card pages retain A5 portrait dimensions.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `A5 Picture Cards` in `test/unit/pnpprep/pnpcards/70-a5-picture-cards.tests.rb` builds `70-a5-picture-cards.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/70-a5-picture-cards.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/70-a5-picture-cards.tex`

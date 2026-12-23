---
status: "draft"
date: 2026-12-22
---

# Empty Cards

## Statement

The system shall provide empty cards behavior for pnpcards as verified by the Empty Cards fixture.

## Rationale

This requirement ensures correct behavior for the empty cards feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Empty Cards` compiles and produces the expected PDF output.
- The test `Fully empty cards from both APIs each retain their own front and back pages.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Empty Cards` in `test/unit/pnpprep/pnpcards/17-empty-cards.tests.rb` builds `17-empty-cards.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/17-empty-cards.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/17-empty-cards.tex`

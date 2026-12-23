---
status: "draft"
date: 2026-12-22
---

# Content Font Size

## Statement

The system shall provide content font size behavior for pnpcards as verified by the Content Font Size — #{layout} fixture.

## Rationale

This requirement ensures correct behavior for the content font size — #{layout} feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Content Font Size — #{layout}` compiles and produces the expected PDF output.
- The test `The preamble setting is applied to card content.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Content Font Size — #{layout}` in `test/unit/pnpprep/pnpcards/61-content-font-size.tests.rb` builds `content-font-size.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/61-content-font-size.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/content-font-size.tex`

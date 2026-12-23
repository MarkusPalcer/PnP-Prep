---
status: "draft"
date: 2026-12-22
---

# Page Limit Valid Breaks

## Statement

The system shall provide page limit valid breaks behavior for pnpcards as verified by the Page Limit Valid Breaks fixture.

## Rationale

This requirement ensures correct behavior for the page limit valid breaks feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Page Limit Valid Breaks` compiles and produces the expected PDF output.
- The test `Empty cards and single beginning or ending breaks stay on their own two pages.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Page Limit Valid Breaks` in `test/unit/pnpprep/pnpcards/38-page-limit-valid-breaks.tests.rb` builds `38-page-limit-valid-breaks.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/38-page-limit-valid-breaks.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/38-page-limit-valid-breaks.tex`

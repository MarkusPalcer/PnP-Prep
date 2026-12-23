---
status: "draft"
date: 2026-12-22
---

# Page Limit Unbreakable

## Statement

The system shall provide page limit unbreakable behavior for pnpcards as verified by the Page Limit Unbreakable fixture.

## Rationale

This requirement ensures correct behavior for the page limit unbreakable feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Page Limit Unbreakable` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Page Limit Unbreakable` in `test/unit/pnpprep/pnpcards/30-page-limit-unbreakable.tests.rb` builds `30-page-limit-unbreakable.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/30-page-limit-unbreakable.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/30-page-limit-unbreakable.tex`

---
status: "draft"
date: 2026-12-22
---

# Page Limit Back One Sp Too High

## Statement

The system shall provide page limit back one sp too high behavior for pnpcards as verified by the Page Limit Back One Sp Too High fixture.

## Rationale

This requirement ensures correct behavior for the page limit back one sp too high feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Page Limit Back One Sp Too High` compiles and produces the expected PDF output.

## Verification Method

Test. The automated unit fixture `Page Limit Back One Sp Too High` in `test/unit/pnpprep/pnpcards/40-page-limit-back-one-sp-too-high.tests.rb` builds `40-page-limit-back-one-sp-too-high.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/40-page-limit-back-one-sp-too-high.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/40-page-limit-back-one-sp-too-high.tex`

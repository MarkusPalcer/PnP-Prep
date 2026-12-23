---
status: "draft"
date: 2026-12-22
---

# Saved Verbatim Workaround

## Statement

The system shall provide saved verbatim workaround behavior for pnpcards as verified by the Saved Verbatim Workaround fixture.

## Rationale

This requirement ensures correct behavior for the saved verbatim workaround feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Saved Verbatim Workaround` compiles and produces the expected PDF output.
- The test `Saved fancyvrb content with special characters renders between surrounding card text.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Saved Verbatim Workaround` in `test/unit/pnpprep/pnpcards/25-saved-verbatim-workaround.tests.rb` builds `25-saved-verbatim-workaround.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/25-saved-verbatim-workaround.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/25-saved-verbatim-workaround.tex`

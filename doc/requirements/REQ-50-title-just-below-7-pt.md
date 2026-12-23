---
status: "draft"
date: 2026-12-22
---

# Title Just Below 7 Pt

## Statement

The system shall provide title just below 7 pt behavior for pnpcards as verified by the Title Just Below 7 pt fixture.

## Rationale

This requirement ensures correct behavior for the title just below 7 pt feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Just Below 7 pt` compiles and produces the expected PDF output.
- The test `A just-under-7-pt title reports the horizontal minimum.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Just Below 7 pt` in `test/unit/pnpprep/pnpcards/49-title-just-below-7-pt.tests.rb` builds `49-title-just-below-7-pt.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/49-title-just-below-7-pt.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/49-title-just-below-7-pt.tex`

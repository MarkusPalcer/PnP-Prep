---
status: "draft"
date: 2026-12-22
---

# Title Upscale No Cap

## Statement

The system shall provide title upscale no cap behavior for pnpcards as verified by the Title Upscale No Cap fixture.

## Rationale

This requirement ensures correct behavior for the title upscale no cap feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Upscale No Cap` compiles and produces the expected PDF output.
- The test `Short title scales up well beyond a normal line to fill the title box, proving no upper cap.` passes for the fixture.
- The test `Long title scales down and stays shorter than the upscaled short title.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Upscale No Cap` in `test/unit/pnpprep/pnpcards/92-title-upscale-no-cap.tests.rb` builds `92-title-upscale-no-cap.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/92-title-upscale-no-cap.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/92-title-upscale-no-cap.tex`

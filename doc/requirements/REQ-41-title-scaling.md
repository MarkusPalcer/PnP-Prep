---
status: "draft"
date: 2026-12-22
---

# Title Scaling

## Statement

The system shall provide title scaling behavior for pnpcards as verified by the Title Scaling fixture.

## Rationale

This requirement ensures correct behavior for the title scaling feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `Title Scaling` compiles and produces the expected PDF output.
- The test `Short titles grow beyond 10 pt and remain height-limited with or without a reference.` passes for the fixture.
- The test `Long titles scale down uniformly to their available widths and stay clear of references.` passes for the fixture.
- The test `Scaled title text remains inside its fixed header area in normal and debug mode.` passes for the fixture.

## Verification Method

Test. The automated unit fixture `Title Scaling` in `test/unit/pnpprep/pnpcards/41-title-scaling.tests.rb` builds `41-title-scaling.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnpcards/41-title-scaling.tests.rb`
- Test fixture source: `test/unit/pnpprep/pnpcards/41-title-scaling.tex`

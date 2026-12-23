---
status: "draft"
date: 2026-12-22
---

# Gm Rules

## Statement

The system shall provide gm rules behavior for pnp-gm as verified by the GM Rules fixture.

## Rationale

This requirement ensures correct behavior for the gm rules feature, preventing regressions in rendering and layout.

## Acceptance Criteria

- The fixture `GM Rules` compiles and produces the expected PDF output.
- The test `Compiles successfully` passes for the fixture.
- The test `The gm paragraph has one vertical rule to the left of its text and no visible box edges.` passes for the fixture.
- The test `A multiline gm paragraph keeps its rule aligned beside the paragraph.` passes for the fixture.
- All 15 tests/manual checks in the fixture pass.

## Verification Method

Test. The automated unit fixture `GM Rules` in `test/unit/pnpprep/pnp-gm/01-gm-rules-tests.rb` builds `01-gm-rules.tex` and verifies the described behavior.

## More Information

- Test file: `test/unit/pnpprep/pnp-gm/01-gm-rules-tests.rb`
- Test fixture source: `test/unit/pnpprep/pnp-gm/01-gm-rules.tex`

---
name: test-creation
description: How to write tests for the pnpprep and pnpcards LaTeX classes. Covers the LatexTesting fixture DSL, PDF extraction helpers, the two test styles (automated unit fixtures vs integration manual tests), the pnpcards two-page/card model, decision preloading, page-limit expectations, and the mandatory umlaut rule (use ASCII, not ä/ö/ü, because PDF text extraction splits the diaeresis into a separate ¨ glyph).
---

# Test creation for pnpprep and pnpcards

Use this when you add, change, or debug tests for `pnpprep` (the document
class) or `pnpcards` (the card class). It explains the two test styles, the
LatexTesting DSL, the PDF helper functions, the pnpcards page/card model, the
decision preloading requirement, page-limit expectations, and the umlaut rule.

## The two classes

- `pnpcards` — card class. Lives in `tex/latex/pnpcards/`. A card is **two
  pages** (front, then back).
- `pnpprep` — document class. Lives in `tex/latex/pnpprep/`. Auto-loads
  `[most]{tcolorbox}` (pnpprep.cls ~line 34) and `pnp-decision` (pnpprep.cls
  ~line 44).

Do not assume one class's packages are available in the other.

## Package loading (the key gotcha for decision tests)

- `pnpprep.cls` preloads `tcolorbox[most]` and `pnp-decision`, so decision
  commands work in a `pnpprep` document without extra setup.
- `pnpcards.cls` does **not** load `tcolorbox`, `pnp-decision`, or `pnpprep`.
  Any fixture that uses decision commands in a `pnpcards` document must preload
  them itself, e.g. before the decision:
  `\RequirePackage[most]{tcolorbox}` then `\RequirePackage{pnp-decision}`.
  (Fixtures 87–92 demonstrate this.)

## Test styles

There are two test styles, both driven by the LatexTesting gem:

1. **Automated unit fixtures** (per-fixture `.tests.rb`) — used for `pnpcards`
   and most `pnpprep` area tests under `test/unit/pnpprep/<area>/`. Each fixture
   is a `.tex` source plus a `.tests.rb` that asserts on the generated PDF.
2. **Integration manual tests** — a single `tests.rb` with `manual_test` entries
   (e.g. `test/integration/pnpprep/blueprint-panel/`). These describe what a
   human/agent should verify in the PDF; they are not PDF-assertion code.

Layout: automated fixtures live as `NN-<slug>.tex` + `NN-<slug>.tests.rb` under
`test/unit/pnpprep/pnpcards/` (or a `pnpprep` area). Integration lives as
`test/integration/pnpprep/.../tests.rb` plus `.tex` files. The suite scans
`test/` at run time (`LatexTesting.scan(PROJECT_ROOT/test, ...)`), so no listing
step is required.

## Workflow (automated fixture)

1. Create `NN-<slug>.tex` with a minimal, deterministic document
   (`\documentclass{pnpcards}` or `pnpprep` plus whatever packages are needed).
2. Create `NN-<slug>.tests.rb` that `require_relative 'helpers'` and defines
   `fixture '<Name>' do ... end`, with `file 'NN-<slug>.tex'` and one or more
   `test '<description>' do ... end` blocks.
3. Run it: `rake test:<name>` (or `rake test` for the suite). Iterate until
   green. Prefer ASCII-only fixture text (see the umlaut rule).
4. Add a short note to the relevant KB page (`kb/pnpcards/index.md` or
   `kb/pnpprep/index.md`) if the behavior is a lasting product requirement.

## LatexTesting DSL (reference)

In a `.tests.rb`:

- `fixture 'Name' do file 'NN.tex' ... end` — pairs the PDF source with tests.
- `test 'desc' do ... end` — one assertion block.
- `expect(<value>).to eq/…` — RSpec-style assertions.
- `generated_pdf` — the compiled PDF; `.pages` is the page array
  (`generated_pdf.pages[0]` is the front, `[1]` the back for a card).
- `expect_compilation_failure do ... end` / `requires_log '…'` — for fixtures
  that must fail to compile (e.g. page-limit errors); match the log message.
- `manual_test '…'` — integration-style description, no automated assertion.

Helpers are defined in `test/unit/pnpprep/pnpcards/helpers.rb` (each fixture
does `require_relative 'helpers'`). Load `latextesting` in the Rakefile; the
suite runs through `LatexTesting.run`.

## PDF extraction helpers

All take a HexaPDF page (`generated_pdf.pages[i]`):

- `PDF_TEXT_IN_DRAW_ORDER.call(page)` — concatenates text runs in draw order and
  **strips all whitespace** (`gsub(/\s+/, '')`). Use it for space-free substring
  matching and ordering (`front.index('Zielerreichen')`). Caveat: this helper
  can include phantom/duplicated content if the extractor reads beyond the
  intended page — prefer it for simple presence/order, and sanity-check the
  intended page.
- `PDF_TEXT_LINE_IN_AREA.call(page, expected_text, left_mm:, right_mm:, top_mm:, bottom_mm:)` —
  returns the line if its runs fall inside the given area (millimeters, PDF
  origin top-left). Pass `bottom_mm:` when a title is tall/scaled, otherwise the
  run may fall outside the default box. Returns a `PDF_TEST_TEXT_LINE` (`.text`,
  `.boundary`) or `nil`.
- `text_lines` (from `helpers.rb`/LatexTesting) — preserves spaces and inserts
  hyphenation hyphens; better for human-readable assertions where spacing
  matters.
- `BOUNDARIES_FOR_PAGE_SIZE` (lambda) — returns `:page`, `:title`,
  `:front_content`, `:back_content` and tolerance variants for a page size.
- `A6_PAGE_SIZE` / `A5_PAGE_SIZE` — standard page sizes (mm).
- `log` — the fixture log path (for `requires_log` / debugging).
- Raster helpers (`RASTERIZED_PAGE_HAS_NONWHITE_PIXELS`, etc.) — optional visual
  checks via Ghostscript; use only when text/layout checks are insufficient.

## pnpcards page/card model (what to expect in assertions)

- A card is **always two pages**: front = page 0, back = page 1.
- Content that fits the front body appears on the front, and the back may be
  empty (verified: front has content, page 1 empty).
- A single tall, unsplittable box (e.g. the decision `tcolorbox`) that is taller
  than the front body height is moved **wholesale** to the back; the front then
  holds only the title. Verified: tall decision → page 0 = title only,
  page 1 = the box.
- An explicit page break (`\newpage` after a `\vbox to \pnpcards@frontbodyheight`
  front and `\vbox to \pnpcards@backbodyheight` back, as in fixture 39) yields
  distinct front/back content.
- **No clean pass|fail split.** The decision is one outer `tcolorbox`;
  `\vsplit` breaks only between top-level condition/pass/fail boxes, never
  inside a pass box, so a literal rule (d) spanning a page boundary is not
  observable. Do not design a test that expects a rule to split across pages;
  assert the whole decision on whichever page(s) it lands on.

## Compilation / page-limit fixtures

Fixtures that exceed a page's capacity use `\vbox to \pnpcards@frontbodyheight`
(or back) plus `\newpage` and are expected to produce a two-page-limit error.
Assert via `expect_compilation_failure` and `requires_log` with the error text
(e.g. a `pnpcards` "two-page limit" package error), not a PDF assertion.

## Umlaut rule (mandatory)

Do **not** use `ä`, `ö`, or `ü` in fixture text. PDF text extraction emits the
diaeresis as a **separate glyph** (`¨`), so the text does not match the source:

- `Fahrgäste` → extracted as `Fahrg¨aste`
- `Pünktlich` → extracted as `P¨unktlich`

Assertions on the original spelling therefore fail even though the PDF is
correct. Use ASCII equivalents instead (`ae`, `oe`, `ss` for ß) or plain words.
This keeps assertions stable across extractors. (This is a fixture/assertion
convention, not a statement about the PDF rendering.)

## Typesetting terminology

When writing or reviewing tests that assert on vertical text placement within a
title area or content area, use the terms defined in
`doc/glossary/ (latex.md for LaTeX terms, typography/<term>.md for individual terms)`: baseline, x-height, cap height, ascender,
descender, overshoot, bounding box, title area, title box, ascender overhead,
descender overhead. Prefer these over informal descriptions (e.g. say "baseline"
rather than "bottom line of text").

**Glossary maintenance:** when you introduce or use a new typesetting-related
term in a test description or fixture, add it to `doc/glossary/ (latex.md for LaTeX terms, typography/<term>.md for individual terms)`
in the appropriate section.

## Extraction caveats

- The raw hexaPDF `SmartTextExtractor` (e.g. `page.text_runs`) can show phantom
  or duplicated text (e.g. a back-page artifact on the front). Use the suite
  helpers (`PDF_TEXT_IN_DRAW_ORDER`, `text_lines`) and assert on the intended
  page; do not treat extractor duplication as a real defect.
- `PDF_TEXT_IN_DRAW_ORDER` removes spaces, so compare space-free fragments.
- `text_lines` preserves spaces but inserts hyphenation hyphens; prefer it when
  spacing/hyphenation behavior is what you are asserting.

## Running and housekeeping

- `rake test` runs the suite; `rake test:<name>` runs one fixture.
- The suite uses `latexmk -pdf -interaction=nonstopmode ...` with
  `TEXINPUTS` pointing at `tex/latex//`, `tex/latex/pnpcards//`, and
  `tex/latex/pnpprep//:`.
- `rake test` may modify `Gemfile.lock` (the LatexTesting gem pulls in e.g.
  `chunky_png`). If you bisect or check out revisions, restore `Gemfile.lock`
  afterward; a dirty `Gemfile.lock` blocks clean checkouts.
- Do not commit unless explicitly asked; leave new fixtures and KB updates
  uncommitted for review.
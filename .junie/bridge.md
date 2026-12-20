# PnP-Prep project bridge

Start project work with [`kb/index.md`](../kb/index.md), then read the relevant
linked pages. For `pnpcards`, the class dispatcher is
`tex/latex/pnpcards/pnpcards.cls`; the shared engine and per-layout modules are
in the same directory. It supports A6 landscape by default, A5 portrait with
`\documentclass[a5cards]{pnpcards}`, and A5 imposed two-up output with
`\documentclass[a5imposed]{pnpcards}`; A4 landscape imposed output is available
with `\documentclass[a4imposed]{pnpcards}`. Use `a6card`/`\SmallCard` for A6 and
`a5card`/`\BigCard` for A5; `card` aliases the single-size layout and
auto-selects A6 then A5 in imposed mode. Imposed A6 cards are paired and
deferred, while full-page A5 cards print immediately in `a5imposed`. In
`a4imposed`, complete A5 front/back pairs from either source are also deferred
and imposed two-up; back-page order is reversed for short-edge duplex. Both
cutting guides are gray dashed lines on fronts only. An odd final A6 card leaves
its lower A5 slot blank; an unmatched final A5 pair prints on the left half of
A4 with the right half blank.
Set the global card-body font size in the preamble with
`\SetCardContentFontSize{12pt}`; it defaults to 10 pt. Automatic scaling stops
at 7 pt by default, configurable with `\SetCardMinimumContentFontSize{8pt}`.
Explicit front/back sections scale independently; natural overflow shares a
scale. Imposed adaptive cards retry A5 with scaling reset if A6 cannot fit.
Scaled body text remains within its front/back content area. A4-imposed
titles use the individual A5 card width. Titles and references are otherwise
unchanged. Scaling re-typesets bodies, so inline
`\verb` is unsupported and global side effects may repeat; the saved
`fancyvrb` workaround remains available.

Picture cards (`a6picturecard`, `a5picturecard`, `picturecard` and the
shortcuts `\SmallPictureCard`, `\BigPictureCard`, `\PictureCard`) take
`[ref]{title}{image-file}` plus an optional front-text body (shortcuts: the
front-text argument is optional). The body is rendered on the front only and
the image is placed on the back, scaled with `keepaspectratio` to the largest
size fitting the full back content area and centered in both dimensions.
Explicit `\newpage` is rejected; front overflow uses the existing minimum-size
error. In adaptive imposed layouts `picturecard` selects A5 directly; in fixed
layouts it follows the `card` alias size.

LatexTesting includes a `latexmk` build callback and accepts custom callbacks.
Pass `project_root:` and `output_dir:` to `LatexTesting.scan` to run outside
the framework's load-time working directory; the callback receives the
original source and a temporary output directory and returns success plus PDF
and log filenames. PDF page proxies expose `to_image(dpi: 300)`, which uses
Ghostscript and returns a `ChunkyPNG::Image` for format-independent pixel
inspection. See
[`doc/latextesting-integration.md`](../doc/latextesting-integration.md) for
the TeX Live Docker/devcontainer prerequisites.

The LatexTesting Test Explorer is maintained in
`gems/latextesting/vscode/` and installed from a local VSIX. It discovers
fixture definitions and runs the Ruby framework directly without Rake; manual
tests display as skipped. Node.js 22 is included in the PnP-Prep devcontainer
for extension development and packaging. Setup and prerequisites are documented
in [`doc/latextesting-integration.md`](../doc/latextesting-integration.md) and
the LatexTesting user/developer guides. LatexTesting also has a standalone
devcontainer so its framework and adapter can be developed without PnP-Prep.

LatexTesting's `run` defaults to short `.`/`F`/`S` output, enabled failure
details and summary, and a `testresults.xml` JUnit report in the current
working directory (`junit_report` overrides the path). Its other output modes
are `:verbose`, `:test`, `:fixture`, and `:quiet`; quiet suppresses progress
but leaves enabled final reporting visible. Root Rake tasks use short output
and write `out/testresults.xml`. Success, failure, and skip statuses are green,
red, and yellow, respectively. Skipped manual tests are emitted as skipped
JUnit cases.

Development and test changes follow the TDD and Red-Green-Refactor guidance in
[`kb/semantic-anchors.md`](../kb/semantic-anchors.md). Run focused fixtures
through Rake (`rake test:<fixture>`); the full suite is `rake test`. Keep the
relevant pnpcards KB pages synchronized with lasting behavior changes.

Copilot also loads the shared repository guidance from [`AGENTS.md`](../AGENTS.md)
and this bridge via [`.github/copilot-instructions.md`](../.github/copilot-instructions.md).
The workspace MCP source of truth is [`.mcp.json`](../.mcp.json); Copilot CLI
loads it automatically. JetBrains MCP settings can use the same `mcpServers`
JSON, but must be configured for the project in the IDE. Copilot's project LSP
configuration is [`.github/lsp.json`](../.github/lsp.json); reuse its
`ruby-lsp` command in JetBrains if configuring an LSP there. These tool
configurations are not automatically synchronized by Junie.

`pnpprep` GM notes use a standalone black vertical rule beside `gm` paragraphs;
`\gmnote` is the inline shortcut. `\gmitem` extends standard `itemize` items
with a rule beside the bullet, and consecutive GM items render as one
uninterrupted rule. Bullet spacing remains equal between regular and GM items;
the rule extends across list spacing only when the previous item is also a GM
item. The regression and continuity assertions in `01-gm-rules-tests.rb` check
these behaviors, with continuity measured using `page.to_image`. Keep test
definitions beside their `.tex` sources, one fixture per
`<tex-basename>-tests.rb` file.

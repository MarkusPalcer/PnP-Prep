# PnP-Prep project bridge

Start project work with [`kb/index.md`](../kb/index.md), then read the relevant
linked pages. For `pnpcards`, the class dispatcher is
`tex/latex/pnpcards/pnpcards.cls`; the shared engine and per-layout modules are
in the same directory. It supports A6 landscape by default, A5 portrait with
`\documentclass[a5cards]{pnpcards}`, and A5 imposed two-up output with
`\documentclass[a5imposed]{pnpcards}`. Use `a6card`/`\SmallCard` for A6 and
`a5card`/`\BigCard` for A5; `card` aliases the single-size layout and
auto-selects A6 then A5 in imposed mode. Imposed A6 cards are paired and
deferred, while full-page A5 cards print immediately. The imposed mode keeps
A6 card areas, prints both fronts followed by both backs, adds a gray 1px
center cutline, and leaves the lower slot blank for an odd final card.
Body-font resizing is not implemented.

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

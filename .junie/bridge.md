# PnP-Prep project bridge

Start project work with [`kb/index.md`](../kb/index.md), then read the relevant
linked pages. For `pnpcards`, the implementation is
`tex/latex/pnpcards/pnpcards.cls`; the class uses A6 landscape by default and
supports A5 portrait with `\documentclass[a5cards]{pnpcards}`.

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

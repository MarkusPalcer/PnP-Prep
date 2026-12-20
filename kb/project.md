# Projekt-Überblick

← [Index](index.md)

## Ziel

PnP-Prep ist eine LaTeX-Toolbox für Pen-&-Paper-Spielleiter.
Aktuell in Entwicklung: `pnpcards.cls` – eine Klasse für Karteikarten im A6-Querformat (Standard) oder A5-Hochformat.

## Repo-Struktur

```plaintext
PnP-Prep/
├── tex/latex/
│   ├── pnpprep/          # bestehende Klasse + Pakete (fertig)
│   └── pnpcards/         # Karteikarten-Klasse (in Entwicklung)
│       ├── pnpcards.cls
│       ├── Planung.md
│       └── Tickets/      # Tickets 05–11
├── gems/latextesting/    # Git-Submodul mit Ruby-Testframework
├── test/
│   ├── unit/pnpprep/pnpcards/   # Unit-Tests für pnpcards
│   └── integration/pnpprep/     # Integrationstests für pnpprep
├── doc/                  # LaTeX-Dokumentation
├── out/                  # Build-Ausgaben (ignorieren)
├── rakelib/              # Rake-Tasks
└── Rakefile
```

## Build-System

- **Rake**: `rake test` führt alle Tests aus; `rake test:<fixture>` und
  `rake test:<fixture>:<test>` führen einzelne Fixture- bzw. Faktentests aus;
  `rake doc` baut die Doku; `rake clean` entfernt Build-Artefakte und
  `rake clobber` entfernt zusätzlich das `out/`-Verzeichnis.
- `gems/latextesting`: Framework für Fixture- und Testdefinitionen sowie
  LaTeX-Fixtures.
- Definition-Dateien sind Loader; Fixtures benennen je eine `.tex`-Datei und
  werden einmal kompiliert. Benannte Tests prüfen einzelne Fakten unabhängig.
- `Rakefile`: lädt LatexTesting und erzeugt Tasks für Fixtures und einzelne
  Tests.
- Testausgaben landen in `out/test/`
- Test compiler: `latexmk -pdf -interaction=nonstopmode -shell-escape -synctex=0`

## Devcontainer

- `.devcontainer/Dockerfile` builds on TeX Live and installs Ruby, Bundler,
  GitHub CLI (`gh`), and native build tools.
- LatexTesting uses its built-in `latexmk` callback; the container must have
  Ruby >=3.2, the project bundle (including RSpec and HexaPDF), `latexmk`, and
  the TeX packages used by fixtures. See
  [LatexTesting integration](../doc/latextesting-integration.md) for verified
  setup steps.
- Initialize the LatexTesting submodule before starting the container with
  `git submodule update --init --recursive`; the root `Gemfile` discovers
  Gemfiles in `gems/*/`.
- In VS Code, use **Dev Containers: Reopen in Container**. The configured
  `postCreateCommand` runs `sudo bundle install` from the root Gemfile.
- The `Gemfile` includes `ruby-lsp` as a development dependency so the VS Code
  Ruby LSP extension can start its server from the project bundle.
- GitHub Copilot CLI loads the project Ruby LSP configuration from
  `.github/lsp.json`, using `ruby-lsp` for `.rb` files.
- Copilot repository instructions include the shared `AGENTS.md` guidance and
  `.junie/bridge.md`; both assistants use `kb/index.md` as the knowledge-base
  entry point.
- Workspace MCP servers belong in the root `.mcp.json` using the `mcpServers`
  format. Copilot CLI loads this file; JetBrains MCP settings can use the same
  JSON, but must be configured separately in the IDE. No Junie-specific
  project LSP configuration is checked in; `.github/lsp.json` is Copilot's
  project configuration.
- The Dockerfile gives the `texlive` user write access to RubyGems' global
  home, allowing it to install gems and write to the global gem cache.
- Node.js 22 is installed as a devcontainer feature for developing, testing,
  and packaging the LatexTesting VS Code Test Explorer. Runtime test discovery
  and execution use the Ruby bundle directly; the adapter does not invoke Rake.
- The adapter source and local VSIX build are under
  `gems/latextesting/vscode/`. PnP-Prep has workspace settings, tasks, and an
  extension-development launch entry under `.vscode/`; setup details are in
  `doc/latextesting-integration.md`.
- The LatexTesting submodule has its own `.devcontainer/` definition for
  standalone gem and adapter development outside PnP-Prep.
- Konfiguration in `.devcontainer/`
- KiroCrew wird beim Start automatisch via `start-kirocrew` gestartet
- Die Host-Konfiguration von GitHub Copilot CLI (`~/.copilot`) wird nach `/home/texlive/.copilot` eingebunden, damit Copilot im Devcontainer die Host-Einstellungen laden und Änderungen persistent speichern kann.

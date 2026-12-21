# PnP-Prep

LaTeX classes and packages for Pen-and-Paper preparation.

## Getting Ready to Code

The recommended development environment is the included VS Code Dev Container.
Clone this repository with its LatexTesting submodule:

```sh
git clone --recurse-submodules https://github.com/MarkusPalcer/PnP-Prep.git
```

For an existing checkout, initialize the submodule before opening the container:

```sh
git submodule update --init --recursive
```

The root `Gemfile` discovers and evaluates Gemfiles under `gems/*/`.

You need Git, Docker (or a compatible container runtime), Visual Studio Code,
and the **Dev Containers** extension. Open this repository in VS Code and run
**Dev Containers: Reopen in Container**. The container installs the LaTeX and
Ruby toolchains and GitHub CLI (`gh`), configures the workspace extensions, and runs
`sudo bundle install` after creation to install the root bundle and local gem
dependencies. Authenticate separately with `gh auth login` if needed.

### Persisting Kilo account data

The Dev Container bind-mounts the host's Kilo data directories at the same
paths inside the container: `~/.local/share/kilo-uts` (the account vault),
`~/.local/share/kilo`, and `~/.config/kilo`. This keeps Kilo account logins,
settings, and session data across container rebuilds and volume deletions.

If the host directories do not exist, create them before rebuilding so the
mount is owned by the container user (`texlive`, UID/GID 1000). If you need to
move an existing Kilo installation into the container, stop Kilo but keep the
container running, then copy its data to the host so the mount does not hide
it. From a host shell, identify the running container with `docker ps`,
replace `CONTAINER_ID` below with its ID, and run:

```sh
mkdir -m 700 ~/.local/share/kilo-uts && \
  docker cp CONTAINER_ID:/home/texlive/.local/share/kilo-uts/. ~/.local/share/kilo-uts/
```

The `mkdir` command assumes the host directory does not already exist. If it
does, back up and reconcile its contents rather than overwriting them. The
directory may contain account credentials, tokens, and session data; keep it
private and never commit it. The Kilo installation under `~/.local` is separate
and may need to be reinstalled after rebuilding the container.

## Common Tasks

Run the repository's LaTeX fixture tests:

```sh
bundle exec rake test
```

Build the LaTeX documentation:

```sh
bundle exec rake doc
```

For framework DSL details and its RSpec suite, see the
[LatexTesting documentation](gems/latextesting/doc/README.md).
For the main repository's framework integration, see
[LatexTesting in PnP-Prep](doc/latextesting-integration.md).

## pnpcards

The `pnpcards` class creates cards in A6, A5, and imposed layouts. Its card
content defaults to 10 pt and automatically scales down as needed, with a
default minimum of 7 pt. Set either size globally in the document preamble:

```latex
\documentclass{pnpcards}
\SetCardContentFontSize{12pt}
\SetCardMinimumContentFontSize{8pt}
```

Both commands accept TeX point sizes and must be used before
`\begin{document}`; the minimum may not exceed the regular size. Explicit
`\newpage` cards scale front and back independently, while naturally flowing
content uses one scale across both pages. Imposed adaptive cards retry at A5
with a fresh scale if the A6 version cannot fit. Local font sizes scale by the
same ratio as regular text. Titles and references are unchanged. Since
automatic scaling re-typesets body content, inline `\verb` is not supported;
use the tested `fancyvrb` `\SaveVerbatim`/`\UseVerbatim` workaround.

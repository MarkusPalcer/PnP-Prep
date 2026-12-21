# Testing

This page is a short project overview. Detailed instructions are maintained
alongside the code they describe:

- [LatexTesting documentation](../gems/latextesting/doc/README.md) separates
  black-box user guides from implementation-focused developer guides.
- [LatexTesting integration](../doc/latextesting-integration.md) describes how
  the main repository loads and runs the local gem.
- [Repository Testing Practices](../doc/Testing.md) covers fixture design,
  expected output, negative tests, and visual review.
- [TDD](semantic-anchors.md#tdd) explains the test-driven development approach.
- [Red-Green-Refactor](semantic-anchors.md#red-green-refactor) defines the
  iterative cycle and how to distinguish behavioral failures from test or
  infrastructure problems.

The LatexTesting repository must be checked out at `gems/latextesting/`.
The root `Gemfile` evaluates nested `gems/*/Gemfile` files.
LatexTesting declares HexaPDF and ChunkyPNG as runtime dependencies for PDF
inspection and raster-image tests.
The framework's built-in `latexmk` callback lets it run without a Rake host.
Use explicit `project_root:` and `output_dir:` parameters when running outside
the process's load-time working directory. The intended environment is a TeX
Live Docker/devcontainer with Ruby >=3.2, Bundler matching the lockfile,
`latexmk`, project TeX packages, and the bundle-installed RSpec/HexaPDF
dependencies. Raster-based PDF assertions also require Ghostscript (`gs`);
setup details are in the integration guide. PDF page proxies expose
`to_image(dpi: 300)`, which returns a `ChunkyPNG::Image` for
format-independent pixel inspection.

Definition files declare fixtures; they are loader inputs, not test grouping
units. LatexTesting permits multiple fixtures per definition file, but this
repository keeps one fixture per file and names the file after its `.tex`
source (for example, `01-basic-tests.rb` for `01-basic.tex`). Fixture names
are unique across all definition files, and each fixture selects one `.tex`
file to compile once. Each fixture contains uniquely named tests that check
individual facts. `test` defines an automated test,
`manual_test` defines a manual visual test, and `requires_log` adds a named
log-check test.

Negative fixture tests declare their expected outcome with
`expect_compilation_failure`. A fixture-level build failure or unexpected
build result fails its selected tests; one failed test does not prevent later
tests from running.

Run registered tests from the repository root with:

```sh
rake test
```

Rake also defines `rake test:<fixture>` and
`rake test:<fixture>:<test>` tasks. Names are normalized for Rake and
disambiguated when normalization produces collisions.

The VS Code **Debug Tests** configuration runs the same task through Bundler
with `bundle exec rake test`.

The LatexTesting Test Explorer is maintained in the LatexTesting repository at
`gems/latextesting/vscode/` and can be installed from a locally built VSIX.
It discovers files/fixtures/tests in the VS Code Testing view and runs the
Ruby framework directly without Rake. Manual tests are non-interactive and
shown as skipped. Build and install instructions and the complete dependency
list are in
[LatexTesting's VS Code guide](../gems/latextesting/doc/user/vscode-test-explorer.md);
the bridge and developer workflow are documented in
[the adapter guide](../gems/latextesting/doc/developer/vscode-adapter.md).
The devcontainer includes Node.js 22 for building and packaging the extension.

Test definitions and LaTeX fixtures are kept together under `test/`,
separated into unit and integration test directories.

Visual expectations that require human inspection belong in the matching Ruby
fixture definition as `manual_test` calls, one fact per call, rather than as
`% Expected Output` comments in `.tex` fixtures. Prefer automated tests for
objective PDF facts that the available PDF, vector-content, or raster checks
can verify. The `pnp-gm` fixture uses `page.to_image` to assert that
consecutive `\gmitem` rules have no gaps. Manual tests are skipped by
default; use `LatexTesting.run(user_interaction: true)` or
`MANUAL_TESTS=1 rake test` for a prompt with the persistent output PDF path.
Accept `yes`/`y` or `no`/`n`, case-insensitively. A yes response prints
`PASSED`; a no response fails. Even when skipped, a manual test fails if the
generated PDF is missing.

PDF test helpers read the persistent copied PDF, while log tests continue to
read the temporary build log. Each root test task overwrites
`out/testresults.xml` with JUnit XML; fixture and individual-test tasks include
only selected tests. Skipped manual tests are recorded as skipped in JUnit.
Root test tasks exit with status 1 if any selected test fails.

`LatexTesting.run` accepts output options: `:verbose` retains the detailed
output, `:test` prints a status per test, `:fixture` prints one outcome-count
line per fixture, `:short` prints `.`/`F`/`S` per test and is the default, and
`:quiet` suppresses progress while enabled final failures and summary remain.
`summary` and `failures` both default to `true`. The success rate excludes
skipped tests. Runs always write JUnit XML to `junit_report`, defaulting to
`testresults.xml` in the current working directory. Root Rake tasks set
`junit_report` to `out/testresults.xml`. Success, failure, and skip statuses
are colored green, red, and yellow, respectively, in all output modes.

Successful PDFs are stored beside the fixture-specific output directory and
named after the fixture, for example
`out/test/unit/pnpprep/pnpcards/tests/A6 Geometry.pdf`. Failure logs are stored
beside the PDF with the same fixture name and a `.log` extension.

For temporary Ruby test experiments, add a `playground` task in
`rakelib/playground.rake`, run it through Rake, and delete the task when the
experiment is complete.

## Continuous Integration

Pull requests run `.github/workflows/mr.yml` (`mr-checks` job). The job runs in
a `texlive/texlive:latest` container on `ubuntu-latest`, checks out the
LatexTesting submodule recursively, and installs Ruby 3.3.8 with
`ruby/setup-ruby` (Bundler from `Gemfile.lock`, i.e. 4.0.22, with dependency
caching). It then runs:

```sh
bundle exec rake test
bundle exec rubocop Rakefile rakelib
bundle exec rake doc
```

RuboCop uses the root `.rubocop.yml` and is scoped to the Rake build code
(`Rakefile rakelib`); the LatexTesting submodule is excluded because it has its
own CI, and the pre-existing style offenses in the LaTeX test fixtures are
outside this lint scope. The job uploads
everything in `out/` (test PDFs, logs, JUnit XML, and documentation PDFs) as a
workflow artifact even when a step fails. Superseded runs for the same pull
request are cancelled via `concurrency`.

`MANUAL_TESTS` is not set in CI, so interactive manual tests are skipped. The
LatexTesting submodule keeps its own MR workflow at
`gems/latextesting/.github/workflows/mr.yml` for its specs, RuboCop, and VSIX
build; the main workflow does not run those.

## Submodule pin and local dependencies

The LatexTesting submodule is pinned to the submodule's current main
(`22aafc6`), which provides the `build_timeout` DSL used by the fixtures. The
previous pin predated `build_timeout` and was not on the submodule remote, so
CI could not check it out. The new pin adds the `chunky_png` runtime
dependency; it is recorded in `Gemfile.lock`, but installing it locally
requires `bundle install` (run by the devcontainer's `postCreateCommand` and
by CI's bundler cache).

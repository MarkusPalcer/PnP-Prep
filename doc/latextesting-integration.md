# LatexTesting in PnP-Prep

This page describes how the main PnP-Prep repository integrates the
[`latextesting` gem](../gems/latextesting). For its fixture/test DSL, see the
[LatexTesting documentation](../gems/latextesting/doc/README.md). For fixture
design and visual review, see [Testing](Testing.md).

## Local Gem Prerequisite

LatexTesting is a Git submodule at `gems/latextesting/`. Clone PnP-Prep with
`--recurse-submodules`, or run `git submodule update --init --recursive` in an
existing checkout before installing dependencies. The root `Gemfile` evaluates
every `gems/*/Gemfile`, which includes the gem and its development dependencies.
Run `bundle install` from the PnP-Prep root.

The root `Rakefile` requires the gem directly. It uses `LatexTesting.scan` to
create `rake test:<fixture>` and `rake test:<fixture>:<test>` tasks, while
`rake test` runs all registered tests. Task-name characters are normalized,
and colliding normalized names receive numeric suffixes.

## Running Repository Tests

Run the test task from the PnP-Prep root:

```sh
rake test
```

The runner scans `test/` for Ruby files named `*tests.rb`, `*test.rb`,
`test.rb`, or `tests.rb`, then evaluates them as fixture definitions. The
Rakefile passes the project and output roots explicitly and uses
LatexTesting's built-in `LatexTesting::BuildCallbacks.latexmk` callback to
compile each fixture's selected LaTeX source once.

Set `RAKE_VERBOSE=1` to show compiler output:

```sh
RAKE_VERBOSE=1 rake test
```

Set `MANUAL_TESTS` to enable interactive `manual_test` prompts for `rake test`
and its fixture/test tasks:

```sh
MANUAL_TESTS=1 rake test
```

All root test tasks use short progress output, print failure details and a
summary, and write JUnit XML results to `out/testresults.xml`, replacing the
file on each invocation. A full run includes the full test set, while fixture
and individual-test tasks report only tests selected by that task. Direct
`LatexTesting.run` calls default to `:short` output and write
`testresults.xml` in the current working directory unless `junit_report` is
provided. Skipped manual tests are marked skipped in the JUnit report; console
summaries count them separately and exclude them from the success-rate
denominator. Test statuses are green for success, red for failure, and yellow
for skips.

Each fixture is compiled in a temporary directory. Its successful PDF and
failed build log are copied under `out/test/`, named after the fixture with
`.pdf` and `.log` extensions and preserving the definition-file structure.
Temporary build files are removed afterward. A fixture-level build failure or
unexpected result fails its selected tests; an individual test failure does
not stop later tests in that fixture.

The runner prints `PASS`, `PASSED`, `FAIL`, or `MANUAL TEST SKIPPED` per test.
All root `rake test` tasks exit with status 1 if any selected test fails.

## VS Code Test Explorer

The LatexTesting Test Explorer is maintained in the LatexTesting repository at
`gems/latextesting/vscode/` and is packaged as a local VSIX. It discovers
definition files and presents files, fixtures, and tests in VS Code's Testing
view. Test execution uses a JSON bridge and `bundle exec ruby` directly; it
does not require Rake. Manual tests stay non-interactive and appear as skipped.

The devcontainer installs Node.js 22 for local extension development and VSIX
packaging. From `gems/latextesting/vscode/`, run `npm ci`, `npm test`, and
`npm run package`, then install `latextesting.vsix` into the active VS Code
environment. See the [LatexTesting Test Explorer guide](../gems/latextesting/doc/user/vscode-test-explorer.md)
for exact prerequisites, installation steps, settings, and run workflows.
The [adapter developer guide](../gems/latextesting/doc/developer/vscode-adapter.md)
covers the JSON bridge and unit tests.

## TeX Live Docker and Devcontainer

LatexTesting is designed to run in a TeX Live Docker container, including the
repository's VS Code devcontainer. The built-in compiler callback requires
`latexmk` and a working TeX Live installation containing the packages used by
the project's `.tex` fixtures. The existing `.devcontainer/Dockerfile` uses
the `texlive/texlive` image; a smaller/custom image must install `latexmk` and
the required TeX packages as well.

The Ruby-based framework and project tests require Ruby 3.2 or newer and the
locked Bundler version (4.0.22 in `Gemfile.lock`). The devcontainer Dockerfile
installs `ruby-dev`, `rake`, `bundler`, `build-essential`, and `libssl-dev` for
Ruby and native gem dependencies. The root bundle includes LatexTesting's
RSpec and HexaPDF dependencies; HexaPDF is needed by tests that inspect
generated PDFs. Git is also needed to initialize the LatexTesting submodule.
Node.js 22 and npm are included for building/testing the VS Code adapter; they
are not required at runtime by the installed extension. GitHub CLI and Ruby LSP
are useful devcontainer/editor tools but are not required to execute the tests.

For a Debian/Ubuntu-based custom image, install the Ruby headers, Bundler,
Rake, build tools, OpenSSL development headers, `latexmk`, and the TeX Live
packages used by the fixtures (for example, `ruby-dev`, `rake`, `bundler`,
`build-essential`, `libssl-dev`, and `latexmk`). Ensure Bundler 4.0.22 is
available to match the lockfile. If the OS package differs, install the exact
version with `gem install bundler -v 4.0.22`.

Initialize the submodule and install the project bundle from the repository
root:

```sh
git submodule update --init --recursive
bundle install
```

In the configured VS Code devcontainer, `postCreateCommand` runs
`sudo bundle install`. Then run the repository fixtures with
`bundle exec rake test`, or run the framework's Ruby specs from the submodule with
`cd gems/latextesting && bundle exec rspec`. Check that `latexmk` is on `PATH`
when using the built-in callback.

LatexTesting can also be used without Rake or the project repository as the
current working directory. Call `LatexTesting.scan` with explicit
`project_root:` and `output_dir:` paths; omit `build_callback:` to use the
built-in latexmk implementation, or provide a custom compiler callback. See
the [runner API guide](../gems/latextesting/doc/user/running-tests.md) and
[build lifecycle guide](../gems/latextesting/doc/developer/build-lifecycle.md)
for the callback contract.

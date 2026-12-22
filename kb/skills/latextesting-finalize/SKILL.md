# Skill: latextesting-finalize

## When to use

Use this skill when finalizing changes to the `latextesting` gem under
`gems/latextesting/`, especially after adding or modifying production code and
before considering the change complete. It anchors the [TDD](
semantic-anchors.md#tdd) and [Red-Green-Refactor](
semantic-anchors.md#red-green-refactor) practices and closes the loop between
the RSpec suite and mutation testing.

## Skill steps

1. **Red.** Add a focused RSpec test for the missing or incorrect behavior.
   Run it against the unchanged implementation and confirm it fails for the
   intended behavioral reason (not a fixture/infrastructure problem).

2. **Green.** Make the smallest correct change to `lib/` that satisfies the
   test. Rerun the new test and the relevant existing tests.

3. **Refactor.** Improve the implementation without changing behavior, then
   rerun the tests to confirm they stay green.

4. **Mutation loop.** Run the full RSpec suite, then run mutation testing with
   `bundle exec mutant run --usage opensource`. For each surviving mutation,
   decide whether to add a missing test (the original code is correct but
   unverified) or accept the mutation (the original is redundant). Repeat until
   coverage stops meaningfully improving or remaining alive mutations are
   equivalent/subtle value mutations.

## Build-timeout diagnostic workflow

When build timeouts are suspected, use the per-fixture `build_timeout` DSL to
identify slow builds:

1. **Set a short timeout (1 minute) on all fixtures.** Add `build_timeout "1m"`
   inside each `fixture 'Name' do ... end` block in `test/**/*.tests.rb`. This
   makes any fixture that takes longer than 1 minute to compile fail fast.

2. **Run fixtures to find culprits.** Execute fixtures individually with
   `bundle exec rake test:<fixture_task_name>` or run all of them and watch for
   `Build timed out after 1 second` failures.

3. **Escalate culprits to 5 minutes.** For fixtures that time out at 1 minute,
   change `build_timeout "1m"` to `build_timeout "5m"` and run them one by one.

4. **Adjust based on measurement.** If a fixture passes within 5 minutes, note
   its actual build time and set `build_timeout` to a value with headroom (e.g.
   1.5x the measured time). If it still times out at 5 minutes, investigate:
   check whether the test itself reveals a real issue in the `pnpcards` class or
   whether the test is simply too slow and needs optimization.

## Commands

- `bundle exec rspec` — run the full RSpec suite (must be green).
- `bundle exec mutant run --usage opensource` — run mutation testing against
  `lib/` subjects matching `LatexTesting*` (see `.mutant.yml`).
- `bundle exec rake test:<fixture_name>` — run a single fixture (task names from
  `bundle exec rake --tasks`).
- `bundle exec rake test` — run all fixtures (uses the `build_timeout` set on
  each fixture).

## Headless / no-X11 requirement

Ghostscript is invoked to rasterize PDF pages (`Page#to_image`). Run it with
`DISPLAY` unset for the `gs` process so no X11 server or GUI window is ever
opened, while still producing valid PNG output:

```ruby
Open3.capture3({"DISPLAY" => nil}, "gs", ...)
```

Never add `-dNODISPLAY` to the `gs` command — in this Ghostscript build it
suppresses output (0-byte PNG) instead of just the display.

## Anchors

- TDD: `kb/semantic-anchors.md#tdd`
- Red-Green-Refactor: `kb/semantic-anchors.md#red-green-refactor`
- Testing practices: `kb/testing.md`
- Mutant config: `gems/latextesting/.mutant.yml`
- Rake task: `gems/latextesting/Rakefile` (`rake mutant`)


See `implementation` skill for overlapping workflow details.

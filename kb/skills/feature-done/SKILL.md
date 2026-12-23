---
name: feature-done
description: How to determine whether a feature is complete in the pnpprep/pnpcards LaTeX project, and what to do when a final check fails. Covers the `feature-done` checklist (clean build via `rake clean`/`rake clobber`, `bundle exec rubocop`, `rake test`, `rake doc`, clean `git status`, commit/push on the feature branch), a bounded fixing cycle (up to 5 iterations per check), and when to stop and ask for guidance.
---

# Feature-done checklist

Use this when you believe a feature is finished and need to decide whether it
really is, or to drive the last fixes to green. It defines the completion
checklist and the bounded fixing cycle. It is inspired by the build-error-resolver
loop (fix, re-run, categorize, stop after a limit) but adapted to this Ruby/LaTeX
project's tooling: Rake, RuboCop, and `latexmk`; no C#/dotnet commands.

## Completion checklist

Run these in order. A feature is done only when all checks pass and the results
are recorded in the report.

1. **Clean build state** — `rake clean` (or `rake clobber` if generated
   artifacts or `out/` must be removed). Then rebuild from clean so no stale
   artifacts mask failures.
2. **Lint** — `rubocop Rakefile rakelib` using the root
   `.rubocop.yml`; the Rake build code must pass. The LaTeX test fixtures and
   helpers carry pre-existing style offenses and are outside this scoped lint
   (the plan's sanctioned scope); the LatexTesting submodule is excluded in
   `.rubocop.yml` and has its own CI. If this fails, use the fixing cycle.
3. **Tests** — `rake test`; all fixtures and integration checks must be green.
   If this fails, stop and use the fixing cycle.
4. **Documentation** — `rake doc`; the LaTeX documentation in `doc/` must
   compile into `out/doc/` without errors. If this fails, use the fixing cycle.
5. **Working tree** — `git status --short` must show only intentional changes
   (or be clean). Untracked build output or dirty `Gemfile.lock` indicates a
   problem; clean or document it before claiming done.
6. **Committed and pushed** — the change is committed and pushed on the feature
   branch. Never commit or push on `main`; all commits/pushes go through the
   worktree on the feature branch (see the `worktrees` skill). Open a pull
   request if none exists for the branch, then monitor the CI pipeline and fix
   any failures.

## Fixing cycle

When a check fails, fix the issue and re-run **that check** (not the whole
suite). Each fix attempt counts as one iteration.

1. **Reproduce** the failing check and read the actual error (compiler log,
   failing test, lint offense, or diff).
2. **Categorize** the failure: test/expectation, LaTeX/class/build, lint/style,
   tooling/environment, or unrelated pre-existing issue.
3. **Fix** the smallest correct change. For test failures, make sure the fix
   addresses the intended behavior, not just the assertion. For LaTeX failures,
   check the log rather than guessing. For lint failures, fix the offense;
   change a rule only if it is clearly wrong for this project.
4. **Re-run** the same check. If green, continue with the next checklist item.
5. **Repeat** up to **5 iterations** per failing check.

If a check is still failing after 5 iterations:

- Stop. Do not continue indefinitely or force-workarounds.
- Report the remaining failing check, the error output, the categories tried,
  and any changes made.
- Ask for guidance before proceeding (e.g. whether a known environment issue
  is acceptable or whether the scope should be reduced).

## Notes

- `rake test` may require `bundle install` (the LatexTesting gem). Per project
  guidelines, ask the user to run `bundle install`; do not run it yourself.
- `rake test` may modify `Gemfile.lock`; restore it afterward if it becomes an
  unintended dirty file, since a dirty `Gemfile.lock` blocks clean checkouts.
- Lint runs via `rubocop Rakefile rakelib` with the root
  `.rubocop.yml` (scoped to the Rake build code; see the checklist note);
  `rake test` and `rake doc` are the build checks.
- Long-running Rake tasks (`rake test`, `rake doc`) should be run in the background and monitored via logs/status.

## Anchors

- Worktree/feature-branch rules: [worktrees](worktrees/SKILL.md)
- Project guidelines: `AGENTS.md`
- Skill registry: [skills/index.md](index.md)
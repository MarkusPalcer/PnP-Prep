# Project Guidelines

## Knowledge Base

- Keep a hemmingway-bridge at `.junie/bridge.md` and keep it up to date. 
- At the start of every task, read `kb/index.md` and use it as the project's
  knowledge-base entry point.
- Before changing project files or answering project-specific questions, read
  the relevant linked knowledge-base pages.
- Keep the knowledge base in sync with lasting changes to code, tests,
  documentation, build configuration, architecture, or behavior. Record lasting
  product requirements even when implementation is deferred, and put unresolved
  details in `kb/open-questions.md` rather than guessing.
- Update `kb/index.md` when knowledge-base pages are added, removed, renamed,
  or their scope changes. Keep entries focused on durable project knowledge,
  not one-off instructions or routine task details.
- The knowledge-base may contain skills in its `skills` folder. If so, the file `kb/skills/index.md` contains a table of skills and when to use them
- Use the `worktrees` skill when developing a feature: branch from `main`, create a worktree under `.kilo/worktrees/`, commit and push inside the worktree, never commit on `main`.
- Use the `feature-done` skill when you are done with a feature: run the completion checklist (`rake clean`/`rake clobber`, `rake test`, `rake doc`, clean `git status`, commit/push on the feature branch) and follow its bounded fixing cycle when a check fails.

## Development and Testing

- For development or test tasks, read and apply [TDD](kb/semantic-anchors.md#tdd)
  and [Red-Green-Refactor](kb/semantic-anchors.md#red-green-refactor).
- Each feature that needs its own LaTeX document requires its own `.tex`
  fixture file under `test/`. Do not combine multiple unrelated features into a
  single `.tex` fixture; create one `.tex` (and one matching `.tests.rb`) per
  feature.

## Documentation and Build

- Use Rake to build the documentation: `rake doc` compiles the LaTeX
  documentation in `doc/` into `out/doc/`.
- Use Rake to clean build results: `rake clean` removes generated artifacts
  (`.aux`, `.log`, `.pdf`, etc.) and `rake clobber` additionally removes the
  `out/` build directory. See `Rakefile` and `rakelib/basic.rake`.

## Dependencies

- If a change requires `bundle install`, ask the user to run it and wait for
  confirmation; do not run it yourself.
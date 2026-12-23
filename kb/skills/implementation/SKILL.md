---
name: implementation
description: End-to-end feature implementation workflow with exit gates.
---

# Implementation Workflow

0. Branch from `main` into a worktree under `kilo-worktrees/`. All repository changes happen inside the worktree; never commit on `main`.
1. Create hemingway bridge in `.kilo/bridges/`.
2. Write requirements in `doc/requirements/`. Requirements originating from a GitHub issue use document ID `GH-<issue-number>` (see `kb/skills/requirement-writing/SKILL.md`).
3. Plan (use `.kilo/plans/`).
4. Write acceptance tests.
5. Implement code.
6. Write unit tests (TDD / Red-Green-Refactor; see `kb/semantic-anchors.md`).
7. Code review.
8. Static analysis (`rubocop Rakefile rakelib`).
9. Push and open MR; wait for pipeline (`gh`).
10. User review and merge.
11. Post-merge submodule/root sync; remove worktree.

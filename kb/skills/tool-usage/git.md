---
name: tool-usage-git
description: Git conventions: branches, worktrees, submodules, sandbox read-only commands.
---

# Git Conventions

- Branch from `main`; work in worktrees under `kilo-worktrees/`.
- Never commit on `main`.
- Submodule changes: commit submodule first, then root.
- Read-only git commands run in sandbox; mutating commands require approval.

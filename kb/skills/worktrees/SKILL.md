---
name: worktrees
description: How to work with git worktrees under the project's feature-branch rules: branch from `main`, create a worktree under `kilo-worktrees/`, commit and push inside the worktree, and never commit on `main`.
---

# Working with git worktrees

Use this when you start a feature on this project. Every feature begun from `main` is developed on its own branch, with a matching worktree under `kilo-worktrees/`. Commit and push happen inside the worktree; committing on `main` is not allowed (pushes are rejected server-side).

## Rules

- Each feature started from `main` is developed on its own branch.
- Create a worktree for that branch in `kilo-worktrees/`.
- All repository changes happen inside the worktree; never edit files directly on `main`.
- Commit and push may be done inside the worktree.
- Committing on `main` is not allowed (pushes rejected by GitHub).

## Workflow

1. Create a feature branch from clean `main`:

   ```
   git checkout -b feature/<name> main
   ```

2. Add a worktree for that branch inside `kilo-worktrees/`:

   ```
   git worktree add kilo-worktrees/<branch> <branch>
   ```

   For example, `feature/worktrees-skill` becomes `kilo-worktrees/feature-worktrees-skill`.

3. Do all development inside the worktree. Commit and push from there:

   ```
   git -C kilo-worktrees/<branch> add <files>
   git -C kilo-worktrees/<branch> commit -m "message"
   git -C kilo-worktrees/<branch> push
   ```

4. Never commit on `main`. All commits and pushes go through the worktree on the feature branch.

## Listing worktrees

```
git worktree list
```

Each entry shows the worktree path and the branch it tracks.

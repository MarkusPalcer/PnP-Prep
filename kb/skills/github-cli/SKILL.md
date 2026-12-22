---
name: github-cli
description: GitHub CLI workflows: PRs, Actions workflows/runs, artifacts, failing-run triage, and user escalation.
---

# GitHub CLI

Use `gh` for PRs, workflows, runs, artifacts, and events.

## Failing Run Triage

1. Inspect failing run: `gh run view <id>`.
2. Download logs/artifacts if needed: `gh run download <id>`.
3. Attempt fix locally; rerun: `gh run rerun <id>`.
4. If result unobtainable, ask user for guidance.

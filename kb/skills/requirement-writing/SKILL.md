---
name: requirement-writing
description: How to write requirement documents in doc/requirements/ using .template.md, one file per requirement ID.
---

# Requirement Writing

Use `doc/requirements/.template.md` as template. One file per requirement named `REQ-<PKG>-<NNN>.md`.

If a requirement originates from a GitHub issue, its document ID is `GH-<issue-number>` (file named `GH-<issue-number>.md`) and the "More Information" section must contain a link to that issue. Existing `REQ-` files are not migrated; this rule applies only to new GitHub-issue-derived requirements.

Do not just copy the template. Read the corresponding test file and fixture, then fill in a real, human-readable requirement:
- Title: short representative title.
- Statement: single testable "The system shall ..." statement based on observed behavior.
- Rationale: why it exists.
- Acceptance Criteria: verifiable criteria.
- Verification Method: Test, referencing test file.
- More Information: supporting context. For GitHub-issue-derived requirements, include a link to the issue.

Use normative language and precise units.

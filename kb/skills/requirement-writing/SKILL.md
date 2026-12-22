---
name: requirement-writing
description: How to write requirement documents in doc/requirements/ using .template.md, one file per REQ ID.
---

# Requirement Writing

Use `doc/requirements/.template.md` as template. One file per requirement named `REQ-<PKG>-<NNN>.md`.

Do not just copy the template. Read the corresponding test file and fixture, then fill in a real, human-readable requirement:
- Title: short representative title.
- Statement: single testable "The system shall ..." statement based on observed behavior.
- Rationale: why it exists.
- Acceptance Criteria: verifiable criteria.
- Verification Method: Test, referencing test file.
- More Information: supporting context.

Use normative language and precise units.

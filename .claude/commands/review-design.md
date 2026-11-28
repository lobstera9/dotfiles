---
description: Review a design or architecture against principles and upstream decisions. No edits.
allowed-tools: Read, Grep, Glob, Task
---
DESIGN REVIEW. What: $ARGUMENTS (if empty, the most recent plan or the active mode's main document)

Do not edit any file except appending findings to blueprint/BACKLOG.md.

By mode:
- design: completeness of features and acceptance criteria, flow gaps, conflicting requirements, scope creep, consistency with DESIGN_SYSTEM.md.
- architect: delegate to the architect subagent. Fit with requirements, coupling, scalability, security, operability, cost, unjustified infrastructure, missing ADRs.
- code: delegate to the architect subagent. Does the class design in blueprint/code match the architecture contracts? SOLID, pattern misuse, testability.

Report findings grouped High / Medium / Low. Each: problem, why it matters, fix, effort (S/M/L).

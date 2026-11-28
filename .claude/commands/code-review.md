---
description: Review recent code changes. No edits.
allowed-tools: Read, Grep, Glob, Task, Bash(git diff:*), Bash(git status:*), Bash(git log:*), Edit(blueprint/BACKLOG.md)
---
CODE REVIEW. Scope: $ARGUMENTS (if empty, uncommitted changes from `git diff`)

Delegate to the code-reviewer subagent. Do not edit any file except appending findings to blueprint/BACKLOG.md.

The reviewer checks:
- Bugs and logic errors
- Match with the contracts in blueprint/architecture and the class design in blueprint/code
- Coding standards for the language
- Error handling, edge cases, security
- Missing or weak tests

Report findings grouped High / Medium / Low with file and line references, the fix and effort (S/M/L).

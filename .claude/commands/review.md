---
description: Second opinion on a brief or on code changes. Changes nothing.
allowed-tools: Read, Grep, Glob, Task, Bash(git diff:*), Bash(git status:*), Bash(git log:*)
---
REVIEW. Target: $ARGUMENTS
- empty: the uncommitted changes if there are any, otherwise the latest brief
- a brief path or "brief": that brief
- a file, folder or "code": that code

Delegate to the reviewer subagent. Do not edit any file.

Reply with at most 5 findings, most important first. Each: problem, why it matters, fix. One line each.
Then one line: "Ready" or "Fix first".
Anything outside the scope of the brief goes under "Noticed", one line each, no action.

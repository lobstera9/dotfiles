---
description: Second opinion on a brief or on code changes. Changes nothing.
allowed-tools: Read, Grep, Glob, Task, Bash(git diff:*), Bash(git status:*), Bash(git log:*)
---
REVIEW. Target: $ARGUMENTS
- empty: the uncommitted changes if there are any, otherwise the latest brief
- a brief path or "brief": that brief
- a file, folder or "code": that code

Delegate to the reviewer subagent. Do not edit any file.
If this target was reviewed earlier in this session, pass the previous findings to the reviewer and mark it a re-review.

Reply with every finding, grouped and numbered:
- Blockers: wrong, missing or risky; must be fixed before /go
- Should fix: real gaps that are cheap to fix now
- Nits: optional, at most 3
Each: location, problem, fix. One line each.
Then one line: "Ready" (no blockers) or "Fix first: N blockers".
Anything outside the scope of the brief goes under "Noticed", one line each, no action.

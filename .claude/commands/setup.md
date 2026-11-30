---
description: One-time setup of blueprint/ for an existing project, or migration of an old blueprint
allowed-tools: Read, Grep, Glob, Task, Write(blueprint/**), Edit(blueprint/**), Bash(mkdir:*), Bash(mv:*), Bash(git log:*), Bash(ls:*), Bash(find:*)
---
SETUP. Notes from me: $ARGUMENTS

Use the blueprint layout in the global CLAUDE.md. Write only inside blueprint/. Never touch project source.

## If blueprint/ already exists (migration)
1. List what is there and show a short migration plan: what becomes map.md, what moves to archive/. Wait for "go".
2. Build map.md from the old architecture docs plus a quick check of the code.
3. Move everything else into blueprint/archive/, keeping its folder structure. Delete nothing.
4. Create briefs/ and session.md if missing.

## If blueprint/ does not exist
1. Delegate mapping to the explorer subagent (one per top-level area for large projects). Ask for summaries under one page each.
2. Write map.md: one overview Mermaid diagram, then one small diagram per main area, 1-2 sentences each. First line: `> Status: inferred from code, not yet confirmed`.
3. Create an empty briefs/ folder and a session.md with "No work yet".
4. If no project CLAUDE.md exists, create a short one: stack, build/test/lint commands, folders not to touch.

## Report (max 8 lines)
Files created or moved, anything you were unsure about, and whether to commit or .gitignore blueprint/.

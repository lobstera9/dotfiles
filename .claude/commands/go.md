---
description: Build exactly what the latest approved brief says, without stopping for each file
allowed-tools: Read, Grep, Glob, Edit, Write, Bash
---
GO. Brief: $ARGUMENTS (if empty, the most recent brief in blueprint/briefs/)

1. Read the brief. If its status is not draft or approved, or it is unclear, stop and ask.
2. Build exactly what it describes. Touch only the files it lists, plus tests. If you must touch another file or deviate, stop and explain first.
3. Follow the coding-standards skill. Write tests with the code. Run the project's tests and linter if they exist and fix failures.
4. Do not commit. Do not fix anything outside the brief; list it under "Noticed" instead.
5. If the change altered the structure, update blueprint/map.md (keep it small).
6. Set the brief's status to `done`.
7. Reply with, and nothing more:
   - Changed: files, one line each
   - Tests: what ran, result
   - Check it: the manual steps from the brief
   - Noticed: one line per out-of-scope item, if any
   - Suggested commit message

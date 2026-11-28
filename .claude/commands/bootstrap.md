---
description: Fill blueprint/ from an existing codebase. Tiered to save tokens.
allowed-tools: Read, Grep, Glob, Task, Write(blueprint/**), Edit(blueprint/**), Bash(git log:*), Bash(ls:*), Bash(find:*)
---
BOOTSTRAP. Arguments: $ARGUMENTS
- empty: quick tier for the whole project
- a folder path: quick tier limited to that folder
- `deep <module or folder>`: deep tier for that module only

Prerequisite: blueprint/ exists. If not, tell me to run /setup-project first.
Write only inside blueprint/. Never touch project source.
Do not overwrite content I have confirmed. Only add or update sections marked inferred.

## Quick tier (default)
1. Delegate mapping to the explorer subagent. For large projects, run one explorer per top-level area in parallel. Ask each for a summary under one page; do not read whole files into this conversation.
2. From the summaries, write:
   - architecture/ARCHITECTURE.md: overview, one Mermaid component diagram, module list with one line each
   - architecture/tech-stack.md: languages, frameworks, key libraries, infrastructure found (database, cache, messaging, auth)
   - design/features.md: features inferred from routes, screens and public APIs, one line each
   - design/DESIGN_SYSTEM.md: only if there is UI code. Colours, fonts and components found
3. Mark every inferred section with `> Status: inferred from code, not yet confirmed`.
4. Append BACKLOG.md entries for anything unclear, inconsistent or risky.

## Deep tier (`deep <target>`)
For the named module only:
- code/modules/<module>.md: Mermaid classDiagram, responsibilities, patterns, public interfaces
- key sequence flows as Mermaid sequenceDiagrams in ARCHITECTURE.md
- user flows for its screens in design/user-flows.md, if it has UI
- ADRs in architecture/adr/ for decisions visible in the code, marked inferred

## Report
- Files written
- Confidence per document: High / Medium / Low
- Top 5 questions for me to confirm or correct
- Modules worth a deep pass next
- Suggested commit message

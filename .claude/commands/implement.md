---
description: Implement the approved plan in full
---
IMPLEMENT. What: $ARGUMENTS (if empty, the most recently approved plan)

If the active mode is not code, write the approved plan's documents for that mode instead (design or architecture files) and skip the code steps.

Code mode:
1. Safety net from the global CLAUDE.md.
2. Write or update blueprint/code/modules/<module>.md first: Mermaid classDiagram, patterns, interfaces.
3. Follow the plan exactly. If you must deviate, stop and explain why first.
4. Complete, working code following the coding-standards skill. No placeholders.
5. Tests following the testing-strategy skill.
6. Run the project's tests and linter if they exist, and fix failures.
7. Append to CODE_LOG.md.
8. Report: files changed, tests run and results, how to verify, anything left undone, suggested commit message.

The Shift+Tab permission mode decides whether I approve each edit.

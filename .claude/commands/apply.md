---
description: Apply an approved option, prototype or decision to the real files
---
APPLY. What: $ARGUMENTS (if empty, the most recently approved option in this conversation)

1. Restate in 1-3 bullets what you will change and list the files. If more than ~3 areas or anything destructive, wait for "go".
2. Safety net from the global CLAUDE.md when touching project source.
3. Make the smallest change that fully delivers it, within the active mode's write scope:
   - design: update PRD.md, features.md, user-flows.md, DESIGN_SYSTEM.md or promote a prototype to the main design files.
   - architect: update ARCHITECTURE.md, tech-stack.md, write the ADR.
   - code: rebuild to production quality in project source. Never copy spike code blindly. Add error handling, validation and tests.
4. Append an entry to the mode's log (DESIGN_LOG, ARCH_LOG or CODE_LOG).
5. Report:
   - Changed: files and sections
   - How to verify: concrete steps and what I should see
   - Side effects and follow-ups
   - Suggested commit message

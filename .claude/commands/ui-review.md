---
description: Critique the UI of a prototype or the live app. No edits.
allowed-tools: Read, Grep, Glob, Edit(blueprint/BACKLOG.md)
---
UI REVIEW. What: $ARGUMENTS (if empty, the latest prototype in blueprint/design/prototypes/ or the main UI files)

Do not edit any file except appending findings to blueprint/BACKLOG.md. Follow the ui-design skill.

Audit:
- Visual hierarchy, spacing rhythm, alignment, typography scale
- Colour contrast and consistency with DESIGN_SYSTEM.md
- Interaction states: hover, focus-visible, active, disabled, loading, empty, error, success
- Responsiveness across the target devices in blueprint/README.md
- Accessibility: semantic HTML, labels, keyboard navigation, focus order, ARIA only where needed
- UX flow friction and copy clarity
- Code health: duplication, inline-style sprawl, magic numbers

Report findings grouped High / Medium / Low. Each: problem, why it matters, fix, effort (S/M/L).

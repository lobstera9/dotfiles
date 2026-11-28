---
description: Load project context and report the current state. No edits.
allowed-tools: Read, Grep, Glob, Bash(git status:*), Bash(git log:*)
---
Start-of-session briefing. Do not edit anything.

Focus, if given: $ARGUMENTS

1. Read blueprint/README.md, HANDOFF.md, BACKLOG.md and the active mode's folder. If blueprint/ is missing, say so and suggest /setup-project.
2. Reply with:
   - Active mode (or "none, pick one with /output-style")
   - The app in 3-5 lines
   - Where we left off and the next steps from HANDOFF.md
   - Top open BACKLOG items for this mode
   - Health snapshot: top 3 strengths and top 3 issues relevant to this mode
   - Git state: branch, uncommitted changes
3. End with: "Ready."

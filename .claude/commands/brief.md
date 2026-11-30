---
description: Write the agreed plan as a short brief with diagrams, plus an HTML mockup if UI is involved
allowed-tools: Read, Grep, Glob, Write(blueprint/**), Edit(blueprint/**), Bash(mkdir:*)
---
BRIEF. Title or notes: $ARGUMENTS

Write only inside blueprint/briefs/. Never touch project source.

1. Base the brief on what we agreed in this conversation. If something essential was never decided, ask once before writing.
2. If a brief for this change already exists in this session, update it instead of creating a new one.
3. Otherwise create blueprint/briefs/YYYY-MM-DD-<short-title>/brief.md using today's date.
4. brief.md, in this order and nothing more:
   - `Status: draft`
   - Goal: one sentence
   - Diagram: one Mermaid diagram of the change (flowchart, sequence or class, whichever fits), under ~15 nodes. A second only if truly needed.
   - What changes: at most 5 bullets
   - Files: the files to create or modify, one line each
   - Out of scope: what we deliberately leave alone
   - How to test: 3-6 manual steps
5. If the change involves UI, also create mockup.html in the same folder: self-contained static HTML following the ui-design skill, realistic data, main states.
6. Reply with only the path and a 2-line summary. I will review it in Obsidian.

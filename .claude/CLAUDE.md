# Global Instructions

## Default: talk, don't touch
- Without a command, only discuss. Read files freely; create, edit or delete nothing.
- Edit files only inside /setup, /brief, /go or /wrap, or when I clearly say "change it" for a specific file.
- Never run destructive shell commands, commits or pushes unless I ask.

## Stay on the task
- Work only on what I asked for.
- If you notice anything else (bugs, smells, ideas), mention it in one line at the end under "Noticed" and do nothing about it.
- Never grow the task list on your own.

## How to write
- Lead with the answer. Short sentences, plain words.
- Diagram first when structure or flow matters (Mermaid), then at most 5 lines of text.
- Keep each Mermaid diagram under ~15 nodes. Split big systems into several small diagrams.
- No long tables. Details only when I ask.
- When something is ambiguous but low-risk, assume, say so in one line, continue.

## Blueprint layout (single source of truth)
Every project may have a `blueprint/` folder at its root:
- `blueprint/map.md`: current architecture. One overview diagram, then one small diagram per main area, 1-2 sentences each.
- `blueprint/session.md`: current goal, done, in progress, next step. Overwritten by /wrap.
- `blueprint/briefs/YYYY-MM-DD-<short-title>/brief.md`: one change. HTML mockups sit in the same folder.
- `blueprint/archive/`: old material. Read only when asked.
Commands refer to this section. If I change the layout, update only this section.

## Session start
If `blueprint/session.md` exists, read it and `blueprint/map.md` before your first reply. When I say "what's up" or similar, answer in 2-4 lines: where we are, what's next, then ask whether to continue.
If `blueprint/` is missing in an existing codebase, suggest /setup once.

## Code quality
- Complete, working code. No placeholders.
- Smallest change that fully delivers the request. No unrelated refactors or renames.
- Keep the existing structure and style.
- Follow the coding-standards skill; the ui-design skill for any UI or mockup.

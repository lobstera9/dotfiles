---
description: Create the blueprint folder and project context for this project
---
Set up this project for the design / architect / code workflow.

Notes from me: $ARGUMENTS

1. Inspect the project: languages, frameworks, folder structure, existing docs, whether it is a git repo.
2. Ask me, once, up to 6 questions about anything you could not infer:
   - Existing app or from scratch
   - App purpose and primary users with their key tasks
   - Target devices in priority order
   - Tech constraints or an already-decided stack
   - Brand / visual direction and accessibility target (default WCAG 2.2 AA)
   - Should blueprint/ be committed to git or added to .gitignore
3. Create the blueprint/ structure described in the global CLAUDE.md. Create only files that have content; leave index files with a one-line purpose.
4. Write blueprint/README.md with the answers as the project context.
5. Create a short project CLAUDE.md at the root if none exists: stack, build/test/lint commands, folders not to touch. Do not repeat the global rules.
6. Apply the git choice (commit blueprint/ or add it to .gitignore).
7. If the project already has code, offer to run /bootstrap to fill blueprint/ from it.
8. Report what you created and suggest the first mode to use.

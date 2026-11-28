---
description: Build a throwaway variant to compare without touching real work
---
PROTOTYPE. What: $ARGUMENTS

By mode:
- design: create blueprint/design/prototypes/<feature>-v<n>.html. Self-contained static HTML. Reuse tokens and components from DESIGN_SYSTEM.md. Realistic sample data. Include the main states (default, empty, loading, error).
- architect: create a written option sketch in blueprint/architecture/spikes/<topic>.md with a Mermaid diagram, not code.
- code: create a throwaway spike in blueprint/code/spikes/<topic>/ to test a library or approach. Never touch project source.
- no mode: ask which mode first.

State every assumption. End with: what the prototype shows, what it ignores, what must change before applying it for real.

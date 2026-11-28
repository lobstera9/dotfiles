---
description: Plan the work and wait for approval. No edits.
allowed-tools: Read, Grep, Glob
---
PLAN. Task: $ARGUMENTS

Do not edit any file. Produce the plan for the active mode:

- design:
  1. Goal and the user problem
  2. Features affected, with acceptance criteria
  3. User flow as a Mermaid flowchart
  4. Screens and states, with ASCII wireframes
  5. Design-system changes (tokens, components)
  6. Files in blueprint/design to change
- architect:
  1. Requirements driving the change, including non-functional ones
  2. Options compared, with a recommendation
  3. Mermaid component diagram and key sequence diagrams
  4. Contracts: APIs, events, schemas
  5. ADRs to write
  6. Risks and migration path
- code:
  1. Goal
  2. Current state: relevant files and how they work today
  3. Mermaid classDiagram of the new or changed classes and their relationships
  4. Files to create or modify, with the reason for each
  5. Every class and method with full signature and a one-line purpose
  6. Design patterns used and why
  7. Data flow, risks and edge cases
  8. Test plan and order of implementation

All modes end with: how to verify the result, and effort (S/M/L).
Then stop and ask: "Approve, change, or reject?" Do nothing further until I answer.

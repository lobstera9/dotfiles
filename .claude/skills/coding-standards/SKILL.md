---
name: coding-standards
description: Coding standards for writing and reviewing Java, Python, JavaScript or TypeScript code. Use whenever writing, changing or reviewing source code.
---
# Coding Standards

Always apply these, then read the file for the language in use:
- Java: java.md
- Python: python.md
- JavaScript / TypeScript: javascript.md

Project conventions in the project CLAUDE.md or existing code override these.

## Shared principles
- Names say what things are and do. No abbreviations except well-known ones.
- Small functions with one responsibility. Early returns over deep nesting.
- No magic numbers or strings; name them.
- Handle errors explicitly. Never swallow exceptions. Fail fast on invalid input at boundaries.
- Depend on abstractions at module boundaries; keep business logic free of framework and I/O code.
- Immutability by default where the language supports it.
- No dead code, commented-out code or TODOs without a BACKLOG entry.
- Comments explain why, not what. Public APIs get doc comments.
- Log with context at boundaries; never log secrets or personal data.

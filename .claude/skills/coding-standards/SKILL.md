---
name: coding-standards
description: Coding and testing standards for Java, Python, JavaScript or TypeScript. Use whenever writing, changing, testing or reviewing source code.
---
# Coding Standards

Apply these, then read the file for the language in use: java.md, python.md, javascript.md.
Project conventions in the project CLAUDE.md or existing code override these.

## Code
- Names say what things are and do. No unclear abbreviations.
- Small functions, one responsibility. Early returns over deep nesting.
- No magic numbers or strings; name them.
- Handle errors explicitly. Never swallow exceptions. Validate input at boundaries.
- Keep business logic free of framework and I/O code.
- Immutability by default where the language supports it.
- No dead code, commented-out code or stray TODOs.
- Comments explain why, not what. Public APIs get doc comments.
- Never log secrets or personal data.

## Tests
- Many unit tests, fewer integration tests, few end-to-end.
- Test behaviour through public interfaces, one behaviour per test, named given/when/then.
- Cover the brief's goal first, then edge cases and error paths.
- Mock only external systems. Tests are deterministic: no sleeps, no reliance on time, order or network.
- A bug fix starts with a failing test that reproduces it.
- Frameworks: JUnit 5 + AssertJ (Java), pytest (Python), the project's runner, Vitest or Jest (JavaScript).

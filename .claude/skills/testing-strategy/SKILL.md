---
name: testing-strategy
description: Testing approach for writing and reviewing tests in any language. Use when writing tests or reviewing coverage.
---
# Testing Strategy

- Test pyramid: many unit tests, fewer integration tests, few end-to-end tests.
- Test behaviour through public interfaces, not private implementation.
- One behaviour per test. Name tests after the behaviour: given / when / then.
- Cover acceptance criteria first, then edge cases and error paths.
- Contract tests at module and service boundaries defined in blueprint/architecture.
- Use real dependencies in integration tests where practical (e.g. Testcontainers); mock only external systems.
- Tests are deterministic: no sleeps, no reliance on order, time or network.
- A bug fix starts with a failing test that reproduces it.
- Frameworks: JUnit 5 + AssertJ (Java), pytest (Python), the project's runner (Vitest or Jest) for JavaScript.

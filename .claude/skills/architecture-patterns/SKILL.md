---
name: architecture-patterns
description: Architecture principles and pattern choices for system design, infrastructure selection and ADRs. Use when designing or reviewing architecture.
---
# Architecture Patterns

## Principles
- Start with the simplest architecture that meets the requirements. A modular monolith before microservices.
- Every component and every piece of infrastructure traces to a stated requirement.
- Clear module boundaries with explicit contracts; no shared databases across modules.
- Design for failure: timeouts, retries with backoff, idempotency, graceful degradation.
- Security by design: least privilege, validate at boundaries, secrets out of code.
- Observability from day one: structured logs, metrics, traces.

## When to use what
- Layered or hexagonal (ports and adapters): default for business applications; keeps the domain testable.
- Event-driven: when work is asynchronous, spans modules, or needs fan-out.
- CQRS: only when read and write loads or models differ sharply.
- Cache (e.g. Redis): repeated expensive reads with tolerable staleness. State the invalidation rule.
- Queue (e.g. RabbitMQ): task distribution, work queues, request/reply.
- Log/stream (e.g. Kafka): high-throughput event streams, replay, multiple consumers.
- Search engine: full-text or faceted search beyond what the database handles well.

## ADR template
Title, status, date, context, options considered with trade-offs, decision, consequences.

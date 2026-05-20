# Background Services

> Worker and consumer patterns, graceful shutdown, and health check conventions. Skills read this when generating background workers, hosted services, or reviewing worker code.

---

## Background service types

| Type | Description | Example |
|------|-------------|---------|
| Consumer | Reads from message broker; processes one message at a time | Order processing worker |
| Relay | Reads from outbox table; publishes to broker | Outbox relay |
| Scheduler | Runs on a timer; performs a recurring job | Daily report generator |
| Processor | Long-running computation; no message broker | Batch data import |

---

## Concurrency model

- Default: single-threaded message processing per consumer instance
- Scale-out: run multiple consumer instances (horizontal scaling), not goroutines/tasks per instance
- Concurrent consumers for the same queue must all be idempotent (see `messaging-patterns.md`)

---

## Graceful shutdown

Every background service must handle shutdown signals cleanly.

**Shutdown sequence:**
1. Receive shutdown signal (SIGTERM, cancellation token, etc.)
2. Stop accepting new messages / new work items
3. Complete in-flight work (with timeout — see platform default below)
4. Flush outbox relay if applicable
5. Close connections and exit cleanly

**In-flight timeout:** _fill in your platform default (e.g. 30 seconds)_

**Implementation note:** Never kill a service mid-transaction. Ensure the shutdown timeout is longer than your longest expected message processing time.

---

## Health checks

Every background service exposes health check endpoints.

| Endpoint | Returns | Purpose |
|----------|---------|---------|
| `/health/live` | 200 if process is running | Liveness — used by orchestrator to restart crashed pods |
| `/health/ready` | 200 if ready to accept work | Readiness — used by orchestrator before routing traffic |

**Readiness dependencies to check:**
- Database connectivity
- Broker connectivity
- Any required seed data loaded

---

## Error handling in workers

| Error type | Action |
|-----------|--------|
| Transient (DB timeout, network blip) | Retry with exponential backoff (see `messaging-patterns.md`) |
| Permanent (schema mismatch, invariant violation) | Dead-letter; log structured error; do not crash the worker |
| Unhandled exception | Log with stack trace; dead-letter the message; worker continues |
| Repeated failures on same message | Move to DLQ after retry exhaustion; alert |

**Never let a single bad message crash the worker process.**

---

## Logging in workers

Every message processing cycle logs:
- `{messageType}` and `{messageId}` at the start
- Processing duration at the end
- Any business outcome (created, updated, skipped, dead-lettered) as a structured field
- Errors with full context (messageType, messageId, correlationId, exception)

Use the structured logging pattern from `patterns/coding-standards.md`.

# Coding Standards

> Naming, async, error handling, logging, and structural conventions. Skills read this when generating code, reviewing PRs, or running compliance checks.

---

## Naming

| Concern | Convention | Example |
|---------|-----------|---------|
| Files | _fill in_ | _fill in_ |
| Classes / types | _fill in_ | _fill in_ |
| Interfaces | _fill in_ | _fill in_ |
| Methods / functions | _fill in_ | _fill in_ |
| Variables | _fill in_ | _fill in_ |
| Constants | _fill in_ | _fill in_ |
| Database tables | _fill in_ | _fill in_ |
| Database columns | _fill in_ | _fill in_ |
| Message types | _fill in_ | _fill in_ |

---

## Async / concurrency

- All I/O operations must be async end-to-end — no sync-over-async wrappers
- Never block a thread waiting for an async result (no `.Result`, `.Wait()`, or equivalent)
- Use cancellation tokens in all async methods that accept external input
- Long-running CPU work belongs in a background service, not in a request handler

---

## Error handling

- **Domain errors** are modelled explicitly (result types, domain exceptions, or discriminated unions) — not generic exceptions
- **Infrastructure errors** (DB failure, network timeout) are caught at the boundary, logged, and converted to appropriate error responses or dead-lettered
- Never swallow exceptions silently — at minimum log them
- Never expose raw exception messages or stack traces in HTTP responses
- Use a global error handler / exception middleware at the API boundary

---

## Logging

Use structured logging throughout. Every log entry should be queryable by its fields.

```
// Correct — structured fields
logger.Info("Order placed", { orderId, customerId, totalAmount })

// Incorrect — string interpolation
logger.Info($"Order {orderId} placed by {customerId}")
```

**Required fields on every log entry:**
- `correlationId` — from the incoming request or message
- `serviceName` — set in application startup config

**Log levels:**
| Level | Use for |
|-------|---------|
| Debug | Development diagnostics only — never in production |
| Info | Normal business events (order placed, payment processed) |
| Warning | Recoverable anomalies (retry attempt, fallback used) |
| Error | Failed operations that need attention |
| Critical | Service-threatening failures |

---

## Dependency injection

- All dependencies injected via constructor — no service locator
- Register services with the narrowest appropriate lifetime:
  - **Transient:** Stateless helpers
  - **Scoped:** Per-request or per-message work (DB context, unit of work)
  - **Singleton:** Thread-safe, shared resources (HTTP client factory, config)
- Interfaces for every dependency that has more than one implementation or that is tested via fake

---

## Code organisation

- One public class per file (or one primary type with private nested types)
- Methods under 30 lines — extract if longer
- Classes under 300 lines — extract if larger
- No magic numbers — use named constants or configuration
- No commented-out code — delete it, git history preserves it

---

## Security baseline

- Never log credentials, tokens, PII, or secrets
- Never hardcode secrets — use environment variables or a secret manager
- Validate all external input at the boundary (HTTP request, message payload)
- Parameterise all queries — no string concatenation in SQL
- These rules are enforced by `/security-review` and the `@compliance-reviewer` agent

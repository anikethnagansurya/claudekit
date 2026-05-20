# Messaging Patterns

> Outbox, idempotent consumers, dead-letter handling, and retry policy. Skills read this when generating consumers, publishers, or reviewing messaging code.

---

## Outbox pattern (mandatory for all publishers)

Every service that publishes events uses the outbox pattern. This guarantees at-least-once delivery without distributed transactions.

**Implementation steps:**
1. Begin a database transaction
2. Apply domain changes to the domain table
3. Insert the event into the `outbox_messages` table (same transaction)
4. Commit the transaction
5. A background relay reads unpublished entries and publishes them to the broker
6. On successful publish, mark the entry as published (or delete it)

**Never publish directly to the broker inside a domain transaction.** The broker publish and the DB commit are not atomic — direct publishing risks either duplicate events or lost events on crash.

---

## Idempotent consumers (mandatory)

Every consumer must be idempotent — processing the same message twice must produce the same result as processing it once.

**Implementation options:**
- **Idempotency key table:** Insert a record keyed on `(messageType, messageId)` inside the same transaction as the domain change. Reject (ack and discard) if the key already exists.
- **Natural idempotency:** The operation is inherently safe to repeat (e.g. upsert by business key).

**Idempotency key table convention:**
```
Table: processed_messages
Columns: message_id (PK), message_type, processed_at
Retention: delete entries older than 30 days
```

---

## Retry policy

| Scenario | Policy |
|----------|--------|
| Transient failure (network, DB timeout) | Retry with exponential backoff: 1s, 2s, 4s, 8s |
| Permanent failure (schema mismatch, business rule violation) | Dead-letter immediately — do not retry |
| Retry exhaustion | Move to DLQ; alert on-call |

**Max retries:** _fill in your platform default_  
**Retry backoff base:** _fill in_

---

## Dead-letter queue (DLQ) handling

- Every queue has a corresponding DLQ
- Messages move to DLQ on retry exhaustion or permanent failure
- On-call team monitors DLQ depth via observability dashboard
- Replay process: fix root cause → re-publish from DLQ → verify idempotency holds

---

## Consumer startup and graceful shutdown

- Consumers must complete in-flight message processing before shutting down
- Register a shutdown hook: stop accepting new messages → drain in-flight → exit
- In-flight timeout: _fill in your platform default (e.g. 30s)_

---

## Event ordering

_Describe whether ordering is guaranteed and how ordering-sensitive consumers should behave._

- Ordering is NOT guaranteed across the platform by default
- If ordering matters, use a partition key (e.g. entity ID) to route related messages to the same partition
- Never assume message arrival order — design consumers to handle out-of-order delivery

---

## Schema evolution rules

- Never remove or rename a field in an existing message type
- Never change the type of an existing field
- Adding new optional fields is always backward compatible
- For breaking changes: introduce a new message type (e.g. `OrderCreatedV2`), run consumers for both in parallel, deprecate old type after all consumers migrate

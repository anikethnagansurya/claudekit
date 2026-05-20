# Message Broker Overview

> Broker setup, topology, routing conventions, and the outbox pattern. Skills read this when generating consumers, publishers, or reviewing messaging code.

---

## Broker

| Field | Value |
|-------|-------|
| Technology | _fill in_ |
| Hosted at | _fill in_ |
| Management UI | _fill in (e.g. http://localhost:15672)_ |
| Connection config location | _fill in (e.g. appsettings.json § RabbitMQ, env var)_ |

---

## Topology

### Exchanges / topics

| Name | Type | Purpose |
|------|------|---------|
| | | |

### Routing conventions

_How are messages routed? Describe routing keys, topic naming patterns, or partition strategies._

```
Exchange/Topic pattern: [domain].[entity].[event]
Example: orders.order.created
```

### Queue / subscription naming

```
Pattern: [service-name].[exchange-name]
Example: notifications.orders.order.created
```

---

## Outbox pattern

All services that publish events use the outbox pattern to guarantee at-least-once delivery without distributed transactions.

**How it works:**
1. Event is written to an outbox table in the same DB transaction as the domain change
2. A background relay reads unpublished outbox entries and publishes them to the broker
3. Published entries are marked complete (or deleted after TTL)

**Outbox table convention:**
```
Table: outbox_messages
Columns: id, event_type, payload (JSON), created_at, published_at (nullable)
```

_Adjust to match your actual outbox implementation._

---

## Dead-letter handling

| Queue / topic | DLQ / DLT name | Retry policy | Alert threshold |
|--------------|---------------|-------------|----------------|
| | | | |

**DLQ processing:** _Describe how dead-lettered messages are reviewed and replayed._

---

## Message serialisation

| Field | Value |
|-------|-------|
| Format | _JSON / Protobuf / Avro_ |
| Envelope / wrapper | _Does every message have a standard envelope? Describe it._ |
| Schema registry | _If applicable_ |
| Versioning strategy | _e.g. additive only, envelope version field_ |

---

## Local development

_How do developers run the broker locally?_

```bash
# Example: start broker via Docker Compose
docker compose up broker
```

_Replace with your actual command._

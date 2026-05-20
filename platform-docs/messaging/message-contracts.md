# Message Contracts

> All event and command types across the platform. Skills read this when generating consumers, publishers, contract tests, or reviewing API changes. Keep one entry per message type.

---

## Conventions

- Every message has a `messageType` field (the event or command name)
- Every message has a `correlationId` for tracing
- Payload fields use camelCase
- Breaking changes require a new message type — never remove or rename fields on an existing type

---

## Events

_Events describe something that already happened. They are published by one service and consumed by zero or more services._

### [EventName]

**Published by:** [ServiceName]  
**Consumed by:** [ServiceA, ServiceB]  
**Exchange / topic:** _exchange or topic name_  
**Routing key / partition key:** _if applicable_

**Schema:**
```json
{
  "messageType": "[EventName]",
  "correlationId": "uuid",
  "occurredAt": "ISO-8601",
  "payload": {
    "id": "string",
    "field1": "type",
    "field2": "type"
  }
}
```

**Invariants:**
- `id` is always present and non-empty
- _add any other invariants_

**Versioning:** v1 (current) — no breaking changes since introduction

---

## Commands

_Commands request that something happen. They are sent by one service and consumed by exactly one service._

### [CommandName]

**Sent by:** [ServiceName]  
**Handled by:** [ServiceName]  
**Queue:** _queue name_

**Schema:**
```json
{
  "messageType": "[CommandName]",
  "correlationId": "uuid",
  "payload": {
    "field1": "type"
  }
}
```

---

## Adding a new message type

1. Add the schema here with all required fields
2. Update `services-catalog.md` — add to producer's "Publishes" and consumer's "Consumes" columns
3. Run `/api-contract-check` before merging the producer service PR
4. Consumer service adds a contract test referencing this schema entry

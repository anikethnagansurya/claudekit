# Data Access Patterns

> ORM conventions, migration policy, repository pattern, and the database-per-service rule. Skills read this when generating repositories, migrations, or reviewing data access code.

---

## Database-per-service rule

Each service owns exactly one database schema. No service reads from or writes to another service's database.

**Correct:** Service A reads its own tables → publishes an event → Service B consumes the event and updates its own tables  
**Incorrect:** Service A queries Service B's tables directly

This is a Critical Rule. Any code that crosses this boundary is a blocker in PR review.

---

## ORM / data access layer

| Field | Value |
|-------|-------|
| Primary ORM / data access tool | _fill in_ |
| DB engine | _fill in_ |
| Migration tool | _fill in (may be same as ORM)_ |
| Connection string location | _e.g. env var name, appsettings key_ |

---

## Repository pattern

All data access goes through a repository interface. No ORM calls in service or controller code.

```
IRepository<T>            ← generic interface (if used)
IEntityRepository         ← entity-specific interface
EntityRepository          ← concrete implementation
```

**Rules:**
- Repositories return domain entities, not ORM models
- Complex queries live in the repository, not in service code
- Unit tests inject a fake/in-memory repository — no ORM dependency in tests

---

## Migration conventions

- One migration per logical change (never bundle unrelated changes)
- Migrations are always applied forward — no destructive rollback by default
- Use expand-contract for zero-downtime migrations:
  1. Expand: add the new column/table (nullable or with default)
  2. Deploy: code that writes to old + new
  3. Backfill: populate existing rows
  4. Contract: remove old column/table in a later release
- Migration file naming: `{timestamp}_{description}` e.g. `20240315120000_add_order_status_index`

---

## Transaction conventions

- Transactions wrap the unit of work (business operation)
- Outbox writes happen in the same transaction as domain changes
- Never hold a transaction open across an HTTP call or message publish

---

## Query performance rules

- Add an index for every foreign key
- Add an index for every column used in a WHERE clause on large tables
- Use pagination for all list queries — never return unbounded result sets
- Log queries slower than _X ms_ (fill in your threshold)
- N+1 queries are a blocker in PR review — use eager loading / joins for known associations

---

## Soft delete convention

_Describe whether soft delete is used and how it is implemented._

- Soft delete: `deleted_at` nullable timestamp column (or `is_deleted` boolean)
- All queries must filter out soft-deleted rows by default
- Hard delete: only for GDPR erasure requests — use a dedicated erasure job, not ad-hoc DELETE

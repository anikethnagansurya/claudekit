# Entity & Type Registry

> The canonical list of domain entities, value objects, and shared types across the platform. Rename this file to match your domain (e.g. `domain-model.md`, `event-types.md`). Skills read this when generating message contracts, migration scripts, or API response shapes.

---

## Core domain entities

_One entry per aggregate root or top-level entity._

| Entity | Owning service | Description | Key fields |
|--------|---------------|-------------|-----------|
| | | | |

---

## Entity detail entries

_Copy this template for each entity._

### [EntityName]

**Owning service:** [ServiceName]  
**Type:** `aggregate root` / `entity` / `value object` / `read model`  
**Persisted in:** _DB engine + table/collection name_

**Key fields:**
| Field | Type | Description |
|-------|------|-------------|
| id | | Primary identifier |
| | | |

**Events produced:**
- `[EntityName]Created`
- `[EntityName]Updated`
- `[EntityName]Deleted`

**Invariants (rules that must always hold):**
- 
- 

---

## Shared value objects

_Types used across multiple services._

| Type | Description | Example values |
|------|-------------|---------------|
| | | |

---

## Enumerations

| Enum | Values | Used by |
|------|--------|---------|
| | | |

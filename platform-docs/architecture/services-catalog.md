# Services Catalog

> One row per service. Keep this current — `/audit-platform` reads it to cross-reference service dependencies and check bootstrap status.

---

## Services

| Service name | Repo path / URL | Role | Primary DB | Ports | Key dependencies |
|-------------|----------------|------|-----------|-------|-----------------|
| _fill in_ | _fill in_ | _fill in_ | _fill in_ | _fill in_ | _fill in_ |

---

## Service detail entries

_Add one entry per service below. Copy the template for each new service._

---

### [Service Name]

**Repo:** `_fill in absolute path or URL_`  
**Role:** _fill in_  
**Type:** _fill in — api / worker / gateway / scheduler / hybrid_

**Database:** _fill in DB type — fill in schema name_  
**Ports:** _fill in_  
**Message bindings:** _fill in — Publishes: [] | Consumes: []_

**Direct dependencies:**
- _fill in_

**Bootstrap status:** `not bootstrapped`  
**Last onboarded:** _fill in_

---

## Dependency graph (optional)

_A plain-text diagram of inter-service dependencies._

```
[ServiceA] ──publishes──► [EventBus] ──consumes──► [ServiceB]
[ServiceA] ──HTTP──► [ServiceC]
```

# System Overview

> Fill in each section once during team onboarding. Keep it current when the platform topology changes. Skills and agents read this file at execution time.

---

## Platform purpose

_What does this platform do? One paragraph describing the business domain and the problem it solves._

---

## Subsystems

_List the major subsystems or bounded contexts. One row per subsystem._

| Subsystem | Description | Primary technology |
|-----------|-------------|-------------------|
| | | |

---

## Tech stack summary

| Concern | Choice | Notes |
|---------|--------|-------|
| Primary language | | |
| Web framework | | |
| Data access | | |
| Primary database | | |
| Message broker | | |
| Authentication | | |
| Logging / observability | | |
| Hosting / runtime | | |
| Container / orchestration | | |
| CI/CD | | |

---

## Service topology

_A plain-text diagram showing how services connect. Use ASCII art or describe the data flow._

```
[Client / Frontend]
        │
        ▼
[API Gateway / BFF]
        │
   ┌────┴────┐
   ▼         ▼
[Service A] [Service B]
   │
   ▼
[Shared Database / Event Bus]
```

_Replace the diagram above with your actual topology._

---

## Key architectural decisions

_Link to ADRs or summarise the decisions that constrain how services are built._

| Decision | Outcome | ADR |
|----------|---------|-----|
| Database per service | Each service owns its schema; no shared tables | [ADR-001](adr/) |
| Event-driven integration | Services communicate via events, not direct DB access | [ADR-002](adr/) |

---

## Out of scope (what this platform does NOT do)

_List anything that is explicitly not part of this platform, to prevent scope creep in design conversations._

- 
- 

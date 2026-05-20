# [Platform Name] — Platform Context

> **First time setting up this repo?** Run `/init-platform-docs` — it asks questions and fills in the templates for you.  
> **New developer?** Run `/onboard-developer` to get your full environment set up, then open each service repo in Claude Code and run `/bootstrap-service`.

---

## Platform name & description

**Platform:** _fill in_  
**Organisation:** _fill in_  
**Description:** _fill in — one sentence describing what this platform does and for whom_

---

## Tech Stack

| Dimension | Choice |
|-----------|--------|
| Primary language | _fill in_ |
| API framework | _fill in_ |
| ORM / data access | _fill in_ |
| Primary database | _fill in_ |
| Message broker | _fill in_ |
| Auth / identity | _fill in_ |
| Logging library | _fill in_ |
| Test framework | _fill in_ |
| Observability | _fill in_ |
| CI/CD | _fill in_ |
| Container / hosting | _fill in_ |

---

## Critical Rules (Always Apply)

These rules load into every Claude session. They are non-negotiable and override any agent or skill default.

1. **Database per service** — Never read from or write to another service's database. Cross-service data flows through events or public APIs only.
2. **Outbox for publishing** — All event publishing uses the outbox pattern. No direct broker publish inside a domain transaction.
3. **Idempotent consumers** — Every message consumer is idempotent. Duplicate delivery must never cause duplicate side effects.
4. **No secrets in code** — Credentials, API keys, and tokens are injected from environment variables or a secret manager. Never commit secrets.
5. **Standard error shape** — All API errors use the platform error shape defined in `patterns/api-conventions.md`.
6. **Structured logging** — All log entries use structured fields. No string interpolation of sensitive data.
7. **Approval gates** — Every agent that proposes a write action must be re-spawned with the full payload. Never resume with just "yes" or "proceed".
8. **Stack-agnostic skills** — Skills and agents must never hardcode framework names, ORM names, or product names. Use placeholders: "your ORM", "your test framework".

---

## Quick-reference index

| Folder | Contents |
|--------|----------|
| `architecture/` | System overview, services catalog, integrations, entity types, ADRs |
| `messaging/` | Broker setup, message contracts |
| `patterns/` | API conventions, data access, messaging, background services, testing, coding standards |
| `shared-libraries/` | Internal package registry |
| `infrastructure/` | Deployment, developer setup, env vars, networking |
| `workflows/` | Git/PR, release process, incident runbook, Claude onboarding |
| `.claude/commands/` | Platform-level slash commands |
| `.claude/agents/` | Platform-level subagents |

---

## Available platform commands

| Command | What it does |
|---------|-------------|
| `/init-platform-docs` | **Start here** — guided wizard that fills in all templates via questions + numbered choices |
| `/generate-prd` | Senior BA role: reads specs, asks questions, produces PRD |
| `/review-prd` | Technical review of a PRD against architecture and patterns |
| `/generate-stories` | Generate epics and stories from a reviewed PRD |
| `/generate-adr` | Guided Architecture Decision Record creation |
| `/review-architecture` | Cross-service architecture review |
| `/audit-platform` | Platform-wide governance check across all registered services |
| `/dependency-report` | Cross-service package version matrix and vulnerability report |
| `/onboard-developer` | Interactive new developer setup checklist |
| `/incident-response` | AI-guided incident triage, mitigation, and post-mortem |

---

## Platform context pointer

This file is the platform context root. Service repos reference it via their `## Platform Context` section.

**Platform-docs path:** _(absolute path to this directory — fill in after cloning)_

---

## Auto-loaded context

@.claude/agent-context.md

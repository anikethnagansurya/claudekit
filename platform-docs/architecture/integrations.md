# External Integrations

> Third-party systems, external APIs, and shared infrastructure that services integrate with. Skills read this when generating auth flows, error handling, or external call patterns.

---

## Auth / identity provider

| Field | Value |
|-------|-------|
| Provider | _fill in_ |
| Token format | _fill in_ |
| Token location | _fill in_ |
| Refresh pattern | _fill in_ |
| Config location | _fill in (e.g. appsettings.json § Auth, env var)_ |

---

## External services

_One entry per third-party system._

### [Integration Name]

**Purpose:** _What does this integration do for the platform?_  
**Type:** `REST API` / `SOAP` / `SDK` / `webhook` / `SFTP`  
**Auth method:** _API key / OAuth / mTLS / etc._  
**Rate limits:** _If known_  
**Failure behaviour:** _Retry? Circuit breaker? Dead-letter?_  
**Config location:** _Where credentials and endpoints are stored_  
**Used by services:** [ServiceA, ServiceB]

---

## Email / notification provider

| Field | Value |
|-------|-------|
| Provider | |
| Protocol | _SMTP / HTTP API_ |
| Used for | _transactional / notifications / alerts_ |
| Config location | |

---

## Object storage / blob store

| Field | Value |
|-------|-------|
| Provider | |
| Bucket / container naming convention | |
| Access pattern | _pre-signed URLs / SDK / proxy_ |
| Used by services | |

---

## Observability stack

| Concern | Tool | Notes |
|---------|------|-------|
| Structured logging | _fill in_ | |
| Metrics | _fill in_ | |
| Distributed tracing | _fill in_ | |
| Alerting | _fill in_ | |
| Log aggregation | _fill in_ | |

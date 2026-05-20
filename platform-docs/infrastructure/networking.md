# Networking

> Service addressing, reverse proxy configuration, and auth flow. Skills read this when generating HTTP clients, reviewing CORS config, or checking service-to-service communication.

---

## Service addressing

| Environment | Pattern | Example |
|-------------|---------|---------|
| local | `localhost:{port}` | `http://localhost:5001` |
| dev | _fill in_ | |
| staging / production | Via service discovery or DNS | _fill in_ |

---

## Service ports

| Service | HTTP port | Management port | Notes |
|---------|-----------|----------------|-------|
| | | | |

---

## Reverse proxy / API gateway

| Field | Value |
|-------|-------|
| Tool | _fill in (e.g. nginx, Traefik, API Gateway)_ |
| Routing convention | _e.g. path-based, host-based_ |
| SSL termination | _at proxy or at service?_ |
| Config location | _fill in_ |

---

## Service-to-service communication

**Internal HTTP calls:**
- Services call each other via the service registry / discovery mechanism, not hardcoded IPs
- All internal HTTP calls carry the `correlationId` header for distributed tracing
- Use a typed HTTP client with retry policy and circuit breaker
- Service URLs are injected from configuration — never hardcoded in code

**Auth on internal calls:**
- _Does service-to-service communication require auth? If so, describe the mechanism (service account token, mutual TLS, etc.)_

---

## CORS policy

| Environment | Allowed origins |
|-------------|----------------|
| local | `http://localhost:3000`, `http://localhost:5173` (dev tools) |
| dev | _fill in_ |
| staging | _fill in_ |
| production | Explicit allowlist only — no wildcard |

**Rules:**
- Never use `*` in production CORS configuration
- CORS configuration lives in code (not in reverse proxy config) so it is reviewed and version-controlled
- The `/security-review` skill checks CORS configuration

---

## Auth flow

_Describe the end-to-end authentication flow for client requests._

```
[Client]
  │  POST /auth/token  (or redirect to SSO)
  ▼
[Auth Service / IdP]
  │  Returns JWT
  ▼
[Client]
  │  Authorization: Bearer {jwt}
  ▼
[API Gateway]  ← validates JWT signature + expiry
  │  Forwards with X-User-Id, X-User-Roles headers
  ▼
[Service]  ← trusts gateway-injected headers; no raw JWT validation
```

_Replace with your actual auth flow._

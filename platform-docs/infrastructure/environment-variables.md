# Environment Variables

> All environment variables across all services. Skills read this when generating service configuration, reviewing secrets handling, or running compliance checks.

---

## Conventions

- All env vars use SCREAMING_SNAKE_CASE
- Never hardcode values — always read from environment
- Never commit `.env` files — commit only `.env.example` with placeholder values
- Secrets (passwords, API keys, tokens) come from a secret manager in production — env vars are set by the orchestrator
- Each service's `.env.example` is the source of truth for that service's required vars

---

## Platform-wide variables

_Variables that appear in every service._

| Variable | Purpose | Example value |
|----------|---------|--------------|
| `SERVICE_NAME` | Identifies the service in logs and traces | `order-service` |
| `ENVIRONMENT` | Runtime environment | `development` / `production` |
| `LOG_LEVEL` | Minimum log level | `info` |
| `CORRELATION_ID_HEADER` | HTTP header name for correlation ID | `X-Correlation-Id` |

---

## Per-service variables

_Copy this template for each service._

### [Service Name]

| Variable | Purpose | Required | Default | Secret |
|----------|---------|---------|---------|--------|
| `DATABASE_URL` | Primary DB connection string | Yes | — | Yes |
| `BROKER_URL` | Message broker connection | Yes | — | Yes |
| `PORT` | HTTP listen port | No | `8080` | No |
| `AUTH_ISSUER` | JWT issuer URL | Yes | — | No |
| `AUTH_AUDIENCE` | JWT audience | Yes | — | No |

_Add service-specific variables below._

---

## Secrets management

| Environment | How secrets are provided |
|-------------|------------------------|
| local | `.env` file (gitignored) |
| dev | _fill in (e.g. Docker secrets, Vault, cloud secret manager)_ |
| staging | _fill in_ |
| production | _fill in_ |

**Secret rotation policy:** _fill in — how often are production secrets rotated?_

---

## Adding a new variable

1. Add to this file with description, required flag, and secret flag
2. Add to service's `.env.example` with a placeholder value
3. Update `infrastructure/deployment.md` if the variable affects the deployment pipeline
4. If it's a secret: update the secret manager for each environment before deploying

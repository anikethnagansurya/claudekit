# API Conventions

> REST/gRPC conventions, error shape, versioning, and request/response standards. Skills read this when generating endpoints, reviewing PRs, or writing contract tests.

---

## Protocol

_Which protocol(s) does this platform use?_
- [ ] REST / HTTP
- [ ] gRPC
- [ ] GraphQL
- [ ] Mixed — specify which services use which

---

## URL conventions

```
/api/v{version}/{resource}            ← collection
/api/v{version}/{resource}/{id}       ← single resource
/api/v{version}/{resource}/{id}/{sub} ← sub-resource
```

**Rules:**
- Lowercase, hyphen-separated resource names: `/api/v1/order-lines` not `/api/v1/orderLines`
- Resource names are plural nouns
- Actions that don't map to CRUD: use POST with a verb noun, e.g. `/api/v1/orders/{id}/cancel`

---

## HTTP method usage

| Method | Usage | Idempotent |
|--------|-------|-----------|
| GET | Read; never has a body | Yes |
| POST | Create or trigger action | No |
| PUT | Full replacement | Yes |
| PATCH | Partial update | No |
| DELETE | Remove | Yes |

---

## Versioning strategy

_Describe how API versions are managed._

- Version in URL path: `/api/v1/`, `/api/v2/`
- Old versions supported for: _X weeks / months after deprecation notice_
- Breaking change policy: _increment major version, never remove fields from existing version_

---

## Standard error shape

All error responses use this shape. Skills enforce this when generating error handling code.

```json
{
  "type": "https://your-domain/errors/validation-failed",
  "title": "Validation Failed",
  "status": 422,
  "detail": "One or more fields failed validation.",
  "traceId": "00-abc123-def456-00",
  "errors": {
    "fieldName": ["Error message 1", "Error message 2"]
  }
}
```

_Adjust field names to match your actual error shape._

---

## Standard status codes

| Scenario | Status |
|----------|--------|
| Success (with body) | 200 |
| Created | 201 |
| Success (no body) | 204 |
| Validation failure | 422 |
| Not found | 404 |
| Unauthorised | 401 |
| Forbidden | 403 |
| Conflict (duplicate) | 409 |
| Server error | 500 |

---

## Pagination

_Describe the pagination convention used across the platform._

```json
{
  "data": [...],
  "pagination": {
    "page": 1,
    "pageSize": 20,
    "totalCount": 150,
    "totalPages": 8
  }
}
```

Query params: `?page=1&pageSize=20`

---

## Authentication

All endpoints require authentication unless explicitly marked public.

- Token location: `Authorization: Bearer {token}`
- Token format: _JWT / opaque — see `integrations.md`_
- Unauthenticated requests return `401`
- Authenticated but unauthorised requests return `403`

---

## Request validation

- Validate at the controller / handler boundary before touching domain logic
- Return `422` with the standard error shape for validation failures
- Never return raw exception messages in the error body in production

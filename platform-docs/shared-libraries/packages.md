# Shared Libraries & Internal Packages

> Internal packages and shared libraries available to all services. Skills read this when generating new services, reviewing dependencies, or running the dependency report.

---

## Internal packages

_One entry per internal package / shared library._

| Package name | Version | Purpose | Owned by |
|-------------|---------|---------|---------|
| | | | |

---

## Package detail entries

_Copy this template for each internal package._

### [package-name]

**Version:** _current version_  
**Repository:** _repo path or URL_  
**Purpose:** _What does this package provide? One sentence._  
**Used by:** [ServiceA, ServiceB]

**Key exports / APIs:**
- `ClassName` — description
- `InterfaceName` — description

**Update policy:** _How often is this updated? Who approves breaking changes?_  
**Changelog:** _Link to changelog or release notes_

---

## Third-party package standards

### Approved packages

_List third-party packages that are approved for use across all services. Skills recommend these when generating code._

| Package | Purpose | Notes |
|---------|---------|-------|
| | | |

### Restricted packages

_Packages that must not be used or require explicit approval._

| Package | Reason | Approved alternative |
|---------|--------|---------------------|
| | | |

---

## Dependency management policy

- All services pin exact versions (no range specifiers in production dependencies)
- Dependency updates run weekly via `/update-deps`
- Security vulnerabilities: patch within 7 days of disclosure for critical, 30 days for high
- New third-party packages require team review before adoption
- Internal packages follow semantic versioning — breaking changes increment major version with migration guide

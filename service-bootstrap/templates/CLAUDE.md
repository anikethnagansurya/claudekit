# [Service Name]

> **First-time setup:** Open this repo in Claude Code and run `/bootstrap-service`. It will ask for the platform-docs path once, copy all scaffolding, then scan and populate everything automatically (~8–12 min).

---

## Purpose

_populated by /bootstrap-service_

---

## Tech Stack

| Layer | Choice |
|-------|--------|
| Language | _populated by /bootstrap-service_ |
| Framework | _populated by /bootstrap-service_ |
| ORM / Data access | _populated by /bootstrap-service_ |
| Database | _populated by /bootstrap-service_ |
| Messaging | _populated by /bootstrap-service_ |
| Auth | _populated by /bootstrap-service_ |
| Logging | _populated by /bootstrap-service_ |
| Test framework | _populated by /bootstrap-service_ |
| Hosting | _populated by /bootstrap-service_ |

---

## Architecture Overview

_populated by /bootstrap-service_

```
<!-- ASCII data-flow diagram added by /bootstrap-service -->
```

---

## Folder Structure

```
<!-- Annotated tree added by /bootstrap-service -->
```

---

## Project Facts

_populated by /bootstrap-service_ — one line per fact

- **Entry point:** _populated_
- **Test runner command:** _populated_
- **Build command:** _populated_
- **Migration command:** _populated_
- **Compliance regimes:** _populated_

---

## [Language] Conventions

_populated by /bootstrap-service_

---

## Domain Rules (Do Not Change)

_populated by /bootstrap-service_

---

## Key Files Quick Reference

| File | Role |
|------|------|
| _populated by /bootstrap-service_ | |

---

## Messaging Bindings

_populated by /bootstrap-service — omit section if no messaging_

---

## API Endpoints

_populated by /bootstrap-service — omit section if no HTTP API_

---

## External Dependencies

| System | Purpose | Config location |
|--------|---------|-----------------|
| _populated by /bootstrap-service_ | | |

---

## Environment Variables

| Key | Purpose | Example |
|-----|---------|---------|
| _populated by /bootstrap-service_ | | |

---

## Platform Context

Platform docs: _fill in absolute path to platform-docs after bootstrap_

---

## Slash Commands Available

### Setup
```
/bootstrap-service      ← Re-analyse codebase → refresh CLAUDE.md + context files
/customize-setup      ← Re-run skill alignment + regenerate dynamic skills
```

### Development
```
/dev                  ← Senior developer menu: implement / debug / test / review / PR
/implement            ← Story-driven: ACs → propose → test-first → checklist → commit
/fix-bug              ← Reproduce → root cause → minimal fix → regression test
/optimize-performance ← Measure-first performance analysis and fixes
/update-deps          ← Audit and upgrade dependencies
```

### Quality & delivery
```
/review-pr            ← Fetch PR → full checklist → post comments
/security-review      ← OWASP Top 10 + framework-specific security audit
/compliance-check     ← GDPR / SOC2 / policy gap analysis
/api-contract-check   ← Breaking change detection vs last tag
/tech-debt-report     ← Debt catalogue by impact × effort
/create-pr            ← Draft and create GitHub PR
/generate-changelog   ← CHANGELOG.md from conventional commits
/rollback-plan        ← Step-by-step rollback + verification checklist
/log-lesson           ← Capture session corrections → lessons.md
```

### Personas
```
/agent-developer      ← Senior developer pair-programming persona
/agent-architect      ← Senior architect — Clean Architecture, CQRS, ADRs
/agent-reviewer       ← Adversarial code reviewer
/agent-security       ← Security engineer — threat modelling, incident response
```

---

## Dispatch

| Task | Invoke |
|------|--------|
| After writing code | `@code-reviewer` |
| Pre-merge gate | `@pr-reviewer` |
| Write tests | `@test-writer` |
| Generate docs | `@doc-generator` |
| Schema migration | `@migration-writer` |
| Refactoring | `@refactoring-agent` |
| Capture learnings | `@lesson-curator` |
| Compliance review | `@compliance-reviewer` |
| Performance deep-dive | `@performance-analyst` |
| API contract review | `@api-contract-reviewer` |
| Cross-service design | `@architecture-reviewer` |

---

## Auto-loaded context

@.claude/context/architecture.md
@.claude/context/tech-stack.md
@.claude/context/coding-standards.md

# Incident Runbook

> AI-assisted incident response workflow. The `/incident-response` command reads this file and walks through each phase interactively.

---

## Severity levels

| Severity | Criteria | Response time | Escalation |
|----------|----------|--------------|-----------|
| P1 — Critical | Production down, data loss, security breach | Immediate | On-call lead + CTO |
| P2 — High | Major feature broken, significant user impact | 30 minutes | On-call lead |
| P3 — Medium | Degraded performance, partial feature failure | 2 hours | Team |
| P4 — Low | Minor issue, workaround available | Next business day | Team |

---

## Phase 1 — Triage (first 5 minutes)

1. **Acknowledge the alert** — stop it paging others
2. **Assess severity** — use the table above to classify
3. **Notify the team** — post in `[incident Slack channel]`: severity, what's affected, who is on it
4. **Start a timeline** — note the time you took ownership
5. **Check dashboards** — health endpoints, error rate, latency (see `infrastructure/networking.md` for URLs)

---

## Phase 2 — Diagnosis

Work through these in order. Ask `/incident-response` to help analyse logs or error patterns.

1. **Check health endpoints** — which services are unhealthy?
2. **Check structured logs** — filter by error level + time window
3. **Check deployment history** — was anything deployed in the last 2 hours?
4. **Check infrastructure** — DB connections, broker lag, memory/CPU
5. **Identify blast radius** — which users / services are affected?

**Useful commands:**
```bash
# Check service health
curl http://[service]/health/ready

# Tail structured logs (adapt to your logging tool)
[log query command]
```

---

## Phase 3 — Mitigation

Choose the fastest path to restore service:

| Option | When to use |
|--------|-------------|
| Rollback deployment | Issue introduced by recent deploy |
| Feature flag off | Issue isolated to a flagged feature |
| Scale up | Issue caused by load spike |
| Restart service | Memory leak or deadlock |
| Drain queue | Bad messages causing consumer crash |

Run `/rollback-plan` for step-by-step rollback instructions for the affected service.

---

## Phase 4 — Resolution

1. Confirm service health via health endpoints
2. Confirm key business metrics are normal
3. Post resolution notice in incident channel with timeline
4. Update the incident log with root cause (preliminary)

---

## Phase 5 — Post-mortem (within 48 hours)

**Template:**

```
## Incident: [title]
**Date:** 
**Severity:** 
**Duration:** 

### Timeline
- HH:MM — first alert
- HH:MM — ...
- HH:MM — resolved

### Root cause
[One paragraph explaining what actually caused the incident]

### Contributing factors
- 

### Impact
- Users affected:
- Data impact:
- Revenue impact (if applicable):

### What we did well
- 

### Action items
| Action | Owner | Due |
|--------|-------|-----|
| | | |
```

---

## Contacts

| Role | Name / Team | Contact |
|------|------------|---------|
| On-call primary | _fill in_ | _fill in_ |
| On-call secondary | _fill in_ | _fill in_ |
| Platform lead | _fill in_ | _fill in_ |
| Security | _fill in_ | _fill in_ |

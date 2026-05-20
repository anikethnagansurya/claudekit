# Release Process

> How releases are cut, validated, and deployed. The `/generate-changelog` skill and `/rollback-plan` skill read this.

---

## Release types

| Type | When | Process |
|------|------|---------|
| Regular | Scheduled cadence | Full release flow |
| Hotfix | Critical prod issue | Fast-track: fix → staging validation → prod |
| Rollback | Post-deployment failure | `/rollback-plan` + ops approval |

---

## Regular release flow

1. **Feature freeze** — no new features merged after this point; only fixes
2. **Cut release branch** from main: `release/v{version}`
3. **Run `/generate-changelog`** in each changed service repo to generate CHANGELOG entries
4. **Deploy to staging** — automated via CI on release branch push
5. **Staging validation** — team validates the release checklist (see below)
6. **Tag and deploy to production** — ops team applies the tag
7. **Post-deployment check** — confirm health endpoints and key metrics for 30 minutes
8. **Merge release branch back to main** — close the loop
9. **Delete release branch**

---

## Staging validation checklist

- [ ] All services pass health checks (`/health/live`, `/health/ready`)
- [ ] Smoke tests pass (critical user journeys)
- [ ] No new errors in structured logs
- [ ] Database migrations applied successfully
- [ ] Key business metrics appear normal (order volume, error rate, latency)
- [ ] Outbox relay is processing (no backlog growing)

---

## Hotfix flow

1. Branch from the production tag: `hotfix/{description}`
2. Apply fix with a test
3. Deploy to staging — abbreviated validation (smoke tests + health checks)
4. Deploy to production
5. Cherry-pick the fix back to main
6. Tag with a patch version increment

---

## Versioning

Follows Semantic Versioning: `MAJOR.MINOR.PATCH`

| Change type | Version increment |
|-------------|------------------|
| Breaking API change | MAJOR |
| New feature, backward compatible | MINOR |
| Bug fix or hotfix | PATCH |

---

## Rollback

If a deployment causes a production incident:

1. Run `/rollback-plan` in the affected service repo to get step-by-step instructions
2. The rollback plan includes: which version to roll back to, migration reversal steps, and verification checklist
3. Ops team approves and executes the rollback
4. Post-mortem within 48 hours — see `workflows/incident-runbook.md`

# platform-docs

Shared platform context repository. Fill this in once during team onboarding. Every Claude session and every skill reads from it at execution time — update a convention here and it takes effect across all services immediately.

---

## Setup

### Windows users — run once before opening in Claude Code

```powershell
.\setup-windows.ps1
```

This patches the session hook paths in `.claude/settings.local.json` from `.sh` to `.ps1`. Run it once after cloning.

---

## How to fill this in

### Option A — Guided wizard (recommended)

Open this folder in Claude Code and run:

```
/init-platform-docs
```

Claude asks questions across 6 sections, presents numbered options for every technology choice, and writes your answers directly into the template files. Takes about 10–15 minutes. Anything not answered stays as a `_fill in_` placeholder for manual follow-up.

### Option B — Manual

Work through the folders in this order:

1. **`architecture/`** — Start with `system-overview.md` and `services-catalog.md`. These drive the most decisions.
2. **`messaging/`** — Fill in after architecture is stable. Critical for services that publish or consume events.
3. **`patterns/`** — Review and customise. Most templates are 80% complete — fill in the technology choices and adjust the rules to match your team's standards.
4. **`shared-libraries/`** — Add your internal packages to `packages.md`.
5. **`infrastructure/`** — Fill in with your actual environments, ports, and deployment approach.
6. **`workflows/`** — Review `git-and-pr.md` first. Most teams use these conventions as-is.
7. **`CLAUDE.md`** — Fill in the platform name, description, and Critical Rules. Update the absolute path in `## Platform Context`.

---

## After filling in

1. Commit everything to your platform-docs repository
2. Open this folder in Claude Code
3. Run `/onboard-developer` for new team members
4. For each service repo: open it in Claude Code and run `/bootstrap-service`

---

## Keeping it current

| When | Action |
|------|--------|
| New service added | Add entry to `architecture/services-catalog.md` |
| Coding convention changed | Update `patterns/coding-standards.md`; services pick it up on next `/review-pr` or `/security-review` |
| New internal package | Add to `shared-libraries/packages.md` |
| Architecture decision made | Run `/generate-adr` |
| Platform-wide rule changed | Update `CLAUDE.md § Critical Rules`; it loads into every new session immediately |

---

## Folder reference

| Folder | Purpose | Fill when |
|--------|---------|-----------|
| `architecture/` | System topology, service catalog, entity model | Onboarding |
| `messaging/` | Broker setup, message contracts | Before first messaging service |
| `patterns/` | Coding, API, data access, testing conventions | Onboarding |
| `shared-libraries/` | Internal package registry | Onboarding + as packages are added |
| `infrastructure/` | Environments, deployment, env vars, networking | Onboarding |
| `workflows/` | Git, releases, incidents, Claude setup | Onboarding |
| `.claude/commands/` | 11 platform commands | Pre-configured — ready to use |
| `.claude/agents/` | Platform architect agent | Pre-configured — ready to use |
| `architecture/adr/` | Architecture Decision Records | Output of `/generate-adr` |
| `specs/` | PRDs and post-mortems | Output of `/generate-prd` and `/incident-response` |

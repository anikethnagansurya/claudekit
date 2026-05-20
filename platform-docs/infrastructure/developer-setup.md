# Developer Setup

> First-time local setup guide for new team members. The `/onboard-developer` command walks through this checklist interactively.

---

## Prerequisites

Install these before cloning any service repos.

| Tool | Version | Install |
|------|---------|---------|
| Runtime / SDK | _fill in_ | _link or command_ |
| Docker Desktop | Latest stable | https://docker.com |
| Git | ≥ 2.40 | OS package manager |
| IDE | _fill in_ | _link_ |
| Claude Code | Latest | `npm install -g @anthropic/claude-code` |
| _Other tools_ | | |

---

## Repository access

1. Request access to the team's GitHub / GitLab organisation: _[link or contact]_
2. Configure SSH key or personal access token: _[link to instructions]_
3. Clone the platform-docs repo first:
   ```bash
   git clone [platform-docs-repo-url]
   ```

---

## Local environment setup

1. Copy `.env.example` to `.env` in each service repo:
   ```bash
   cp .env.example .env
   ```
2. Fill in the values — see `infrastructure/environment-variables.md` for descriptions
3. Start local infrastructure:
   ```bash
   docker compose up -d
   ```
4. Run database migrations:
   ```bash
   [migration command — fill in]
   ```
5. Start the service:
   ```bash
   [start command — fill in]
   ```
6. Verify: hit `http://localhost:[PORT]/health/live` → expect `200`

---

## Claude Code setup

1. Open `platform-docs/` in Claude Code
2. Run `/onboard-developer` — Claude walks you through any remaining setup
3. For each service you work on:
   - Open the service repo in Claude Code
   - Run `/bootstrap-service` — it asks for the platform-docs path once on first run, then handles everything automatically

---

## IDE configuration

_Fill in IDE-specific setup steps._

| Setting | Value |
|---------|-------|
| Code formatter | _fill in_ |
| Linting | _fill in_ |
| EditorConfig | `.editorconfig` in each repo root |
| Recommended extensions | _fill in_ |

---

## First day checklist

- [ ] Prerequisites installed
- [ ] Repo access confirmed
- [ ] `platform-docs/` cloned and reviewed
- [ ] At least one service running locally
- [ ] Claude Code set up with `/bootstrap-service` run on your primary service
- [ ] Met the team: _[Slack channel / meeting link]_
- [ ] Read `workflows/git-and-pr.md`
- [ ] Read `patterns/coding-standards.md`

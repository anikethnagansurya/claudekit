# Contributing to claudekit

Thanks for your interest. This project is a set of markdown files — skills, agents, commands, and templates — so contributions don't require any build tooling.

---

## What's most useful

### Stack-specific examples

The `platform-docs/` templates are intentionally generic. Real examples help teams see how to fill them in. Good contributions:

- A worked example `platform-docs/` for a specific stack (e.g. Django + PostgreSQL + Celery)
- Dynamic skill examples for common patterns: `/add-django-view`, `/add-spring-endpoint`, `/add-go-handler`
- Stack-specific entries in `patterns/coding-standards.md` and `patterns/testing-conventions.md`

### New base skills or agents

Skills live in `service-bootstrap/templates/.claude/skills/`. Agents live in `service-bootstrap/templates/.claude/agents/`.

A skill is a single `SKILL.md` file. Keep it:
- **Stack-agnostic** — no hardcoded framework names; use placeholders like "your ORM", "your test framework"
- **Workflow-driven** — ordered steps with clear decision points
- **Approval-gated** — any skill that writes files must present a WAIT gate before writing

### Improvements to `/init-platform-docs`

The wizard in `platform-docs/.claude/commands/init-platform-docs.md` currently covers 6 sections. Good improvements:
- Additional technology choices in the numbered menus
- Better "Other" handling
- More complete writing-phase mappings

### Bug reports

Open an issue with:
- Which phase failed (for bootstrap issues)
- Which skill or agent was running
- The error or unexpected output

---

## Making a change

1. Fork the repo
2. Make your change directly in the markdown files
3. Test by running the affected skill or command in a real Claude Code session
4. Open a PR with a short description of what changed and why

No CI required — changes are validated by running them.

---

## Style rules

- **No hardcoded stack names** in skills or agents (see Critical Rule 8 in `platform-docs/CLAUDE.md`)
- **Approval gates** on any skill step that writes files — present proposed changes and stop; require the full payload on resume
- **One question at a time** in any wizard-style command
- **Short steps** — each numbered step in a skill should do one thing
- Keep skill and agent files self-contained — a developer should be able to read the file and understand exactly what Claude will do

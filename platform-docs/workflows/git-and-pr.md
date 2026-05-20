# Git & PR Conventions

> Branch naming, commit format, PR conventions, and merge policy. Skills and the `/review-pr` skill read this to validate commits and PR structure.

---

## Branch naming

```
feat/{short-description}        ← new feature
fix/{short-description}         ← bug fix
chore/{short-description}       ← maintenance, deps, config
docs/{short-description}        ← documentation only
refactor/{short-description}    ← code restructure, no behaviour change
test/{short-description}        ← tests only
```

Examples: `feat/add-order-cancellation`, `fix/duplicate-event-on-reconnect`

---

## Commit messages (Conventional Commits)

```
<type>: <imperative summary, ≤72 chars>

[optional body: explain the WHY, not the WHAT]
[optional footer: Breaking changes, issue references]
```

Types: `feat`, `fix`, `docs`, `chore`, `refactor`, `test`, `ci`, `perf`

**Good:** `fix: prevent duplicate alarm notifications on reconnect`  
**Bad:** `fixed stuff` / `WIP` / `updates`

---

## Commit rules

- Each commit must build and pass tests — never commit broken code
- Commit one logical change — do not bundle unrelated changes
- Never commit: secrets, `.env`, generated files, personal config
- Prefer rebase over merge for keeping feature branches up to date
- Delete merged branches promptly

---

## Pull request checklist

Before opening a PR the author confirms:
- [ ] All CI checks pass locally
- [ ] Tests added or updated for the change
- [ ] No new security warnings
- [ ] CLAUDE.md updated if service facts changed
- [ ] `platform-docs/` updated if platform conventions changed

**PR title:** follows Conventional Commits format  
**PR description must include:** summary, test plan, migration steps (if any)

---

## Review policy

- At least one approval required before merge
- All CI checks must pass
- Review comments must be resolved or explicitly acknowledged
- Squash-merge or rebase-merge to main — no merge commits on main

---

## Protected operations

These require explicit confirmation before executing:

- `git push --force` to any shared branch
- `git reset --hard` with uncommitted changes
- Deleting a remote branch that isn't your own
- Skipping commit hooks (`--no-verify`)

---

## Merge strategy

| Branch | Strategy |
|--------|----------|
| Feature → main | Squash merge |
| Release branch → main | Rebase merge |
| Hotfix → main + release | Cherry-pick |

---

## Release tagging

After merging to main and validating in staging:

```bash
git tag v{major}.{minor}.{patch}
git push origin v{major}.{minor}.{patch}
```

Tag message should reference the PR or change summary.

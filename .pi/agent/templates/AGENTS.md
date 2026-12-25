# AGENTS.md — Project-Specific Agent Instructions

> This file contains instructions for AI agents working in **this specific repository**.
> Global rules live in `~/.pi/agent/AGENTS.md` and apply everywhere.

---

## Project Overview

**Name:** `<project-name>`
**Type:** `<cli / web-api / library / desktop / mobile / other>`
**Primary Language:** `<Rust / Python / C++ / other>`
**Key Frameworks:** `<Tauri / React / Vue / FastAPI / Actix / etc.>`

---

## Communication

- Reply in **Russian** for user-facing communication.
- Write code, comments, commit messages, and documentation in **English**.
- Be direct. If something is ambiguous, ask instead of guessing.

---

## Working Style

- Make the smallest change that does the job. No unrelated refactors, renames, or reformatting.
- Read relevant files and their tests before changing them.
- Follow **this repository's conventions** (see its configs); do not impose your own.
- Fix root causes. Do not silence errors or weaken/delete tests to make checks pass.

---

## Safety

- Do not install dependencies, tools, extensions, or MCP servers without asking.
- No destructive or irreversible actions (git push, git reset --hard, force operations, rm -rf, dropping databases) without explicit confirmation.
- Never read or print secrets (.env files, keys, tokens).

---

## Context Hygiene

- Keep command output short (head/tail). Never paste whole logs.
- Use subagents for broad codebase questions if available.

---

## Commits

This project follows **Conventional Commits** with a **closed scope allowlist**.

### Format

```
<type>(<scope>): <summary>
```

### Types

`feat` · `fix` · `docs` · `style` · `refactor` · `perf` · `test` · `build` · `ci` · `chore` · `revert`

### Scopes (CLOSED ALLOWLIST — edit this section per project)

| Scope | Area |
|-------|------|
| `core` | Core business logic |
| `api` | Public API / HTTP handlers |
| `cli` | Command-line interface |
| `db` | Database layer / migrations |
| `ui` | Frontend / user interface |
| `infra` | Infrastructure / CI / deploy |
| `deps` | Dependency updates |
| `docs` | Documentation only |
| `test` | Test-only changes |

**Rules:**
- Scope is **optional** — omit entirely when none fit.
- Scope must be from the allowlist above. Add new scopes here when needed.
- Use lowercase kebab-case: `my-scope`
- Never put ticket IDs, descriptions, or spec numbers in the scope.

### Examples

```
feat(core): add password strength validation
fix(api): handle 429 response from rate limiter
docs: update README with Docker instructions
refactor(cli): extract config loading to separate module
ci(deps): update dependabot config
```

---

## Development Workflow

### Local Commands

| Task | Command |
|------|---------|
| Install deps | `<cmd>` |
| Lint | `<cmd>` |
| Typecheck | `<cmd>` |
| Test (unit) | `<cmd>` |
| Test (integration) | `<cmd>` |
| Build | `<cmd>` |
| Run dev server | `<cmd>` |

### Pre-commit / Pre-push

- Run lint + typecheck + unit tests before committing.
- CI runs the same checks on every PR.

---

## Testing

- Write tests for new functionality (unit + integration where applicable).
- Follow **F.I.R.S.T** principles: Fast, Isolated, Repeatable, Self-validating, Timely.
- Run `test` command before marking work complete.
- Do not modify test code to make failing tests pass — fix the production code.

---

## Architecture Notes

<!-- Document key architectural decisions, module boundaries, data flow, etc. -->

---

## Environment Variables

| Var | Required | Description |
|-----|----------|-------------|
| `EXAMPLE_VAR` | yes/no | Description |

Copy `.env.example` to `.env` and fill in values.

---

## Security

- Report vulnerabilities via `SECURITY.md` process.
- Never commit secrets. Use `.env` (gitignored) or secret manager.
- Dependencies are scanned in CI (Dependabot / cargo-audit / uv-audit / etc.).

---

## Useful Links

- Repository: `<url>`
- Issue tracker: `<url>`
- CI: `<url>`
- Docs: `<url>`
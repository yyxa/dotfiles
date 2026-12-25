# Contributing to <Project Name>

Thanks for considering a contribution! This document outlines the conventions and process for contributing to this repository.

---

## Commit Conventions

This project uses [Conventional Commits](https://www.conventionalcommits.org/). Every commit subject **must** match:

```
<type>(<scope>): <summary>
```

`<scope>` is **optional** — omit the parentheses entirely when none fit. A `commit-msg` hook enforces this on every local commit.

### Types

| Type | Purpose |
|------|---------|
| `feat` | New feature for the user |
| `fix` | Bug fix for the user |
| `docs` | Documentation only changes |
| `style` | Formatting, missing semicolons, etc. (no code change) |
| `refactor` | Code restructuring (no behavior change) |
| `perf` | Performance improvement |
| `test` | Adding or modifying tests |
| `build` | Build system or external dependencies |
| `ci` | CI configuration changes |
| `chore` | Maintenance, tooling, non-user-facing changes |
| `revert` | Reverts a previous commit |

### Scopes — Closed Allowlist

The scope is **not free text**. It must be one of the values below, or omitted. This prevents the scope field from drifting into synonyms and prose.

#### Feature Scopes (from specs)

| Spec / Feature | Scope |
|----------------|-------|
| `<Feature 1>` | `<scope-1>` |
| `<Feature 2>` | `<scope-2>` |

#### Code-Area Scopes (cross-feature / internal)

| Scope | Area |
|-------|------|
| `core` | Core business logic |
| `api` | Public API / HTTP handlers |
| `cli` | Command-line interface |
| `db` | Database layer / migrations |
| `ui` | Frontend / user interface |
| `infra` | Infrastructure / CI / deploy |
| `deps` | Dependency updates |

### Choosing a Scope

1. **Product feature change** (often spans multiple code areas) → use the **feature scope**.
2. **Cross-feature / internal / tooling change** with a clear home → use the **code-area scope**.
3. **No clear home** (wide refactor, fix touching several areas equally) → **omit the scope**: `fix: refresh the entry list on app-unlock`.

Prefer splitting a cross-area change into focused commits when each stands on its own. When you can't split, pick the area that dominates; when nothing dominates, omit.

### Rules

- Scope matches `[a-z0-9-]+` — lowercase, kebab-case. No spaces, slashes, capitals, sentences, or enum values.
- Never put the change description, ticket/req ID, RFC/spec number, or phase in the scope — that belongs in the subject or body.
- Empty scope is always valid.
- To register a **new feature scope**, add it to the table above — the commit-msg hook reads it live.

### Examples

```
feat(auth): add OAuth2 login flow
feat(core): add password strength validation
fix(api): handle 429 response from rate limiter
docs: update README with Docker instructions
refactor(cli): extract config loading to separate module
ci(deps): update dependabot config
```

---

## Pull Request Process

1. **Branch** from `main` with a descriptive name: `feat/<scope>-short-description`
2. **Develop** in small, logical commits following the conventions above.
3. **Test locally**: run lint, typecheck, and tests (see `DEVELOPMENT.md`).
4. **Open PR** against `main`. Fill out the PR template.
5. **Review**: At least one maintainer approval required.
6. **Merge**: Squash and merge (default) or rebase and merge for clean history.

### PR Requirements

- [ ] All CI checks pass (lint, typecheck, tests)
- [ ] Commit messages follow Conventional Commits
- [ ] Scope is from the allowlist (or omitted)
- [ ] Changes are focused — one logical change per PR
- [ ] Documentation updated if user-facing behavior changes
- [ ] Tests added/updated for new functionality
- [ ] CHANGELOG.md updated (for `feat`, `fix`, `perf`, `revert`)

---

## Issue Reporting

Use the GitHub issue templates:
- **Bug Report** — for reproducible bugs
- **Feature Request** — for new functionality

Before opening an issue, search existing issues to avoid duplicates.

---

## Code Style

- Follow the language-specific formatter (rustfmt, prettier, ruff, gofmt).
- Run the linter before committing.
- No unused imports, dead code, or commented-out code blocks.

---

## Security

Report security vulnerabilities via the process in `SECURITY.md`. Do not open public issues for security problems.

---

## License

By contributing, you agree that your contributions will be licensed under the project's license (see `LICENSE`).
# Project Setup Guide for AI Agents

This guide defines how to set up a new project repository from scratch, or how to enhance an already-configured project with missing pieces. Use the templates in `templates/` alongside this document.

---

## How to Proceed

| Scenario | Action |
|----------|--------|
| **Project missing standard config** (no AGENTS.md, CONTRIBUTING.md, CI, etc.) | Run full setup: create all files, add CI, docs |
| **Project partially configured** | Run full setup; skip files that already exist and are correct |
| **Project messy / inconsistent** | Run full setup in a new branch; migrate gradually |

**Note:** Setup is atomic — there's no intermediate "minimum" vs "full" state. Either the project has the standard files or it doesn't. The agent runs the full setup and skips what already exists.

---

## Audit Checklist

Run this to understand what's already present:

```bash
# Quick audit script — run in project root
ls -la
cat AGENTS.md 2>/dev/null || echo "MISSING: AGENTS.md"
cat CONTRIBUTING.md 2>/dev/null || echo "MISSING: CONTRIBUTING.md"
cat DEVELOPMENT.md 2>/dev/null || echo "MISSING: DEVELOPMENT.md"
cat SECURITY.md 2>/dev/null || echo "MISSING: SECURITY.md"
cat CHANGELOG.md 2>/dev/null || echo "MISSING: CHANGELOG.md"
cat .github/CODEOWNERS 2>/dev/null || echo "MISSING: CODEOWNERS"
cat .github/workflows/*.yml 2>/dev/null || echo "MISSING: GitHub CI workflows"
cat .forgejo/workflows/*.yml 2>/dev/null || echo "MISSING: Forgejo CI workflows"
cat .gitignore 2>/dev/null || echo "MISSING: .gitignore"
```

---

## Standard Repository Structure

```
<project-root>/
├── .github/
│   └── workflows/
│       ├── ci.yml              # lint, typecheck, test
│       ├── release.yml         # optional: automated releases
│       └── dependabot.yml      # optional: dependency updates (GitHub only)
├── .forgejo/
│   └── workflows/
│       └── ci.yml              # lint, typecheck, test (Forgejo runner)
├── docs/
│   ├── adr/                    # Architecture Decision Records
│   │   └── 0001-template.md
└── scripts/                    # utility scripts (optional)
├── tests/                      # integration/e2e tests (optional)
├── AGENTS.md                   # root agent instructions
├── CONTRIBUTING.md
├── DEVELOPMENT.md
├── SECURITY.md
├── CHANGELOG.md
├── LICENSE
├── README.md
├── .gitignore
├── .env.example                # if env vars needed
└── <language-specific configs>
    # pyproject.toml (uv) / Cargo.toml (cargo) / xmake.lua / etc.
```

---

## Language-Specific Configs

| Language | Config Files | Lint/Format | Test |
|----------|--------------|-------------|------|
| **Rust** | `Cargo.toml`, `rustfmt.toml`, `clippy.toml` | `cargo fmt --check`, `cargo clippy` | `cargo test` |
| **Python** | `pyproject.toml` + `uv.lock`, `ruff`, `mypy` | `ruff check`, `mypy` | `pytest` |
| **C++** | `xmake.lua`, `.clang-format`, `.clang-tidy` | `clang-format -n`, `clang-tidy` | `xmake run tests` |
| **Nix** | `flake.nix`, `flake.lock` | `nix flake check` | N/A |

---

## Setup Procedures

### 1. Full Setup (project missing standard config)

```bash
# 1. Create .gitignore (agent fills based on project language, no template needed)
touch .gitignore
# Agent adds appropriate ignores for the chosen language stack

# 2. Add AGENTS.md (project-specific)
cp templates/AGENTS.md AGENTS.md

# 3. Add CONTRIBUTING.md
cp templates/CONTRIBUTING.md .

# 4. Add DEVELOPMENT.md
cp templates/DEVELOPMENT.md .

# 5. Add SECURITY.md
cp templates/SECURITY.md .

# 6. Add CHANGELOG.md
cp templates/CHANGELOG.md .

# 7. Add CI workflow (GitHub or Forgejo)
# GitHub:
mkdir -p .github/workflows
cp templates/github/workflows/ci.yml .github/workflows/
# Forgejo:
mkdir -p .forgejo/workflows
cp templates/forgejo/workflows/ci.yml .forgejo/workflows/

# 8. Add CODEOWNERS
cp templates/github/CODEOWNERS .github/

# 9. Add issue/PR templates
mkdir -p .github/ISSUE_TEMPLATE
cp templates/github/ISSUE_TEMPLATE/*.md .github/ISSUE_TEMPLATE/
cp templates/github/PULL_REQUEST_TEMPLATE.md .github/

# 10. Add docs/adr
mkdir -p docs/adr
cp templates/docs/adr/0001-template.md docs/adr/

# 13. Add language-specific config
# Rust: cp templates/rust/configs.md .
# Python: cp templates/python/configs.md .
# C++: cp templates/cpp/config.md .

# 14. Install mise task runner
# mise is installed via CLI, not by copying a config file:
mise install
# Configure tasks in .mise/config.toml (create manually based on project)
```

### 2. Enhancing Existing Project

```bash
# Run audit checklist first (see above)
# Skip files that already exist and are correct
# Add all missing files in one logical commit group
```

---

## Template Reference

All templates live in `~/.pi/agent/templates/`:

| Template | Purpose |
|----------|---------|
| `AGENTS.md` | Project-specific agent instructions |
| `CONTRIBUTING.md` | Commit conventions, PR process, scope allowlist |
| `DEVELOPMENT.md` | Local dev setup, commands, troubleshooting |
| `SECURITY.md` | Vulnerability reporting, security policy |
| `CHANGELOG.md` | Release history format (Keep a Changelog) |
| `README.md` | Project overview, quick start, links |

| `github/workflows/ci.yml` | CI: lint, test (via mise) |
| `github/workflows/release.yml` | Automated release (optional) |
| `github/workflows/dependabot.yml` | Dependency updates (optional) |
| `github/CODEOWNERS` | Review routing |
| `github/ISSUE_TEMPLATE/bug_report.md` | Bug report template |
| `github/ISSUE_TEMPLATE/feature_request.md` | Feature request template |
| `github/PULL_REQUEST_TEMPLATE.md` | PR checklist |
| `docs/adr/0001-template.md` | ADR template |
| `rust/` | Rust-specific configs |
| `python/` | Python-specific configs |
| `cpp/` | C++ / xmake-specific configs |

---

## Agent Behavior: Detecting Project State

When an agent starts in a project:

1. **Read `AGENTS.md`** (root) — source of truth for this repo
2. **Run audit checklist** — understand what's configured
3. **Read language config** — `Cargo.toml` / `pyproject.toml` / `xmake.lua` / etc.
4. **Propose missing pieces** — run full setup, skipping what already exists

**Do not** assume a project needs full setup without auditing first.

---

## Adding Templates to a Project

To add a template file to the current project:

```bash
# Example: add Python pyproject.toml
cp ~/.pi/agent/templates/python/configs.md .

# Example: add CI workflow (GitHub or Forgejo)
# GitHub:
cp ~/.pi/agent/templates/github/workflows/ci.yml .github/workflows/
# Forgejo:
cp ~/.pi/agent/templates/forgejo/workflows/ci.yml .forgejo/workflows/
```

Or use the `setup-project` skill (if available) which automates this.

---

## Maintaining Templates

Templates in `~/.pi/agent/templates/` are the **source of truth**. When you improve a template:

1. Update the template in `~/.pi/agent/templates/`
2. Optionally propagate to existing projects (manually or via script)
3. Document changes in `~/.pi/agent/CHANGELOG.md` (template changelog)

---

## References

- [Conventional Commits](https://www.conventionalcommits.org/)
- [Keep a Changelog](https://keepachangelog.com/)
- [ADR format](https://adr.github.io/)
- [GitHub CODEOWNERS](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners)
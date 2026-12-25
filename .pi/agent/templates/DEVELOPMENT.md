# Development Guide

## Tech Stack

| Layer | Technology |
|-------|------------|
| Language | `<Rust / Python / C++>` |
| Framework | `<Tauri / React / Vue / FastAPI / Actix / etc.>` |
| Build Tool | `<Cargo / uv / xmake>` |
| Test Framework | `<cargo test / pytest / xmake run tests>` |

---

## Prerequisites

- `<Language> <version>+`
- `<Package manager> <version>+`
- `<Other tools>`

### Recommended: Nix / Dev Containers

This project provides a reproducible dev environment via:

- **Nix**: `flake.nix` + `direnv` (run `direnv allow`)
- **Dev Container**: `.devcontainer/` (open in VS Code / Cursor)

Using these ensures consistent tooling across all contributors.

---

## Quick Start

```bash
# 1. Clone
git clone <repo-url>
cd <project-name>

# 2. Enter dev shell (Nix)
direnv allow
# OR open in Dev Container

# 3. Install dependencies
<install-command>
# e.g., cargo build / uv sync / xmake build

# 4. Verify setup
<lint-command>
<test-command>
```

---

## Common Commands

| Task | Command |
|------|---------|
| Install deps | `<cmd>` |
| Format code | `<cmd>` |
| Check format | `<cmd>` |
| Lint | `<cmd>` |
| Typecheck | `<cmd>` |
| Unit tests | `<cmd>` |
| Integration tests | `<cmd>` |
| All tests | `<cmd>` |
| Build | `<cmd>` |
| Run dev server | `<cmd>` |
| Run CLI | `<cmd>` |

### Using Task Runner

This project uses `mise` for common tasks (run `mise --help` or `mise task list` to see available tasks):

```bash
# List available tasks
<task-runner> --list

# Run specific task
<task-runner> <task-name>
```

---

## Project Structure

```
<project-root>/
├── src/              # Source code
├── tests/            # Integration / e2e tests
├── docs/             # Documentation
├── scripts/          # Utility scripts
├── .github/          # GitHub workflows, templates
├── .pi/              # Agent config
└── <lang-specific>   # Cargo.toml, pyproject.toml, xmake.lua, etc.
```

---

## Environment Variables

Copy `.env.example` to `.env` and fill in:

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `EXAMPLE_VAR` | yes | — | Description |

---

## Database / Migrations (if applicable)

```bash
# Run migrations
<cmd>

# Create new migration
<cmd>

# Reset database (dev only)
<cmd>
```

---

## Debugging

### VS Code / Cursor

Launch configurations in `.vscode/launch.json`:
- `<config-name>` — description

### Logging

Set log level:
```bash
export RUST_LOG=debug  # Rust
export DEBUG=*         # debugging tool
```

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `<common issue>` | `<fix>` |
| `<common issue>` | `<fix>` |

---

## Useful Resources

- <link to relevant docs>
- <link to API reference>
- <link to architecture docs>
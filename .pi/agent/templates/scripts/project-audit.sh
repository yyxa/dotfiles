#!/usr/bin/env bash
# project-audit.sh — Quick audit of project config completeness
# Usage: ./scripts/project-audit.sh [project-dir]
set -euo pipefail

PROJECT_DIR="${1:-.}"
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m'

PASS() { echo -e "${GREEN}✓${NC}  $1"; }
WARN() { echo -e "${YELLOW}!${NC}  $1"; }
FAIL() { echo -e "${RED}✗${NC}  $1"; ERRORS+=("$1"); }

ERRORS=()
cd "$PROJECT_DIR"

echo "=== Project Audit ==="
echo ""

# Core docs
[ -f "AGENTS.md" ] || [ -f ".pi/agent/AGENTS.md" ] && PASS "AGENTS.md present" || FAIL "AGENTS.md missing"
[ -f "CONTRIBUTING.md" ] && PASS "CONTRIBUTING.md present" || WARN "CONTRIBUTING.md missing"
[ -f "DEVELOPMENT.md" ] && PASS "DEVELOPMENT.md present" || WARN "DEVELOPMENT.md missing"
[ -f "SECURITY.md" ] && PASS "SECURITY.md present" || WARN "SECURITY.md missing"
[ -f "CHANGELOG.md" ] && PASS "CHANGELOG.md present" || WARN "CHANGELOG.md missing"

# Repo hygiene
[ -f ".gitignore" ] && PASS ".gitignore present" || FAIL ".gitignore missing"

# CI
if [ -d ".github/workflows" ]; then
    [ -f ".github/workflows/ci.yml" ] && PASS "CI workflow present" || WARN "CI workflow missing (in .github/workflows/)"
else
    WARN "No .github/workflows/ directory"
fi

[ -f ".github/CODEOWNERS" ] && PASS "CODEOWNERS present" || WARN "CODEOWNERS missing"
[ -f ".github/PULL_REQUEST_TEMPLATE.md" ] && PASS "PR template present" || WARN "PR template missing"
[ -d ".github/ISSUE_TEMPLATE" ] && PASS "Issue templates present" || WARN "No ISSUE_TEMPLATE/ directory"

# Language-specific
case "$(ls Cargo.toml pyproject.toml xmake.lua 2>/dev/null | head -1)" in
    Cargo.toml)    [ -f "Cargo.toml" ] && PASS "Rust config present" || : ;;
    pyproject.toml) [ -f "pyproject.toml" ] && PASS "Python config present" || : ;;
    xmake.lua) [ -f "xmake.lua" ] && PASS "C++ config present" || : ;;
esac

# Env example
[ -f ".env.example" ] && PASS ".env.example present" || WARN ".env.example missing (if env vars used)"

echo ""
if [ ${#ERRORS[@]} -eq 0 ]; then
    echo -e "${GREEN}All critical checks passed.${NC}"
else
    echo -e "${RED}${#ERRORS[@]} critical issue(s) found:${NC}"
    for e in "${ERRORS[@]}"; do echo "  • $e"; done
fi

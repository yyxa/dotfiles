# Security Policy

## Supported Versions

| Version | Supported |
|---------|-----------|
| `<latest>` | ✅ |
| `<previous>` | ❌ |

Only the latest release receives security updates.

## Reporting a Vulnerability

**Do not open a public issue** for security vulnerabilities.

Instead, report via:

- **Email**: `<security@project.example.com>`
- **GitHub Security Advisory**: Use the "Report a vulnerability" tab on GitHub

Include:
- Description of the vulnerability
- Steps to reproduce
- Potential impact
- Suggested fix (if any)

We aim to acknowledge within **48 hours** and provide a fix timeline within **7 days**.

## Disclosure Process

1. Vulnerability reported privately
2. Maintainers validate and assess severity
3. Fix developed and tested
4. Security advisory published with release
5. Public disclosure after users have time to upgrade

## Security Best Practices

- Dependencies scanned automatically in CI (Dependabot, cargo-audit, uv-audit, etc.)
- Secrets never committed — use `.env` (gitignored) or secret manager
- Minimum privilege principle for CI/CD tokens
- Regular dependency updates via Dependabot / Renovate
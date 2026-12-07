# Vulnerable Dependencies & Supply-Chain Security Checklist

Modern web apps inherit most of their code surface from npm, PyPI, or container base images.

## 1. Lockfiles & Deterministic Installs
- Always commit lockfiles (`package-lock.json`, `pnpm-lock.yaml`, `yarn.lock`, `uv.lock`, `go.sum`).
- Use frozen/reproducible install commands in CI and Dockerfiles (`npm ci`, `pnpm install --frozen-lockfile`, `uv sync --frozen`).

## 2. Automated CVE Auditing & Patching
- Run vulnerability scanners in CI and fail builds on unmitigated **High/Critical** advisories:
  - Node: `npm audit --audit-level=high` / `pnpm audit --audit-level high`
  - Python: `pip-audit`
  - Go: `govulncheck ./...`
  - Containers/FS: `trivy fs .`
- Enable **Dependabot** or **Renovate** for automated security patch PRs and keep frameworks (Next.js, React, Express, Django) on actively patched releases.

## 3. Typosquatting & Malicious Lifecycle Scripts
- Double-check exact package names and maintainer reputation before running `npm install` or `pip install` (avoid hallucinated or lookalike names).
- In CI or untrusted repos, disable arbitrary install scripts (`npm ci --ignore-scripts` or `pnpm config set ignore-scripts true`) unless explicitly reviewed.
- Pin third-party GitHub Actions to full **40-character commit SHAs** (`uses: actions/checkout@<sha>`) rather than mutable tags (`@v4`).

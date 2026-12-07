---
name: secrets-and-supply-chain-defense
description: >-
  Audit and harden repositories and web applications against API Key / Secret
  exposure and Vulnerable Dependencies. Use when reviewing .env handling,
  frontend env prefixes (NEXT_PUBLIC_, VITE_), git history, CI secret scanning,
  or package lockfiles and third-party dependencies.
---

# Secrets & Supply-Chain Defense

Use this skill to prevent credential leaks in client bundles, logs, or git history, and to catch vulnerable or malicious third-party dependencies before deployment.

## 1. API Key & Secret Exposure Prevention
- Keep all private keys, DB URLs, webhook secrets, and third-party API keys strictly on the server—never prefix them with `NEXT_PUBLIC_`, `VITE_`, `REACT_APP_`, or `PUBLIC_`.
- Ensure `.env*` files (except `.env.example`) are in `.gitignore`, scan commits/CI with `gitleaks` or `trufflehog`, strip secrets from logs/error responses, and immediately revoke & rotate any leaked key.
- Read [Secrets Hygiene](./references/secrets-hygiene.md).

## 2. Vulnerable Dependencies & Supply-Chain Security
- Commit lockfiles (`package-lock.json`, `pnpm-lock.yaml`, `uv.lock`, `poetry.lock`), install deterministically in CI (`npm ci` / `pnpm install --frozen-lockfile`), and fail CI on high/critical CVEs (`npm audit`, `pip-audit`, `govulncheck`).
- Enable automated security PRs (Dependabot/Renovate), pin GitHub Actions to full commit SHAs, verify package spelling against typosquatting, and audit lifecycle scripts (`postinstall`).
- Read [Dependency Security](./references/dependency-security.md).

# Checker-Hate-this-shjt — Claude Code Instructions

Follow [`rules/AGENTS.md`](rules/AGENTS.md) for all web QA, code review, and defensive security hardening tasks, and see [`skills/README.md`](skills/README.md) for the full skill index.

## Invocation Model
- **User-invoked:** `/ask-checker` (skill router), `/devtools-defense-triage` (5-step audit pipeline).
- **Model-invoked:** `client-trust-hardening`, `subtle-loophole-defense`, `owasp-injection-xss-defense`, `auth-access-ddos-defense`, `secrets-and-supply-chain-defense`, `prompt-injection-defense`, `state-sync-and-edge-cases`, `ui-mobile-a11y-audit`, `evidence-driven-scope-discipline`, `qa-bug-report`.

## Maintainer Checks
Run `python3 scripts/validate.py` and `python3 scripts/sync-version.py --check` after modifying skills or manifests.

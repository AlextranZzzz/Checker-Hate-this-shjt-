# API Key & Secret Exposure Prevention Checklist

Anyone opening DevTools `Sources` / `Network` or reading public Git commits can immediately extract secrets baked into frontend code or committed `.env` files.

## 1. Frontend Bundle & Public Env Variable Hygiene
- **Rule:** Variables prefixed with `NEXT_PUBLIC_`, `VITE_`, `PUBLIC_`, or `REACT_APP_` are **inlined into public JavaScript bundles** at build time—never put private API keys, service-role keys (e.g., `SUPABASE_SERVICE_ROLE_KEY`), Stripe secret keys, or JWT secrets there.
- **Defense:** Route privileged third-party API calls through your own backend/edge proxy where the server attaches the secret key and enforces user auth + rate limits.
- For inherently public client keys (e.g., Firebase public config, Google Maps browser key, Stripe publishable key), restrict them by **HTTP Referrer / Domain allowlist** and minimal permissions in the provider dashboard.

## 2. Git, `.gitignore` & CI Secret Scanning
- Add `.env`, `.env.local`, `.env.*.local`, `*.pem`, `*.key`, and credential JSONs to `.gitignore` before the first commit.
- Provide a placeholder-only `.env.example` (`STRIPE_SECRET_KEY=sk_test_...`).
- Enable **push protection** (GitHub Secret Scanning) and run `gitleaks` / `trufflehog` in pre-commit hooks and CI.
- **If a secret is ever committed:** Deleting it in a new commit is **not enough** (git history retains it). **Revoke and rotate the key first**, then scrub history if needed.

## 3. Logs, Error Pages & URL Query Hygiene
- Never pass API keys, session tokens, or reset tokens in URL query parameters (they leak via browser history, `Referer` headers, and server access logs); use `Authorization` headers or `POST` bodies.
- Redact `Authorization`, `Cookie`, `Set-Cookie`, and `apiKey` fields from structured logs and Sentry/telemetry payloads.

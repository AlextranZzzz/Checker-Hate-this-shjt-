---
name: auth-access-ddos-defense
description: >-
  Audit and harden web applications against Brute Force / Credential Stuffing,
  IDOR / Broken Access Control, and Application-Layer DDoS / Resource
  Exhaustion. Use when building or reviewing login, OTP, password reset, API
  authorization, multi-tenant queries, rate limiters, or public endpoints.
---

# Auth, Access Control & DDoS Defense

Use this skill to prevent unauthorized account takeover, cross-tenant data access, and service degradation on public or authenticated endpoints.

## 1. Brute Force & Credential Stuffing Prevention
- Protect login, OTP verification, password reset, and invite-code endpoints with **per-IP + per-account progressive rate limiting** and exponential backoff.
- Hash passwords with **Argon2id** (or bcrypt cost >= 12), reject breached passwords, return uniform auth error messages (`"Invalid credentials"`), and pair sensitive flows with MFA / Passkeys or Turnstile bot protection.
- Read [Brute Force & Auth Defense](./references/brute-force-and-auth.md).

## 2. IDOR & Broken Access Control Prevention
- Enforce **deny-by-default** authentication middleware plus **object-level ownership checks** (`WHERE id = $resourceId AND owner_id = $sessionUserId`) on every read, update, and delete route.
- Enforce **function-level RBAC** server-side (never rely on hiding admin buttons in the UI) and derive `userId`/`tenantId` strictly from the verified session—never from request bodies or query strings.
- Read [IDOR & Access Control](./references/idor-and-access-control.md).

## 3. DDoS & Resource Exhaustion Prevention
- Put an edge WAF/CDN (e.g., Cloudflare) in front of origin servers, apply strict token-bucket rate limits on heavy routes (search, export, PDF, AI, auth), cap pagination `limit` and payload sizes, set request/DB timeouts, and guard against ReDoS and N+1 queries.
- Read [DDoS & Rate Limiting](./references/ddos-and-rate-limiting.md).

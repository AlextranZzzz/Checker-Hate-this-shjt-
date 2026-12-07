# Brute Force & Credential Stuffing Prevention Checklist

Attackers automate high-volume login, OTP, and password-reset guesses from rotating IPs or leaked credential lists.

## 1. Multi-Key Rate Limiting & Progressive Backoff
- **Trap to avoid:** Limiting by IP alone is bypassed by proxy pools; locking an account permanently by email allows attackers to DoS legitimate users.
- **Defense:**
  - Combine **per-IP**, **per-account (normalized email/username)**, and **subnet** sliding-window counters in Redis/KV.
  - Apply progressive delays or temporary challenge triggers (e.g., Cloudflare Turnstile) after 3–5 failed attempts, and require MFA or email verification on anomalous logins.
  - Strictly limit OTP/2FA attempts (e.g., max 5 tries per 6-digit code before invalidating the OTP and issuing a new one).

## 2. Password Storage & Credential Stuffing Mitigation
- Use **Argon2id** (or `bcrypt` with cost >= 12); never use MD5, SHA-1, or unsalted SHA-256.
- Check new/changed passwords against breached-password lists (e.g., k-anonymity HaveIBeenPwned API) and enforce minimum length >= 12 chars.
- Support **Passkeys (WebAuthn)** or **TOTP MFA** to stop credential stuffing even when users reuse passwords.

## 3. Prevent Account Enumeration & Token Weaknesses
- Return identical generic responses and consistent timing on login and forgot-password routes (`"If an account exists, we sent instructions"`).
- Generate password-reset and magic-link tokens using CSPRNG (`>= 32` random bytes), store **hashed** tokens (`SHA-256`) in the DB with short TTL (`15 minutes`), and invalidate after single use.
- Revoke all active refresh tokens/sessions upon password change or reset.

# Cross-Site Scripting (XSS) & CSP Defense Checklist

XSS allows attackers to execute arbitrary JavaScript in victims' browsers across Stored, Reflected, and DOM-based vectors.

## 1. Eliminate Dangerous DOM Sinks
Search the codebase for unsafe sinks and remove or guard them:
- React: `dangerouslySetInnerHTML`
- Vue: `v-html`
- Vanilla JS / DOM: `element.innerHTML`, `outerHTML`, `document.write()`, `insertAdjacentHTML()`, `eval()`, `new Function()`, `setTimeout("string")`
- **Rule:** When rich HTML is strictly required (e.g., Markdown preview), sanitize with an up-to-date allowlist sanitizer like `DOMPurify.sanitize(html)` right before rendering.

## 2. URL & Attribute Context Hardening
- Auto-escaping HTML text does **not** protect `href`, `src`, or `action` attributes from `javascript:` or `data:text/html` payloads.
- **Defense:** Validate every user-supplied URL with `new URL(input)` and allow only `https:` and `http:` (or relative `/path` starting with a single `/`, rejecting `//evil.com`).
- Never embed unescaped user data inside inline `<script>` tags or JSON-LD blocks without safe serialization (escape `<` as `\u003c`).

## 3. Cookie & Storage Protection
- Store session tokens exclusively in `HttpOnly`, `Secure`, `SameSite=Lax` (or `Strict`) cookies—never in `localStorage` where any XSS script can exfiltrate them.

## 4. Strict Content Security Policy (CSP)
Add response headers to neutralize injected scripts even if a rendering bug slips through:
- `Content-Security-Policy: default-src 'self'; script-src 'self' 'nonce-<random>'; object-src 'none'; base-uri 'self'; frame-ancestors 'none'`
- `X-Content-Type-Options: nosniff`
- Avoid `unsafe-inline`, `unsafe-eval`, and broad wildcard domains (`https://*`).

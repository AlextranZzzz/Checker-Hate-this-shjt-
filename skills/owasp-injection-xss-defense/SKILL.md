---
name: owasp-injection-xss-defense
description: >-
  Audit and harden web applications against SQL Injection (SQLi), Cross-Site
  Scripting (XSS), and File Upload vulnerabilities. Use when writing or
  reviewing database queries, HTML rendering, rich-text editors, Content
  Security Policy (CSP), or file upload endpoints.
---

# Injection, XSS & File Upload Defense

Use this skill whenever an application reads untrusted input into database queries, renders user-controlled data in the DOM, or accepts uploaded files.

## Quick Audit Checklist

1. **SQL Injection (SQLi)**
   - Verify all queries use parameterized placeholders or safe ORM bindings (`$1`, `?`, Prisma/Drizzle typed queries)—never string concatenation or template literals (`SELECT ... ${input}`).
   - Enforce strict allowlists for dynamic `ORDER BY` columns, sort directions, and table/field names.
   - Read [SQLi Prevention](./references/sqli-prevention.md).

2. **Cross-Site Scripting (XSS) & CSP**
   - Rely on framework auto-escaping; audit every `dangerouslySetInnerHTML`, `v-html`, `innerHTML`, `document.write`, and `eval`/`new Function` sink.
   - Sanitize any permitted rich HTML with a vetted sanitizer (e.g., DOMPurify) and block `javascript:` / `data:` URLs in `href`/`src`.
   - Enforce `HttpOnly` session cookies and a strict `Content-Security-Policy` (nonce-based scripts, no `unsafe-inline` / `unsafe-eval`).
   - Read [XSS & CSP Defense](./references/xss-and-csp-defense.md).

3. **File Upload Security**
   - Validate file size limits, extension allowlists, and actual **magic-byte file signatures** on the server—never trust `Content-Type` headers or filenames.
   - Store uploads with generated UUID filenames outside executable/webroot paths (preferring object storage on a separate domain) and serve with `Content-Disposition: attachment` + `X-Content-Type-Options: nosniff`.
   - Block or sanitize active document types (`.svg`, `.html`, `.xml`, `.php`, `.jsp`) that execute scripts in the browser or server.
   - Read [File Upload Hardening](./references/file-upload-hardening.md).

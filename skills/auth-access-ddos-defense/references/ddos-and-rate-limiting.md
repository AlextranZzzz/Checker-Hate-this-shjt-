# Application-Layer DDoS & Resource Exhaustion Defense

Layer-7 DDoS and asymmetric amplification attacks use cheap HTTP requests to exhaust origin CPU, DB connections, memory, or third-party API quotas.

## 1. Edge Protection & Tiered Rate Limiting
- Place an **edge CDN / WAF** (e.g., Cloudflare) in front of the origin; keep origin IP addresses private (allow origin traffic only from CDN IP ranges or mTLS).
- Apply **cost-weighted rate limiting**:
  - Strict limits on expensive endpoints (AI generation, search, export, email/SMS triggers, auth).
  - Standard limits on normal API reads.
  - Return `429 Too Many Requests` with `Retry-After` headers.

## 2. Bound Every Input Cost & Query
- **Pagination caps:** Enforce `const limit = Math.min(Math.max(Number(req.query.limit) || 20, 1), 100);` — never allow `?limit=9999999` to dump entire tables.
- **Payload & upload caps:** Reject oversized JSON bodies (`100 KB`–`1 MB` for normal APIs) before parsing.
- **Query & regex safety:**
  - Eliminate **ReDoS** (catastrophic backtracking regexes like `(a+)+$` on user input); use linear-time patterns or length caps first.
  - Fix **N+1 DB queries** and add indexes on filtered/sorted columns.
  - Set explicit HTTP client, server request, and SQL statement timeouts (`statement_timeout`).

## 3. Caching, Circuit Breakers & Graceful Degradation
- Cache public/semi-static responses at the CDN (`Cache-Control: public, s-maxage=...`) so traffic spikes do not hit the database.
- Wrap downstream third-party calls (payment, LLM, email) with timeouts, bounded retries (exponential backoff + jitter), and circuit breakers so one slow dependency cannot exhaust worker threads.

# IDOR & Broken Access Control Prevention Checklist

Broken Object Level Authorization (BOLA / IDOR) and Broken Function Level Authorization (BFLA) occur when an API checks *who* you are (or forgets to) without checking *what* you are allowed to touch.

## 1. Object-Level Ownership Enforcement (IDOR Defense)
- **Rule:** Never query a user-owned resource by `id` alone (`SELECT * FROM invoices WHERE id = $1`).
- **Defense:** Always bind the query to the authenticated principal/tenant from the verified server session:
  ```sql
  SELECT * FROM invoices WHERE id = $1 AND organization_id = $2;
  ```
- Apply the exact same ownership check to **nested resources** (`/api/projects/:projectId/comments/:commentId`), file downloads, and background job status polling (`/api/jobs/:jobId`).
- Use unpredictable `UUIDv4` / `ULID` identifiers instead of sequential integers (`1, 2, 3`) as defense-in-depth against enumeration.

## 2. Function-Level RBAC & Deny-by-Default
- **Trap to avoid:** Hiding an "Admin" tab in React while leaving `POST /api/admin/users` unguarded, or checking `req.body.role === 'admin'`.
- **Defense:**
  - Require authentication by default across all routes; explicitly opt in public routes (`/login`, `/health`, public read routes).
  - Verify server-stored roles/permissions (`requireRole('admin')`) inside every privileged controller/Server Action.

## 3. Prevent Horizontal Privilege Escalation via References
- Never trust client-supplied `userId`, `ownerId`, `accountId`, or `tenantId` in JSON bodies or query params when acting as a regular user—always read `session.user.id` on the server.
- Validate CORS (`Access-Control-Allow-Origin` allowlist, never `*` with credentials) and CSRF protections on cookie-authenticated state-changing endpoints.

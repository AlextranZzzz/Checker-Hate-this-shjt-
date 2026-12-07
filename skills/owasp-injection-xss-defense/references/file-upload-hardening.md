# File Upload Hardening Checklist

Insecure file uploads lead to Remote Code Execution (RCE), Stored XSS (via SVG/HTML), Path Traversal, and storage DoS.

## 1. Strict Type, Extension & Magic-Byte Validation
- **Never trust `file.type` (`Content-Type` header) or file extension alone**—both are trivially spoofed in DevTools or `curl`.
- **Defense:**
  - Define an explicit extension allowlist (e.g., `.jpg`, `.jpeg`, `.png`, `.webp`, `.pdf`) and reject double extensions or null bytes where applicable.
  - Inspect the file's **binary magic bytes** on the server (e.g., `file-type` in Node, `python-magic` in Python) to verify contents match the allowed format.
  - Re-encode/strip EXIF metadata from uploaded images (`sharp` / `Pillow`) when possible.

## 2. Prevent Stored XSS via SVG / HTML / Active Documents
- **Danger:** `.svg` and `.html` files are valid XML/HTML that execute embedded `<script>` or `onload=` handlers if opened directly on your main origin.
- **Defense:** Avoid accepting `.svg` uploads from untrusted users; if required, sanitize SVG XML strictly and always serve user uploads from a **separate sandbox domain** (e.g., `cdn-usercontent.example.com`) with `Content-Disposition: attachment` and `X-Content-Type-Options: nosniff`.

## 3. Filename & Path Traversal Defense
- **Never use the client's `originalname`** to construct disk or object-storage paths (prevents `../../app.js` traversal).
- **Defense:** Generate a random `UUIDv4` filename on the server and store the original display name only as escaped metadata in the database.

## 4. Size, Count & Zip-Bomb Limits
- Enforce hard byte limits at both reverse proxy/gateway (e.g., `5 MB` max body) and multipart parser levels before buffering into memory.
- Stream uploads directly to object storage via pre-signed URLs with fixed `content-length-range` conditions rather than holding large buffers in app RAM.
- Reject archive uploads (`.zip`, `.docx`) unless unzipped in an isolated sandbox with strict uncompressed size and file-count caps.

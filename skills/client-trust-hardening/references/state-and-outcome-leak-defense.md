# State & Outcome Leak Defense Checklist (Anti-Peeking via DevTools)

In quizzes, assessments, games, mystery boxes, auctions, voting polls, and multi-step workflows, users can inspect every byte sent to the browser before interacting with the UI.

## 1. Network Payload & DTO Over-Fetching Audits
- **DevTools probe to defend against:** Inspecting `Network -> Fetch/XHR` for fields like `correctAnswer`, `isWinner`, `secretWord`, `nextCard`, `hiddenBid`, or `solution` shipped alongside initial question/round data.
- **Hardening rules:**
  - Use explicit response DTOs / allowlists on every API route (`select` only safe public fields).
  - Validate answers, evaluate win/loss outcomes, and reveal results **only on the server** after the user submits or the round closes.

## 2. SSR Hydration & Bundled State Leaks
- **DevTools probe to defend against:** Viewing `<script id="__NEXT_DATA__">`, Next.js RSC flight payloads, Remix/Nuxt hydration JSON, or hardcoded arrays in client JS chunks (`Sources` tab).
- **Hardening rules:**
  - Never pass secret solutions, full question banks with answers, or server-only config inside Server Component props passed to Client Components or `getServerSideProps` return objects.
  - Keep sensitive game/quiz logic inside Server Actions or API routes, returning only the current visible prompt/state to the client.

## 3. Client-Side Randomness & Clock Trust
- **DevTools probe to defend against:** Overriding `Math.random()`, `Date.now()`, or pausing JS breakpoints (`Sources` -> Pause) to freeze countdown timers or manipulate client-side RNG drops.
- **Hardening rules:**
  - Generate all random rolls, shuffles, and draws server-side using CSPRNG (`crypto.randomInt` / `crypto.getRandomValues`).
  - Enforce deadlines, rate limits, and cooldowns using server timestamps (`NOW()`), treating client countdown timers purely as display indicators.

## 4. WebSocket & Real-Time Channel Scoping
- **DevTools probe to defend against:** Watching `Network -> WS` (WebSocket frames) to read opponent hands, hidden chat/admin events, or other users' private state.
- **Hardening rules:**
  - Authenticate every WebSocket/SSE subscription and broadcast **per-recipient filtered views**—never broadcast raw room state containing private hands or hidden answers to all connected sockets.

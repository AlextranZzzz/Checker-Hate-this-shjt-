---
name: state-sync-and-edge-cases
description: >-
  Audit multi-path UI state synchronization, SSR hydration mismatches, boundary
  inputs, XSS escaping, and rapid-click race conditions in web apps. Use when
  testing interactive controls, timers, forms, or persisted client state.
---

# State Synchronization & Boundary Edge-Case Auditing

Use this skill to catch broken state transitions, ghost side effects, hydration flicker, and input/concurrency bugs common in AI-generated web apps.

## 1. Multi-Path State Sync ("Enable via A, Disable via B")

Whenever multiple controls affect the same underlying state (toggle switch, slider, preset button, URL query params, reset button, `localStorage`), test cross-path transitions:

- **Cross-control test:** Enable via Control A (e.g., toggle switch or preset) → disable via Control B (e.g., drag slider to `0%` or edit URL).
  - *Watch for:* Global indicators (`Play/Pause` button, active counter badge) staying stuck in the active state when all items reach `0`.
- **Ghost resource test:** Apply a preset or URL state and check whether hidden/locked items start running in the background with no visible control to turn them off (`Ghost Audio` / orphan timer pattern).
- **Hydration & route-sync test:** Persist custom settings (`localStorage` / cookie), reload (`F5`), and visit secondary/SEO routes. Verify initial render matches persisted state immediately rather than flashing defaults and snapping on first click.

## 2. The 5-Vector Input Boundary Suite

Test every `<input>`, `<textarea>`, search bar, and numeric field against:

| Vector | Probe Input | What to Verify |
| :--- | :--- | :--- |
| **1. Empty / Whitespace** | `""`, `"     "` | Form blocks creation of blank records and disables/rejects submit cleanly. |
| **2. Zero / Negative / Overflow** | `0`, `-50`, `999999`, `abc`, `NaN` | Values clamp within valid bounds; no `NaN:NaN` or negative timers. |
| **3. Long Unbroken String** | 80–100 chars without spaces (`AAAA...`) | Container uses `min-w-0 flex-1 break-words` (`overflow-wrap: anywhere`) so text wraps instead of pushing Delete/Action buttons off-screen. |
| **4. Special Chars / HTML / Emoji** | `<script>alert(1)</script> & " ' 🚀` | Properly escaped; no stored/reflected XSS or broken layout/encoding. |
| **5. Rapid Click / Concurrency** | Click `Start`, `Submit`, `Preview`, or `Pay` 10x rapidly | No stacked `setInterval` timers, duplicate tasks, or duplicate API mutations (button lock / debounce / idempotency). |

## Hardening Recommendations

- Derive global `isPlaying` / `activeCount` selectors from the single source of truth instead of maintaining separate duplicate boolean flags.
- Guard URL query/preset hydration through the exact same permission & validation reducer used by manual UI clicks.
- Add `min-w-0` on flex children and `overflow-wrap: anywhere` on user-generated text containers.

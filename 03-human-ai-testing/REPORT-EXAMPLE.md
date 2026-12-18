<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Report — run of 2026-12-18 — test.example.org — list v4 (anonymised example)

**Decision: ✅ can go to production** (no 🔴; two 🟡 passed on).

| # | Result | Remark |
|---|---|---|
| 0 | ✅ | expected version, 0 error |
| 1 | ✅ | |
| 2 | ✅ | refusal shown, no access |
| 3 | 🟡 FAIL | expiry comes after 3 min instead of 2 (not blocking) → server team |
| 4 | ✅ | "expired" at 2 min 02 s |

**🟡 bugs noted:** test 3, expiry delay → server team (ticket #12).

**Notes outside the test (📝):**
- "the Sign in button is not translated into German" (/de/) → website team
- "blurry logo on high-resolution screens" → design team

**Traps met, turned into rules:**
- the session was still open → the AI signs out before every sign-in (rule added to list v5).

**Duration:** 22 min · human actions: 9.

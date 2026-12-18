<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Test list — <application> — v<n>

## Run parameters

| Parameter | Test | Production |
|---|---|---|
| BASE | https://test.example.org | https://www.example.org |
| Account | tester@example.org (one device only: test phone A) | to choose (never a production device for testing) |

## Rule when a bug appears

🔴 **STOP** if: security · blocks what follows · second time on another test · in production and affects operation. When in doubt: stop.
🟡 **CARRY ON** if: isolated and harmless (text, language, display) → into the report.

## Tests

| # | What the AI does | Human action | What the AI checks | Done? | If it fails | Last run |
|---|---|---|---|---|---|---|
| 0 | opens BASE, reads the console and the version | — | page OK, expected version, 0 JS error | — | 🔴 | OK 2026-12-18 |
| 1 | "Sign in" → types the account | approves on the phone | lands on /private-area | no | 🔴 | OK 2026-12-18 |
| 2 | signs out → "Sign in" | refuses on the phone | stays on the home page, no access | no | 🔴 (security) | — |
| 3 | "Sign in", then waits | nothing for 2 min | request expired, new sign-in possible | no | 🟡 | — |
| 4 | "Sign in" | cuts the phone's network, then approves | "expired" shown, no access | yes (network back on) | 🔴 (security) | — |

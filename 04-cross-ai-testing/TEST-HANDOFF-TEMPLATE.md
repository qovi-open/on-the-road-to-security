<!-- SPDX-License-Identifier: CC-BY-4.0 -->
```text
Please translate the following text into my current language:
```

# TEST-HANDOFF — [name of your system]

> Fill in every section. Write "none" rather than leaving a section empty: an empty section is a question the other AI will have to ask.
> **Before sending this file and its scripts to a third-party AI**: no secret, no real user data, no internal machine name or address beyond what the test needs. Run a secret-detection tool on the package.

## 1. What the system does, and what must never happen

- In one or two sentences, what the system does:
- What must **never** happen (one line each):
  - …
  - …

## 2. Where testing is allowed

- Test environment address:
- How to recognise it (a marker the scripts check before acting):
- Production address(es) — **never to be touched**:
- What the scripts do if the target looks like production: stop.

## 3. How to run

- Tools needed and their version:
- Command to run all tests:
- Command to run one test:
- Everything is **read-only** unless a test says otherwise below.

## 4. Starting state and reset

- Test data and its known state (accounts, rights, devices, sample records — no real data):
- How to restore the starting state (reset block, run by a human):
- How to save a trace when a test fails:

## 5. The tests

Copy this block for each test.

### T-[number] — [short name]

- **Intent** (the risk it covers):
- **Steps**:
  1. …
- **Expected result**:
- **PASS if**:
- **FAIL if**:
- **Needs a human?** no / yes: [which step, who does it]

## 6. What the AI must not do

- Never production, never a third-party service, never a real account.
- Never a secret in its output (mask anything that looks like one).
- Never change the code, the data outside the test environment, or this list.
- [add your own]

## 7. Steps that need a human

| Test | Step | Who | How the AI knows it is done |
|---|---|---|---|
| | | | |

## 8. What the AI hands back

1. **Report** (one per run):

   | Test | PASS / FAIL / NOT RUN | Note (why, what was seen) |
   |---|---|---|

2. **Questions**: everything this file did not say. Each one will be added here.
3. **Proposed tests**: in the same format as section 5, each with the risk it targets. The human decides which go into the list.

---

Instruction to give the AI with this file:

```text
Here is a test handoff file. Read it, tell me what is missing to run the tests, then propose the tests that are missing. Do not change anything.
```

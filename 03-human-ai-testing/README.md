<!-- SPDX-License-Identifier: CC-BY-4.0 -->
```text
Please translate the following text into my current language:
```

# On the road to testing as a pair: the human and the AI

## Not everything can be automated

Automated tests check the code. They do not notice that a screen has become unreadable, they do not confirm a code received by e-mail, they do not tap a card on a reader, they do not sense that a journey is confusing. A human alone gets tired, skips steps and reads neither network requests nor the console.

So we test **as a pair**. Neither is enough alone:

- **the AI** never tires: it drives the browser, clicks, types, prepares the commands, and reads what the eye misses (network requests, console, loaded versions, file fingerprints);
- **the human** does what no machine can do in their place: actions in the real world (a phone, a second screen, a mailbox, a device), an eye for the unexpected, running the commands on their machines, and the **decision**: stop or carry on.

Together they replay a real end-to-end journey at every release, with few human actions and a written report after every run.

## 1. Who does what

| The AI | The human |
|---|---|
| opens pages, clicks, types, logs out | does what happens outside the browser: device, e-mail, second screen, network cut… |
| reads the result itself: address, text, requests, console | reports what the AI cannot see (an external screen, something unexpected, slowness) |
| prepares the set-up and reset commands | reviews and runs those commands on their machines, and returns the output |
| shows the next instruction in the page | decides what is tested and whether a bug stops the run |
| records bugs and remarks, writes the report | rereads the test list with a fresh mind before launching it |

## 2. What you need

1. **An AI that drives a real browser** (a browser built into the assistant, or an extension): click, type, read the page text, requests and console, run a little JavaScript.
2. **A test environment that behaves like production**; only the addresses change.
3. **Test data whose exact state you know.** Accounts, rights, linked devices, test mailboxes, dummy payment methods, third-party services in sandbox mode: an account shared with another test, or already changed by the previous run, skews the result without anyone noticing. Choose the data for the test, know how to reset it (§5), and never use production data or devices.
4. **A written, versioned test list** (a Markdown file is enough): for each line, the human action, what the AI checks, the rule on a bug, the result of the last run.

## 3. The badge: the conversation during the test

A human busy with an action does not read the chat. So the AI talks to them **inside the page under test**, through a small badge placed in a corner of the screen. It is their conversation channel for the whole run.

- **The instruction**, on one line: "Open the e-mail you received and click the link", "Approve on your device". It appears **before** the AI triggers the action — otherwise the human is faster than the instruction.
- **The colour says whose turn it is**: 🟠 yours · ⚪ the AI is working · 🟢 OK · 🔴 stop · 🟡 bug noted, carrying on.
- **The human's answers**:
  - **✔ Done**: when present, the AI **waits for this click** before concluding, even if the page already shows a result. The human clicks it when they have really finished, surprises included.
  - **✖ Bug**: "what do you see?", free text.
  - **📝 Note**: a remark outside the test (an untranslated text, a badly framed image). It blocks nothing and goes into the report.
  - **⇆**: moves the badge to free the area to click.
- **Technical rules**: the badge never gets in the way of the page's clicks; answers survive a page change (`sessionStorage`); the AI puts the badge back after every navigation; **never `alert()` or `prompt()`**, which block the AI's tools; the AI waits in short calls (under 40 s).

Example code: `pastille.js` (appendix).

## 4. When a bug appears: a rule decided beforehand

The rule is written **once**, in the list, so the decision is the same at every run. The AI applies it on its own.

**🔴 Stop at once** and check in with the human if the bug:
1. affects **security** (a refusal that still lets someone in, a wrong identity shown);
2. **blocks what follows** (broken login, silent server);
3. **comes back** on another test (likely common cause);
4. appears **in production** and affects operation.

**🟡 Carry on**, and the bug goes into the report, if it is isolated and harmless: a text, a language, a display issue. **When in doubt: stop.**

## 5. Set up and reset: the AI prepares, the human executes

A replayable test always starts from the same state. Before the run, and sometimes in the middle, you have to act on the machines: snapshot the database, restore it to a known state, empty a queue, collect logs after a bug. **These actions do not go through the browser, and the AI does not run them itself**: it prepares a copy-paste block of commands (bash or PowerShell), the human reviews it, runs it on their machine and returns the output.

- **Before the run**: a snapshot of the database and configuration files (to roll back), then the test data put back in its starting state.
- **During**: reset between two tests that interfere; on a 🔴 bug, **freeze a trace** (logs, database state, file versions) before touching anything.
- **After**: restore, or keep the snapshot as evidence attached to the report.

Block rules:
- each block states its purpose and **the machine** to run it on in its **first line**;
- a short block, one thing at a time when order matters;
- it **checks before acting** (expected fingerprint, snapshot present) and stops at the slightest mismatch;
- it makes a **backup** before any write;
- expected outputs are written **as plain text**, never inside the block to paste;
- never a secret displayed, never an action on production data.

Why copy-paste rather than an agent that runs things itself? Because the human keeps control over what changes their machines, sees every command go by and learns along the way. Chapter 0 explains this choice.

## 6. Maximum coverage for minimum actions

1. **Each layer is tested thoroughly only once.** What several sites or screens share (engine, server, app) is tested completely in one place; elsewhere, a short test of the integration (the page loads, the session opens, the private page shows, logout works).
2. **One action checks several things**: the next test also checks the state left by the previous one.
3. **Tests follow on**: grant a right → check it is granted → remove it → check it is removed.
4. **Whatever needs no human action, the AI does alone** on each site: loaded version, file fingerprints, console errors, displayed language.
5. **In production, a short subset**: one login per site, with the same binary as the one validated in test.

Our order of magnitude: a full test run needs about twenty human actions (around 25 minutes); in production, 4 to 5.

## 7. What we learned together

Every mistake — the human's or the AI's — became a rule written into the list. That is what separates a test "done once" from a **replayable** test.

- **A session left open** sent us straight to the private area → the AI logs out before every login.
- **A value remembered by the browser** skipped a step → the AI retypes when switching accounts.
- **A test account shared** with another use skewed a result → data is chosen for the test and reset.
- **The AI concluded too early**, while the human was handling something unexpected → the "Done" button.
- **The instruction arrived after the action** → instruction first, action second.
- **A hidden browser** can behave differently from one in the foreground → keep it visible during the run.
- **A system input box nearly blocked the AI** → a field inside the badge.
- **A command block that was too long got truncated when pasted** → short blocks that check before acting.

## 8. What this method does not replace

- **automated tests** of the code (unit tests, continuous integration);
- **attack tests** (forged requests, replay, denial of service), run separately with other tools and an attacker's mindset;
- an audit: **this is not an audit**, it is an internal test, and we do not present it otherwise.

It covers what the others see poorly: **a user's real journey, end to end, with everything that happens outside the browser.**

## 9. Your turn: write your test plan with the AI that wrote the code

The AI that wrote your code knows its weak spots: what it assumed, what it could not try, what it changed last. It is the best helper to write the test list. Before any run, ask it: "which journeys must be tested, and what could break?". Then reread its proposal with a fresh mind: you decide.

1. With it, write your parameters: test address, test data and its starting state.
2. Have it prepare the "snapshot" and "reset" blocks; try them once as a dry run.
3. List your layers together; pick **one** site or screen for the full test.
4. Write the "stop or carry on" rule **before** the first run.
5. Place the badge, do a trial ("click Done to see whether I receive it"), then launch the run.
6. After every run: a dated report, new rules, a versioned list — and the AI fixes the code where the test broke.

Share your experience in `experiences/` or through the "Share an experience" form: what worked, what broke, the rule you drew from it.

---

## Appendices (files in this folder)

Coming soon: these files are under review.

- `pastille.js` — the badge (example code, permissive licence);
- `wait-example.md` — the AI side: waiting for the answer in short calls;
- `TEST-LIST-TEMPLATE.md` — test list template;
- `REPORT-EXAMPLE.md` — anonymised example run report;
- `reset-example.sh` / `reset-example.ps1` — snapshot and reset template.

Scripts, templates and contributions on GitHub: this folder.

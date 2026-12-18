<!-- SPDX-License-Identifier: CC-BY-4.0 -->
```text
Please translate the following text into my current language:
```

# On the road to cross-testing: handing your tests to another AI

## A second pair of eyes

Whoever wrote the code is not the best placed to catch it out. That is true of a developer, and true of an AI: it knows its own assumptions, and it tends to test what it planned for, not what it forgot.

In chapter 3, you wrote your tests as a pair, with the AI that wrote the code. Here, you **hand them to another AI**, one that has never seen the code, so that it replays them, criticises them and **enriches** them. That is only possible if the tests can be handed over: an AI arriving cold must be able to pick them up without asking for everything again.

> **Key point**: a test that only its author knows how to run is not a test, it is a habit. The handoff file makes it transferable.

## 1. Why another AI

- **It does not have the same blind spots.** It asks the questions the first one considered settled.
- **It tests the documentation at the same time as the code.** If it cannot understand how to run a test, a newcomer to the team will not either.
- **It enriches the list.** Every run can add tests nobody had thought of.
- **It makes the result more credible.** Several independent views are worth more than one, however good.

## 2. The handoff file (`TEST-HANDOFF.md`)

It is the only document the other AI receives as input, together with the test scripts. It answers eight questions:

1. **What does the system do, and what must never happen?** The sensitive points, in plain words: "a user must never see another user's data", "a refused request must never open a session".
2. **Where is it allowed to test?** The address of the test environment, how to recognise it, and the guard that stops everything if the target looks like production.
3. **How to run?** The exact commands, the tools needed, their version. Everything is read-only unless stated otherwise.
4. **What is the starting state, and how to restore it?** The test data, its known state, the reset blocks (chapter 3, §5).
5. **For each test**: the intent, the steps, the expected result, the **PASS / FAIL** criterion. A test without a written criterion is only an impression.
6. **What it must not do**: never production, never a third-party service, never a secret in its output, never change the code.
7. **What needs a human**: the steps out of its reach (a phone, an e-mail, a physical action) and who carries them out.
8. **How to hand back its work**: a report in a set format, and its proposals for new tests in the same format as the existing ones.

Template: `TEST-HANDOFF-TEMPLATE.md` (appendix). Filled-in example: the list from chapter 3, put into handoff form.

If your AI tool reads an `AGENTS.md` file at the root of your repository, add a line to it pointing to `TEST-HANDOFF.md`: the AI will find it on its own.

## 3. Before sending: what never leaves

Handing your tests to a third-party AI means **sending information out**. Before every send, a human checks the package:

- no secret (password, key, token), not even in an example file or a backup copy;
- no machine name, internal address or path that describes your infrastructure beyond what is needed;
- no real user data;
- not all the source code "just in case": only what the test needs.

Running a secret-detection tool on the package costs nothing. And any command block that builds this package announces itself at the top with a **clearly visible warning banner**. We learned this rule the hard way: an archive sent too quickly contained more than planned.

## 4. What the other AI hands back

- **A report per run**: the date, what was run, PASS / FAIL for each test, what it could not run and why.
- **Its questions**: what the handoff file did not say. Each question is a gap in the file, to be filled.
- **Its test proposals**, in the list's format, each with the risk it targets.

It **does not fix the code** and **does not add anything to the list** itself: it proposes.

## 5. The human arbitrates

Two AIs will not always agree. One will say a test is useless, the other that one is missing. **The human decides**, with a simple rule:

- a proposal that targets a real risk and can be run safely → it goes into the list;
- a proposal that needs production, a third party or a secret → refused, whatever its value;
- a disagreement about a result → you replay it together (chapter 3), you do not vote.

Then the AI that wrote the code fixes what the test broke, and the enriched list starts again for the next run. **That is the loop**: write as a pair, have another review, enrich, start again.

## 6. What this is not

- **It is not an audit.** An AI replaying your tests is still an internal test, and we do not present it otherwise.
- **It is not an attack test.** Penetration tests are run separately, with other tools and an attacker's mindset.
- **It is not delegation.** Commands that touch your machines always pass before your eyes (chapter 0).

## Your turn

1. Fill in `TEST-HANDOFF-TEMPLATE.md` with the list you wrote in chapter 3.
2. Check the package (§3).
3. Give it to an AI that did not take part in the code, with this instruction: "Here is a test handoff file. Read it, tell me what is missing to run the tests, then propose the tests that are missing. Do not change anything."
4. Write down each of its questions: that is your file getting better.
5. Share in `experiences/` what the second AI found that the first had not seen.

---

Scripts, templates and contributions on GitHub: this folder.

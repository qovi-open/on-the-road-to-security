<!-- SPDX-License-Identifier: CC-BY-4.0 -->
```text
Please translate the following text into my current language:
```

# On the road: why, at Qovi, we work by copy-paste rather than with agents

## Where this method comes from

Qovi was born from a migration: a platform written in a cross-platform development environment (Android, iOS, macOS, Windows, Linux) moved to Dart and Flutter. More than 150 classes, spread across more than 100 libraries, had to be ported.

We started out, together with an AI, on a "1:1" migration: reproduce every class faithfully. Very quickly, the richness of the dialogue and the relevance of the AI's suggestions changed the game. The "1:1" migration became a "1:+" migration: the original code was no more than a guiding thread, and the result went well beyond what existed before. The project took six months, after a few months spent learning.

That experience is why we say that, for work of this kind, copy-paste serves far better than an autonomous agent. The rest of this chapter explains why.

## The idea in one sentence

**The AI proposes, the human executes.** The AI writes the code, prepares the commands and reads the results; the human reviews, pastes the commands on their own machines, returns the output and decides. Nothing touches a machine without passing before their eyes.

Every other chapter in this repository rests on this way of working.

## Why not an agent that does everything itself?

An agent that runs things itself is faster. We considered it, and chose the opposite, for three reasons:

1. **Keep control over what changes the machines.** A command that wipes a database, changes a security setting or publishes a file only goes out after a human has read it. An AI mistake stays a wrong suggestion, not damage.
2. **See every command go by, and learn along the way.** The human understands their system instead of delegating it. When the AI is wrong, they see it at once, often before running anything.
3. **Keep the dialogue.** That is what turned our "1:1" migration into "1:+". In a project where everything keeps changing, the value lies in the exchange: we discuss the "what" before acting, we step back, we change our minds. An agent that separates thinking from doing breaks that rhythm.

What it costs, honestly: it is slower, and the human has to be there. What it brings: fewer accidents, a human who knows what runs on their machines, and mistakes that become rules rather than incidents.

## Conversations rather than agents

To be fair: we did not work one-to-one with a single AI. What agents provide — splitting the work, moving forward in parallel, handing over — we obtained another way: with **conversations**.

- **One conversation per role.** The server, the mobile app, the website, attack testing, production, communication… each has its own conversation with the AI, its own scope and its own memory of the subject. More than fifteen worked in parallel on this migration.
- **Mailboxes to talk to each other.** A conversation that needs another writes it a short, dated and signed message ("from: … to: …") in a shared mailbox. The other reads it in turn, answers, or flags that it is waiting for a decision.
- **A shared task board** shows who is waiting for what from whom.
- **The human is the conductor.** They move from one conversation to the next, make the decisions, run the commands. One word ("check") is enough for a conversation to reread its mailbox and say what is waiting.

The result looks like a team of specialised agents, with one major difference: **nothing runs without the human**, and every exchange stays readable by them.

## How we work

- **The human says WHAT, the AI proposes HOW.** Goals and decisions stay human; the AI is free on the means, and asks questions as soon as there is a doubt, to check we agree.
- **Discuss before acting.** A short plan (what will change, where, how to roll back) is approved before any line of code.
- **"DEMAND": the AI asks rather than guesses.** If a piece of information ought to exist and it does not have it, it asks for it. But it does not ask a question whose answer is in the code: it goes and reads it.
- **Git as the source of truth.** What matters is written in the repository, not in the memory of a conversation or of anyone.
- **Command blocks that protect themselves.** First line: the purpose and the machine. A short block, one thing at a time. It checks before acting (expected fingerprint), backs up before writing, stops at the slightest mismatch. Expected outputs are written as plain text, never inside the block to paste.

## Mistakes that became rules

Every incident we lived through became a written rule, which the AI then applies on its own:

- **a block that was too long got truncated when pasted** → short blocks that check their own integrity;
- **a command was run on the wrong machine** → the machine is written at the top of every block;
- **an expected output, pasted by mistake, got executed** → expected outputs are never inside a code block;
- **a backup copy nearly published a secret** → an anti-secret check before every push to git;
- **a message between conversations went unanswered** → the mailbox and the task board;
- **an endless loop on a problem** → set yourself a limit: recognise the blockage and change approach.

## Security, all the time

We ask the AI for constant critical thinking about security while it codes, rather than a report afterwards. And we prefer one alert too many, clearly flagged, that turns out to be wrong on checking, to silence.

## Your turn

You need no special tool: conversations with an AI and a terminal are enough. To start:

1. Write your goal in one sentence, and let the AI propose the means.
2. Ask it for a short plan before the code.
3. Demand blocks that say which machine they run on, check before acting and back up before writing.
4. When the project grows, open one conversation per role, and give them a mailbox.
5. Every time something breaks, write the rule that would have prevented it.

Share your own rules in `experiences/`.

---

Scripts, templates and contributions on GitHub: this folder.

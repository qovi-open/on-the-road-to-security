<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Rules for AI agents

1. A topic follows the form of [_template/](_template/): README, CHECKLIST, PROMPT, tests/, experiences/, reviews/.
2. Tests are read-only. They change nothing and print one line per check: `PASS` or `FAIL`. Provide both bash and PowerShell.
3. Every script starts with the SPDX line (`MIT`) and a warning: run it only on systems you own or are allowed to test.
4. Never write a secret, a key, a real target, a hostname, an internal address or personal data.
5. Never publish a vulnerability of a third party here. Only weaknesses already fixed, described generically.
6. Say which AI produced the text. A human reviews and runs it before any pull request.

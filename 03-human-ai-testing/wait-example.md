<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# The AI side: place the instruction, then wait in short calls

The AI's tool usually cuts off a script that runs too long (for us, beyond 45 s). So the AI waits **in short calls** (40 s at most), which it repeats. Each block below is a separate call, run inside the page under test, after `pastille.js` has been injected.

```js
// Call A — before the action: clear the previous answer and place the instruction
sessionStorage.removeItem('badgeReply');
badgeShow('On the phone: APPROVE the request, then click ✔ Done', '#ff9800', true);
'instruction placed';
```

```js
// Call B — wait for the human's answer ("Done" or "Bug"), 40 s at most
let r = null;
for (let k = 0; k < 40 && !r; k++) {
  r = sessionStorage.getItem('badgeReply');
  if (!r) await new Promise(x => setTimeout(x, 1000));
}
r || 'not yet';      // "not yet" -> the AI runs call B again
```

```js
// Call C — wait for a final state of the page (no "Done" instruction); adapt the pattern to your application
let state = '';
for (let k = 0; k < 40; k++) {
  state = document.body.innerText;
  if (/access granted|access denied|expired/i.test(state) || location.pathname !== '/login') break;
  await new Promise(x => setTimeout(x, 1000));
}
JSON.stringify({ url: location.href, end: state.slice(-200) });
```

```js
// Call D — end of the run: collect the notes made outside the test, for the report
JSON.stringify(JSON.parse(sessionStorage.getItem('badgeNotes') || '[]'));
```

**Reminders for the AI:**
- the instruction comes **before** the action that triggers it;
- after every navigation, **inject `pastille.js` again** (a new page no longer has the function);
- badge **with** "Done": never conclude without that click, even if the page already shows a result.

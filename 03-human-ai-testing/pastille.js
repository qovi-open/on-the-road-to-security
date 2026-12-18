// SPDX-License-Identifier: MIT
// Use only on systems you own or have written permission to test.
// Provided "as is", without warranty. See LICENSE and the legal notice in README.
//
// pastille.js: a small badge the AI places in a corner of the page under test.
// Usage (injected by the AI): badgeShow(text, colour, withDone)
//   colour   : '#ff9800' your turn · '#dddddd' the AI is working · '#8bc34a' OK · '#f44336' stop · '#ffeb3b' bug noted
//   withDone : true  -> the AI waits for the "Done" click before concluding
//              false -> the AI reads the result on its own; the human can still add a note
// Answers (read by the AI) in sessionStorage:
//   badgeReply = {r:'done'|'bug', note, t, u}   (the latest answer)
//   badgeNotes = [{note, t, u}, ...]           (remarks outside the test, for the report)
// ⚠ The page under test can read sessionStorage (same origin): only test YOUR OWN site,
//   and never write a secret in a note.
// Rules: never alert()/prompt() (they block the AI); every variable text goes through textContent
//        (never innerHTML); the badge must never get in the page's way; it disappears on every
//        navigation: the AI puts it back.
(function () {
  const el = (tag, txt, css) => { const e = document.createElement(tag); if (txt != null) e.textContent = txt; if (css) e.style.cssText = css; return e; };
  const BTN = 'font:600 13px sans-serif;padding:2px 7px;cursor:pointer';
  const stop = e => { e.stopPropagation(); e.preventDefault(); };
  const reply = (r, note) => sessionStorage.setItem('badgeReply',
    JSON.stringify({ r, note, t: new Date().toISOString(), u: location.href }));

  window.badgeShow = function (txt, col = '#ff9800', withDone = true) {
    let d = document.getElementById('ai-badge');
    if (!d) { d = document.createElement('div'); d.id = 'ai-badge'; document.documentElement.appendChild(d); }
    const pos = sessionStorage.getItem('badgePos') || 'r';
    d.style.cssText = 'position:fixed;bottom:10px;' + (pos === 'r' ? 'right' : 'left') + ':10px;' +
      'z-index:2147483647;max-width:320px;background:' + col + ';color:#000;' +
      'font:600 14px/1.3 sans-serif;padding:6px 8px;border-radius:8px;box-shadow:0 2px 8px rgba(0,0,0,.4)';
    const show = (...children) => d.replaceChildren(...children);
    const message = t => show(el('div', '🤖 ' + t));

    const field = (title, ok) => {                         // free-text field INSIDE the badge
      const i = el('input', null, 'width:260px;font:13px sans-serif');
      const b = el('button', 'OK', BTN);
      b.onclick = e => { stop(e); ok(i.value); };
      i.onkeydown = e => { e.stopPropagation(); if (e.key === 'Enter') ok(i.value); if (e.key === 'Escape') badgeShow(txt, col, withDone); };
      show(el('div', '🤖 ' + title), i, b);
      i.focus();
    };

    const button = (label, action) => { const b = el('button', label, BTN); b.onclick = e => { stop(e); action(); }; return b; };
    const row = el('div', null, 'margin-top:5px;display:flex;gap:5px');
    if (withDone) row.append(button('✔ Done', () => { reply('done', ''); message('received: Done ✔'); }));
    row.append(
      button('✖ Bug', () => field('Bug: what do you see?', v => { reply('bug', v); message('received: Bug ✖ ' + v); })),
      button('📝 Note', () => field('Note (outside the test):', v => {
        const l = JSON.parse(sessionStorage.getItem('badgeNotes') || '[]');
        l.push({ note: v, t: new Date().toISOString(), u: location.href });
        sessionStorage.setItem('badgeNotes', JSON.stringify(l));
        badgeShow(txt, col, withDone);
      })),
      button('⇆', () => { sessionStorage.setItem('badgePos', pos === 'r' ? 'l' : 'r'); badgeShow(txt, col, withDone); })
    );
    show(el('div', '🤖 ' + txt), row);
  };
  window.badgeRemove = () => { const d = document.getElementById('ai-badge'); if (d) d.remove(); };
})();

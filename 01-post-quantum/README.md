<!-- SPDX-License-Identifier: CC-BY-4.0 -->
```text
Please translate the following text into my current language:
```

# On the road to post-quantum

Everyone talks about "post-quantum"; few show how they are preparing for it. Here is our plan: what is done, what remains, and what we are waiting for from others. Copy it, adapt it, criticise it — a plan that exists is worth more than a worry.

## The threat, in two sentences

Some people record encrypted traffic today in order to decrypt it later, once a quantum computer can do it ("record now, decrypt later"). So the most urgent thing is to protect the **encryption of exchanges**; **signatures** (proving who is speaking) can follow, because a signature that has already been checked cannot be forged after the fact.

## The steps

| # | Step | Status | Depends on | Time remaining |
|---|---|---|---|---|
| 1 | Inventory of all the cryptography we use (where, which algorithm, what for) | ✅ done | us | — (kept up to date) |
| 2 | TLS 1.3 on every public connection, the mobile app's included | ✅ done | — | — |
| 3 | Servers accept the hybrid post-quantum key exchange (X25519 + ML-KEM-768) on every public connection | ✅ done | — | — |
| 4 | Recent browsers ↔ qovi.ch use the hybrid exchange (anyone can check) | ✅ done | — | — |
| 5 | Our apps use the hybrid exchange | ⏳ waiting | the apps' language (Dart) | once it ships: a few hours for our downloads, a few days for the stores |
| 6 | Data and exchanges encrypted with authenticated AES-256-GCM; integrity with HMAC-SHA256; the old AES-128-CBC removed | ✅ done | — | — |
| 7 | Mobile signatures move to a hybrid signature (Ed25519 + ML-DSA) | ⬜ to plan | us + a reliable ML-DSA library | to be set |
| 8 | Post-quantum certificates | ⏳ waiting | certificate authorities and browsers | several years (ecosystem) |
| 9 | Modular design: each algorithm can be replaced within a single component | ✅ done | — | — |

**Progress** = steps ✅ / total = **6 / 9**. A simple count anyone can check, not a percentage estimated by eye.

**Depends only on us:** 7. **Waiting for others:** 5 (Dart), 8 (the certificate ecosystem).

## What we use today (inventory, step 1)

- Key exchange for connections: hybrid X25519 + ML-KEM-768 offered by the servers on every public connection; used today by recent browsers.
- Key exchange when a component is installed: ECDH P-256 + HKDF.
- Data encryption (vaults, synchronisation): AES-256-GCM, key derived with HMAC-SHA256.
- Mobile signatures: Ed25519.
- Integrity of calls: HMAC-SHA256.
- Passkey (option): ECDSA P-256 / RSA (WebAuthn standards).

AES-256 and HMAC-SHA256 are considered solid against quantum computers: the known quantum attack on them (Grover) only halves their effective strength, which leaves ample margin. What quantum computers threaten is key exchange and signatures built on RSA or elliptic curves (Shor).

## What is NOT post-quantum yet (said plainly)

- Our apps: their connection is TLS 1.3 with a classic key exchange (X25519), solid today. They will follow as soon as their language offers the hybrid exchange.
- Signatures (mobiles, certificates): classic for now.
- Approval on the mobile relies on signatures: it is not "post-quantum" today.

## Check it yourself

- Test qovi.ch on Qualys SSL Labs: rating and key exchange.
- Open qovi.ch in a recent browser and look at the connection details (Chrome / Edge: DevTools → Security tab): the key exchange in use is shown there.
- qovi.ch is rated A+ by the Mozilla HTTP Observatory (12/12) and A+ by Qualys SSL Labs. These two ratings check the website's front door, not the whole system.

## Copy this plan

`TEMPLATE.md` in this folder repeats these steps with empty boxes. Replace our statuses with yours, and share your progress in `experiences/`.

## Reviews

This plan is submitted to several AIs; their opinions are published as they are in `reviews/`, criticism included, with our answers. This is not an audit.

## Journal

- 13.12.2026 — v0 (internal).
- 18.12.2026 — first public version: step 6 done (old AES-128-CBC removed in production); 6 / 9.

<!-- SPDX-License-Identifier: CC-BY-4.0 -->
```text
Please translate the following text into my current language:
```

# Your post-quantum plan

Copy this table, replace the statuses with yours, and keep the "Time remaining" column honest.

| # | Step | Status (⬜ to do · ⏳ waiting · ✅ done) | Depends on | Time remaining |
|---|---|---|---|---|
| 1 | Inventory of all your cryptography (where, which algorithm, what for) | | | |
| 2 | TLS 1.3 on every public connection, apps included | | | |
| 3 | Servers accept a hybrid post-quantum key exchange (e.g. X25519 + ML-KEM-768) | | | |
| 4 | Browsers ↔ your site use the hybrid exchange | | | |
| 5 | Your apps use the hybrid exchange | | | |
| 6 | Data encrypted with AES-256 (authenticated mode); old modes removed | | | |
| 7 | Signatures move to a hybrid signature (classic + ML-DSA) | | | |
| 8 | Post-quantum certificates | | | |
| 9 | Each algorithm can be replaced within a single component | | | |

Progress = ✅ / total. Questions to ask your AI: "Where is cryptography used in this code? Which algorithms? Which of them rely on RSA or elliptic curves?"

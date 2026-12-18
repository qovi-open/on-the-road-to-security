<!-- SPDX-License-Identifier: CC-BY-4.0 -->
```text
Please translate the following text into my current language:
```

# On the road to protecting yourself from identity theft

## The story of the ghost site

You receive a message from your bank: "Unusual activity on your account, please check your access". You click. The page is your bank's: the logo, the colours, the texts, everything is there. You sign in, you approve on your phone, you see your balance. Nothing unusual. You sign out.

But you were not at your bank. You were on a **ghost site**, placed between you and it. The ghost does not copy the bank's page: it **relays it live**. It opens the real bank on its side, shows you what the bank displays, and passes on what you do. You really did sign in… but **it** is the one holding the connection.

This is called a **proxy** (a go-between): a fake counter set up right in front of the real one.

## Why it has become easy

Yesterday, a fake site gave itself away with a spelling mistake, a blurry logo, a page that felt wrong. Today, an AI builds a ghost site in a few minutes that is **more real than the real thing**: flawless texts, in your language, with your name, at the right moment. And since the ghost relays the real page, it does not even need to imitate anything.

> Checking whether a site "looks real" no longer protects you. A ghost site looks exactly like the real one, because it **is** the real one, seen through a go-between.

## What the ghost does once you have left

You sign out, you close the page. The ghost does not sign out. The session it opened in your name at the bank stays open, on **its** side. It can view your accounts, add a payee, make a transfer, change your e-mail address. You see nothing: to the bank, it is you.

That is **identity theft**: someone acting with your identity, through a connection you opened yourself.

## You cannot see the ghost beforehand, you recognise it afterwards

You cannot detect a ghost **before** signing in: it has a look-alike address, an identical page, the padlock of encryption. But you can recognise it **at the moment it signs in**, because it has one weakness it cannot hide: **it is not your browser**.

The ghost signs in from **its** machine. If your sign-in method can recognise **your** browsers, it sees a stranger arrive, and tells you so on your phone, before you approve.

For that, you first have to teach it which browsers are yours.

## Step 1: the first sign-in, from a safe place

The very first sign-in from a browser is the one you are going to "recognise". So it must happen **where you are certain there is no go-between**:
- at home, on your computer, on your network;
- at work, on your company's computer and network.

**Never** from an internet café, a borrowed computer, a hotel, or by following a link received in a message. If a ghost were present that day, it is **its** browser you would be recognising.

And for that first sign-in: type the address yourself, or use your bookmarks.

## Step 2: declaring "this browser is mine"

Some sign-in methods show you, on your phone, when a browser they have never seen asks to sign in, and let you declare the browsers you use as yours. If yours does, do it for each of your usual browsers (home, work), one by one, each time from a safe place. From then on, a request from one of them looks normal; a request from any other browser comes with a **warning**.

## Step 3: the warning that should not have happened

Once your browsers are recognised, **the warning becomes rare**. That is what makes it valuable.

If one day you are in front of **your** browser, at home or at work, and your phone shows a **"new browser" warning**:
- it is not your browser asking: it is someone else, in your place;
- most likely, you went through a ghost (a link you received, an advert, a page found through a search engine).

Then:
1. **Refuse.** Never approve a warning you were not expecting.
2. **Close the page** you came from.
3. **Cut everything off**: from your phone, revoke the sessions and browsers you are not sure of ("sign out everywhere").
4. **Warn** the service concerned (your bank, your employer).

An **expected** warning is still possible: a new computer, a reinstalled browser. If your phone shows the device and location, read them. If they do not match exactly what is in front of you: refuse.

## What it does not do (said plainly)

- **A location, when shown, is approximate.** A ghost going through a network in the same country will show a town close to yours. That is why the question matters more than the map: is it **you**, in front of **this** screen?
- **A warning only protects if it stays rare.** If you accept it out of habit, it is useless. Recognise your browsers, and the warning becomes an alarm again.
- **Nothing replaces your "no".** The best technology warns you; you are the one who decides.

## What about passkeys?

Passkeys protect against the ghost in another way: **before** the sign-in, and without asking you anything.

A passkey is created for **one specific address**, for example `mybank.ch`, and never leaves your device. When signing in, it is **your browser**, not the site, that checks the real address of the page. On `mybank-security.com`, it simply does not offer the passkey for `mybank.ch`. And if a ghost relays the request anyway, the answer carries the address where you really were: the real bank refuses it. The ghost never gets a session.

| | Passkey | Recognised browser (warning on the phone) |
|---|---|---|
| When | **Before**: the ghost is blocked automatically | **During**: the ghost is flagged, you decide |
| Who protects | Your browser | Your phone, and you |
| What you see | Nothing, it is transparent | A clear warning, which also teaches you to recognise the attack |
| Weak spot | **Falling back to the old method**: if your account still accepts a password, an SMS code or an e-mail link, the ghost hides the passkey and asks for the old method. And **account recovery** ("I lost my phone") often goes through an e-mail or an SMS | The **habit** of accepting the warning, and a first recognition done somewhere unsafe |

Neither protects you from **spyware installed on the machine**: it acts after the sign-in, with the session already open. Hence the usual advice: no important sign-in from a machine that is not yours.

The two approaches complement each other. If a service offers you a passkey, take it, **and** ask it to switch off weaker methods as soon as possible.

## The five reflexes

1. **A browser's first sign-in, always from home or work.**
2. **I recognise my usual browsers, and only those.**
3. **An unexpected "new browser" warning → I refuse.**
4. **I type the address or use my bookmarks, never a link I received.**
5. **At the slightest doubt, I cut everything off from my phone.**

## Your turn

This chapter is open. Share in `experiences/` something you have lived through: a message that was too well imitated, a warning that saved you, a missing reflex. A good reflex fits in one line and can be understood without being an IT specialist.

---

Scripts, templates and contributions on GitHub: this folder.

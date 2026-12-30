# Case 013: the card is charged, then the app says there is not enough balance

**Stack:** React Native (Expo), a card payment SDK, balance kept on the server. **Mode:** C (payments). **Evidence:** code only; not run on a device, and the server was not checked.

> Real case, anonymised.

## Report
None. Found while reading the payment code of a real app.

## What happened
Paying by card took two steps: the card payment topped up the user's balance, then a second request spent that balance.
1. The second request had one `catch` for everything: timeout, server error, refused request. It always said "not enough balance". A user who had just paid read that there was no money, and the pay button was still there.
2. The second request was not awaited, so the loading state switched off for a moment before the request turned it on again. In that gap the button could be pressed again (read in code, not tried).
3. The app acted as soon as the payment sheet closed, without checking that the server had already received the money.

## How to prove it
- Code: list what can fail after the payment and what the user reads in each case.
- Device, provider test mode and a test account: pay, make the second request fail (500, then no network), read the screen. Compare it with the balance on the server.

## Fix
After a successful payment, the message says that the money was received and is in the balance. Each error gets its own text, and retrying repeats only the second step, with the same idempotency key. The loading state covers both steps.

## Skill coverage
| Gap | Added in 2.10 |
|---|---|
| Payment checks covered the payment, not a second step after it | `references/flows.md` section 1: paid, then the second step fails |
| Amounts and a balance of exactly 0 (seen in the same review, not part of this case) | `references/flows.md` section 1: amounts |
| React Native had one line of notes | `references/react-native.md` |

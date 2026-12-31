# Flows that cost money, access or data

Read only the section for the flow the app has. Ordered by harm to the user. It adds to `references/checklist.md` (states and errors) and `references/security.md` (sections 2 to 5: entitlements, races, tokens, OAuth); it does not repeat them.

Where each check runs: **S** code or config, **D** simulator or emulator, **net** request to the app's own backend, **store** store test account or test tools, **real** physical device. No access to the tool a check needs = report it as "not tested", with what is missing.

Buying, wrong codes, uploads and deletions are **writes**: test accounts, test environment, the user's OK first. Never real money.

## 0. Every step that leaves the app
Bank page, store sheet, login provider, email, SMS, permission prompt. For each:

| The step | Pass |
|---|---|
| is cancelled | Back to the same screen, input kept, no error shown as a crash or a success |
| never returns (app killed: Android `adb shell am kill <pkg>` in the background; iOS `xcrun simctl terminate booted <bundle>`) | On reopening, the app asks the server for the real state |
| returns twice, or the user repeats it | One result on the server |
| returns after a different user logged in | Applied to the user who started it, or refused |

## 1. Payments

**Card, wallet or bank (physical goods, services)**
- **Charged but shown as failed, or charged twice.** Provider test mode, a test card that asks for bank confirmation: kill the app or cut the network at the bank step, reopen, tap Pay again. Compare the screen with the order on the server: one charge, one order, and the same state in both. (D + net)
- The order is marked paid by the server's own confirmation from the provider (webhook or server query), not by the app's return screen. The same idempotency key is used when the same payment is retried. (S)
- **Paid, then the second step fails.** When a payment is followed by another call (send, book, unlock), make that second call fail: the app says the money was received, what is still pending and how to finish without paying again. One generic `catch` that says "not enough balance" can make people pay twice. (S + D)
- **Amounts.** In JavaScript, Kotlin, Swift or Dart, `19.99 * 100` on floating-point numbers may not be 1999: send whole cents, rounded once. Try 19.99 and a balance of exactly 0; `if (balance && balance < amount)` in JavaScript skips the check at 0. (S)

**Store purchases, both platforms**
- Read the dependency list first: a purchases SDK hides the store calls. Then check its user id at login and logout, and its docs for which checks below it already does. If the app skips purchases on the simulator, (D) becomes (real). (S)
- The purchase is tied to the app's account: iOS `appAccountToken`, Android `obfuscatedAccountId`. Buy as A, log out, log in as B on the same phone: B gains nothing, and A still has it on another device. (S + store)
- Paid but no access: make the app's validation endpoint fail once after the purchase. Access must arrive on the next launch, without buying again. (S + store)
- Refunded or revoked: access ends. (store)

**Google Play**
- A purchase not acknowledged within three days is refunded and access is revoked. Find `acknowledgePurchase` / `consumeAsync` or the server call, and what happens when it fails. With a license tester the refund comes after 3 minutes, so it can be tested. (S + store)
- Access is given, and the purchase acknowledged, only in state `PURCHASED`, never `PENDING`. Test with the license tester's slow test cards, one that approves and one that declines. (S + store)
- `queryPurchasesAsync` runs in `onResume`, not only after buying: it finds purchases made or completed outside the app. (S)
- Grace period keeps access; account hold removes it. Play Billing Lab triggers both. (store)

**App Store**
- `Transaction.updates` is listened to from launch: Ask to Buy approvals, offer codes and purchases on another device arrive there. (S)
- `finish()` runs after the content is delivered, not before. Google's three-day refund is not an Apple rule; do not report it on iOS. (S)
- Xcode with a `.storekit` file: interrupted purchase, Ask to Buy, refund, billing retry and grace period, from Debug > StoreKit > Manage Transactions and the Editor menu. No store account needed. (D)

## 2. Getting in, and getting back in

**One-time codes and 2FA**
- **Lost phone or changed number.** Follow the recovery path to the end. No way back in without the old phone, or a path that skips the second factor with only the password, is a finding. (S + D)
- The limit on attempts is on the server, not only a timer on the screen: send wrong codes to a test account by request and see when it refuses. (net)
- Leave the app to read the code, let it be killed, come back: still on the code step. (D)
- iOS `textContentType = .oneTimeCode` on a standard field (with a custom input view, iOS cannot offer the code). (S; the real SMS: real)

**Social login**
- **The server checks who it is.** Follow the login request: it must carry a token issued by the provider, and the server must verify it (an ID token: signature, audience, expiry). A request with only an email or user id could let anyone in as someone else: Verified in the app, Suspected until the server code or a test-account request shows it. (S + net)
- Sign up with email, then use a social login with the same address, and the reverse: one account, linked only after proving ownership of the email. (D + net)
- Sign in with Apple gives the name only the first time. Trace it from the credential to the request: sent, and kept if the first save fails? (S + D)
- Email to private relay addresses arrives only from registered senders with SPF. (S)

**Passkeys**
- There is always another way in: no passkey on this phone, prompt cancelled, new phone. (D; safest on real)
- Works in debug and fails from the store: `assetlinks.json` needs the SHA-256 of the **Play** app signing certificate (Play Console, app signing page), not only the debug or upload one, and the relation `delegate_permission/common.get_login_creds`. (net + store console)
- `curl -sI "$SITE/.well-known/assetlinks.json"` (`$SITE`: the login domain, with https) answers 200, `application/json`, no redirect. iOS: `apple-app-site-association` has `webcredentials` with the app id, no redirect. Apple's CDN can take up to 24 hours to fetch a change. (net)

**Magic links**
- Opened on another device, in the mail app's own browser, with the app closed, and with someone else already logged in: the user gets in or is told what to do. (D)
- Android: `adb shell pm get-app-links <pkg>` shows the domain as `verified`. (D)

**Deleting the account**
- With an active subscription, the app says that billing continues through the store and how to cancel. With Sign in with Apple, the server revokes the token. (S + D)

## 3. Forced update
A gate that fails closed locks out every user at once.
- Run the comparison function with pairs in both directions: 2.10 > 2.9, 2.9 < 2.10, 1.9 < 2.1, 2.1.1 > 2.1, 2.1 = 2.1.0. One pair alone passes with a broken function. (S)
- The gate fires: it reads the minimum from the config, not a constant left in the code. Set a minimum above the installed version and see it. (S + D)
- Answer the config request with an error, a timeout, an empty body and a version higher than the one in the store. With no valid answer the app opens. (D)
- The minimum version is already available to everyone: every country, staged rollout finished, and an OS version the user's phone can install. (S + store console)
- What was typed or queued before the gate is still there after updating. (D)

## 4. Offline changes and uploads
- **The queue survives.** Network off, make three changes, kill the app, network on, reopen: three changes on the server, once each. (D + net)
- **The queue belongs to a user.** Queue as A, log out: the app warns or sends first. Log in as B: nothing of A's is sent with B's token. (S + net)
- A 401 or a 5xx while sending keeps the item; a 4xx that will never pass is shown to the user, not retried forever or dropped in silence. The same for a local file that cannot be read: it says why and the rest go on (WorkManager `failure()` also fails chained work). Quick retries wait longer each time; a 429 pauses the queue. (S)
- **Upload cut in the middle:** it resumes or restarts, the server has one copy, and its size or hash matches the file. Try the largest file the app allows. (D + net)
- iOS background uploads work only from a file, not from data in memory; if the user force-quits the app, the system cancels them. The app must notice on the next launch. (S; force-quit: real)

## 5. Permissions
- One permission does not block another feature: deny the camera, then pick a photo from the gallery. (S + D)
- **Denied for good.** On Android, after more than one denial the system no longer shows the prompt; the app must still be usable and explain how to turn the feature on. Deny twice on the emulator, then tap the feature again: a button that does nothing is a finding. State: `adb shell dumpsys package <pkg> | grep USER_FIXED`; undo with `adb shell pm clear-permission-flags <pkg> <permission> user-set user-fixed`. (D)
- iOS: `xcrun simctl privacy booted revoke <service> <bundle>` for location, contacts, photos or microphone. It has no camera or notifications service: use the prompt. (D)
- **Partial photos.** iOS "Select Photos", Android 14 "Select photos and videos": the app shows what was shared and a way to add more, not an empty gallery. On iOS the old `authorizationStatus()` answers `authorized` for limited access; look for `authorizationStatus(for:)`. (S + D)
- The state is read from the system each time, never from a saved flag: the user, or the system for unused apps, can remove it later. (S)

## Sources
Official pages read on 2026-12-29; open them again before citing a rule.
- developer.android.com: `google/play/billing/integrate`, `.../billing/lifecycle/subscriptions`, `.../billing/test/one-time`, `identity/credential-manager/prerequisites`, `training/app-links/verify-applinks`, `training/permissions/requesting`, `about/versions/14/changes/partial-photo-video-access`.
- developer.apple.com/documentation: StoreKit `Transaction.updates`, `finish()`, `appAccountToken(_:)`; "Testing in-app purchases with StoreKit transaction manager in code" (Xcode); "Authenticating users with Sign in with Apple"; "Communicating using the private email relay service"; "Supporting associated domains"; `URLSessionConfiguration.background(withIdentifier:)`; "Enabling Password AutoFill on a text input view"; "Verifying a user". developers.google.com: "Authenticate with a backend server". Also developer.apple.com/support/offering-account-deletion-in-your-app.
- The rest is engineering practice, not a store rule.

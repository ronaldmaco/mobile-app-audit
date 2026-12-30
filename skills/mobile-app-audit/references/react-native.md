# React Native and Expo

What this stack adds to `references/checklist.md` and `references/security.md`. Where each check runs: **S** code or bundle, **D** simulator or emulator, **M** measure on a release build.

`<scheme>` is the app's URL scheme (`scheme` in `app.json`). Anything that pays, sends or deletes needs a test account and the user's OK.

## Security
- **Every Expo Router screen opens from a link.** List the files under `app/` (or `src/app/`), without `_layout`, `+` files and folder names in parentheses; fill in `[id]`. Logged out, open each: `xcrun simctl openurl booted "<scheme>://<route>"` (accept the iOS prompt; Android: `references/security.md` section 9). Try with the app open and closed. Private screens need `Stack.Protected` or a redirect; the server still has to refuse. (S + D)
- **What a link can put on the screen.** Search `useLocalSearchParams`. A WebView that loads a URL from a parameter shows any site inside the app. On a screen that pays or sends, open a link whose name and id do not match: the screen must show what the server returns for that id, not the text in the link. (S + D)
- **Logout leaves state outside React.** Module variables (`let token`), the store and query caches survive a navigation to the login screen. Search for reset actions that nobody dispatches. Log out as A, log in as B without closing the app: nothing of A's is shown or sent. (S + D)
- **A context read above its provider** returns the default value with no error: a "clear on logout" call can do nothing. List who calls each `useContext` hook and compare with the order of providers in the root layout. (S)
- **What the shipped bundle contains.** In the store build (`main.jsbundle` in the `.app`, `assets/index.android.bundle` in the APK): `grep -aoE 'pk_test_|sk_(test|live)_|<dev host>|<dev tool>' <bundle> | sort | uniq -c` (works on Hermes bytecode). `npx expo export` reads the local `.env`, so its hits are leads. (S)
- `AsyncStorage` is not encrypted: session tokens belong in the Keychain or Keystore. `console.log` still reaches the device log in release unless the build removes it; check with `references/security.md` section 8. (S + D)

## Stability
- **Gesture buttons that fire twice.** Look for a gesture still enabled after it completes, a `setTimeout` before the call that nobody cancels, and animation callbacks that ignore `finished`. Repeat the gesture during the animation and again while the request is pending; count requests: one. A late loading overlay is not a guard. (S + D)
- **Route parameters parsed while rendering.** `JSON.parse(param)` throws when the parameter is missing. Open the route without it: an error screen or a redirect, not a crash. (S + D)
- **Start decided by a timer.** The first screen waits a fixed time and then checks the session. Delay the storage read by 1 s in a local build and start with a saved session: the user must not land on the welcome screen. (S + D)
- **Cleanup returned from an async function.** In `useEffect`, `return () => ...` inside an inner `async` function never runs, so listeners pile up. A finding only if the effect can run again (new dependencies or mount). (S)

## Performance
Record a baseline first (`references/checklist.md`, Performance). Without a measurement, report a lead, not a finding.
- **Fixed waits at launch:** `setTimeout` around `SplashScreen.hide` or `hideAsync`. Measure the launch with and without it. (S + M)
- **Long content:** `ScrollView` with `.map` draws every item, and index keys mix up rows when items are inserted at the start or removed. Compare memory and dropped frames with 10 and 100 items. (S + M)
- **Requests repeated by an effect:** count the requests one user action causes. (S + D)

## Standards
- **Native config against real use.** Compare the built `Info.plist` and the merged Android manifest with `app.json` and the code: background modes, permissions and URL schemes that nothing uses. Store rules: `references/store.md`. (S)
- **Privacy manifest against requests.** An empty `NSPrivacyCollectedDataTypes` in an app that sends email, phone or contacts needs an explanation: compare with the app's own requests and the store's answers. SDKs declare theirs. (S)
- **After an SDK upgrade:** the Expo commands in `references/checklist.md` (Build health gates) and one launch of a **Release** build. Tests that cannot start are never "passed". (S + D)
- **Hundreds of `tsc` errors:** group them by code (`npx tsc --noEmit | grep -oE 'TS[0-9]+' | sort | uniq -c | sort -rn`). One setup error can hide the real ones. (S)

## Sources
Official pages read on 2026-12-29; open them again before citing one. docs.expo.dev: "Introduction to Expo Router" (every screen is deep linkable), "Protected routes" (client-side). reactnative.dev: "Security" (Async Storage is unencrypted; deep links). The rest is engineering practice from one real iOS app; Android not tried.

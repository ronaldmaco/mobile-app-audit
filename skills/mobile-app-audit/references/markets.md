# Rules that depend on the market

Read this when the user names countries or regions, or in mode E for an app published in more than one market. Store rules that apply everywhere are in `references/store.md`; this file only covers what changes with the place.

## How to report
- **Facts, not legal conclusions.** Write "fact found (evidence); rule X may apply in market Y; legal review". Never "illegal" or "non-compliant". Whether a law applies (company size, audience, revenue, exemptions) is not decided here.
- **Verified** is the fact in the app, server or console. The legal side is always "legal review".
- **Open the source again** before you cite a rule or a date, and record the URL and the day you read it. Page not reachable = mark the rule "unverified". Dates below only tell you what to look for.
- Name the markets each finding applies to. A finding with no market does not belong here.

Pages marked (Dec) were read on 2026-12-23, the rest on 2026-11-23.

## 1. Which markets (do this first)
Take the list from App Store Connect (Pricing and Availability) and Play Console (Countries/regions), or ask the owner. Do not infer it from the app's languages. Then grep for region logic: `Storefront`, `Locale.current.region`, `Locale.getDefault().country`, `simCountryIso`, server geo checks. Unknown list = every check below is "not verified".

## 2. Consent before tracking (EEA, UK)
**Rule.** Storing or reading information on the device needs consent first, unless it is strictly necessary for what the user asked for (ePrivacy Directive art. 5(3), eur-lex.europa.eu). The regulators' guidelines cover identifiers that apps collect, SDKs included (EDPB Guidelines 2/2023, edpb.europa.eu).

**Verify**
- Code: find where each analytics, attribution and ads SDK starts (`Application.onCreate`, `didFinishLaunching`, `ContentProvider` or manifest auto-init, `main.dart`, JS entry) and compare it with the consent callback. A start before the callback is the finding.
- Device: fresh install, proxy on, do not touch the consent screen: no request to those vendors and no advertising ID in any payload. Repeat after "reject", and after a restart.
- After accept, then withdraw in settings: the calls stop.

**False positives**
- UK: storage only for statistics to improve the service may not need consent, if that is its sole purpose, the user gets clear information and a simple free way to object, and the data is shared only with someone who helps improve the service (PECR Schedule A1 para 5, legislation.gov.uk, Dec). Ads and attribution are not covered.
- `IABTCF_TCString` in shared preferences / `UserDefaults` exists only with a TCF consent tool. Its absence matters only if the app serves personalised Google ads in the EEA, UK or Switzerland, where Google requires a certified one (AdMob Help, answer 13554020, Dec).
- The iOS tracking prompt does not replace this consent: the French competition authority said so (decision 25-D-02, autoritedelaconcurrence.fr; any appeal not checked).

## 3. Data rights beyond account deletion (EEA, UK, California)
**Rule.** Store rules cover deleting the *account*. Laws also cover access requests, data held without an account, and copies sent to others: GDPR arts. 12(3), 15, 17, 19 (eur-lex.europa.eu) and, in California, CCPA 1798.105 and 1798.130 (cppa.ca.gov).

**Verify**
- Follow the deletion path from the button to the server job. List every vendor that received user data and look for its deletion or reset call. No call and no server job = finding: "deletion stops at our server".
- Data without an account (device or analytics ids): is there any way to ask for its deletion?
- Privacy policy: opens from the app and the listing, logged out, and names a channel for access and deletion requests.
- Company outside the EU or UK: does the policy name a local representative (GDPR art. 27)? There are exemptions, so report only the fact.

Response deadlines (GDPR one month, CCPA 45 days, both extendable) are information for the owner; the app cannot show them. Passing the store's deletion rule does not close this check, and failing this check does not mean the store rule fails: report them apart.

## 4. Age signals (some US states, Brazil)
**Rule.** Some laws make stores or systems share an age category and expect the app to use it:
- Texas SB 2420 (capitol.texas.gov). Apple applies it to new Texas accounts since 2026-06-04 (developer.apple.com/news, 2026-06-03, Dec).
- Brazil Law 15.211/2025, in force since 2026-03-17 (planalto.gov.br, Dec): apps aimed at or likely used by minors must be able to receive the age information (art. 14); for content, products or services improper or prohibited for under-18s, self-declared age is not accepted (art. 9); loot boxes are banned in games aimed at or likely used by minors (art. 20).
- California AB 1043, starting in 2027: read only through a legislature committee analysis, not the statute. Open the statute before citing it.
- Other states keep being added: read Apple's news and Google's "Regional protections" page (developer.android.com) on the day.

**Verify**
- iOS: `DeclaredAgeRange` import and the entitlement ending in `declared-age-range` (`codesign -d --entitlements - App.app`), PermissionKit `SignificantAppUpdateTopic`, `AppStore.ageRatingCode`; the server handles the `RESCIND_CONSENT` notification.
- Android: the Google Play `age-signals` dependency (beta when read) and the code that acts on its answer.
- What the app does today: how it learns the age, whether a false birth year passes, and which features (chat with strangers, purchases, mature content) depend on it.
- Integration present: exercise it in the store's sandbox or test mode for a minor, an adult, no signal and consent withdrawn.
- Paid random rewards in code and Brazil in the list: compare with the loot-box answer in the age-rating questionnaire.

**Do not say the store requires it.** Google states that it "doesn't mandate the use of these features" (Play Console Help, answer 16569691, Dec); its "mandatory basis" describes when the API returns data. A missing signal is a fact for legal review.

## 5. Store account and listing fields per market
Ask for console screenshots or an export; do not change any field. A field you cannot see is "not verified", not "missing".

| Market | Field | Verify |
|---|---|---|
| EU, Apple | Trader status; without it apps are removed from the EU store (Upcoming requirements, Dec) | App Store Connect shows a status; for a trader, the EU product page shows the contact details. |
| **All, Google Play** | **Trader declaration by 2027-02-01**, for every active developer account wherever its apps are distributed; missing it "may trigger" update blocks and removal from Play globally (Play Console Help, answer 17594752, Dec) | The status in Play Console. Not declared = urgent future risk (`references/future-risk.md`). For the EEA and UK the page adds listing requirements from 2027-03-01. |
| China mainland, Apple | ICP filing number for some apps; declaration for AI services; security assessment for some features, such as end-to-end encrypted messaging | Status is not "ICP Filing Number Missing" or "Invalid"; compare the declarations with the features in the code. |
| Korea, Vietnam, Apple | Games: Korean rating number (GRAC) when the criteria are met; Vietnamese game licence | Field filled when the app is a game in that market. |
| EEA, UK, US, Apple | Regulated medical device declaration for health or medical categories, or frequent medical information | Declaration present when the category or the age-rating answers trigger it. |
| France, Apple | French encryption declaration when the app uses encryption outside the operating system | List non-system crypto (`otool -L`, dependency list) and ask the owner which exemption applies. A linked crypto library alone is not a finding. |

Sources for the Apple rows, except trader status: App Store Connect Help, "App and compliance information", "App and submission statuses" and "Export compliance documentation for encryption".

## Report block
```
Market(s) | Fact found (evidence) | Rule that may apply (source URL, read on) | Fact: Verified/Suspected | Date, if any | Owner: dev / console / legal
```
End with the markets and checks you could not verify, and why.

## Not covered
Other privacy laws (India, Vietnam, other US states), alternative payments and external links, online cancellation and withdrawal, accessibility laws, gambling, finance and medical licences. If the app touches one, say "not covered here, legal review"; do not answer from memory.

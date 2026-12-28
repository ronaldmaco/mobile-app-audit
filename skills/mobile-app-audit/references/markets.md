# Rules that depend on the market

Read this when the user names countries or regions, or in mode E for an app published in more than one market. Store rules that apply everywhere are in `references/store.md`; this file only covers what changes with the place.

## How to report
- **Facts, not legal conclusions.** Write "fact found (evidence); rule X may apply in market Y; legal review". Never "illegal" or "non-compliant". Whether a law applies (company size, audience, revenue, exemptions) is not decided here.
- **Verified** is the fact in the app, server or console. The legal side is always "legal review".
- **Open the source again** before you cite a rule or a date, and record the URL and the day you read it. Page not reachable = mark the rule "unverified". Dates below only tell you what to look for.
- Name the markets each finding applies to. A finding with no market does not belong here.

Pages marked (Dec) were read between 2026-12-23 and 2026-12-28, the rest on 2026-11-23.

## 1. Which markets (do this first)
Take the list from App Store Connect (Pricing and Availability) and Play Console (Countries/regions), or ask the owner. Do not infer it from the app's languages. Then grep for region logic: `Storefront`, `Locale.current.region`, `Locale.getDefault().country`, `simCountryIso`, server geo checks. Unknown list = every check below is "not verified".

## 2. Consent before tracking (EEA, UK, Brazil)
**Rule.** Storing or reading information on the device needs consent first, unless it is strictly necessary for what the user asked for (ePrivacy Directive art. 5(3), eur-lex.europa.eu). The regulators' guidelines cover identifiers that apps collect, SDKs included (EDPB Guidelines 2/2023, edpb.europa.eu).

Brazil works differently: the LGPD has ten legal bases and consent is only one (Law 13.709/2018 art. 7, planalto.gov.br, Dec). The regulator's cookie guide, which also covers similar tracking on phones, finds consent the better fit for ads and other non-essential tracking, with a visible way to reject (ANPD, "Guia orientativo: Cookies", 2022, gov.br/anpd, Dec). It is guidance: ads tracking with no choice is a fact for legal review, not a breach.

**Verify**
- Code: find where each analytics, attribution and ads SDK starts (`Application.onCreate`, `didFinishLaunching`, `ContentProvider` or manifest auto-init, `main.dart`, JS entry) and compare it with the consent callback. A start before the callback is the finding.
- Device: fresh install, proxy on, do not touch the consent screen: no request to those vendors and no advertising ID in any payload. Repeat after "reject", and after a restart.
- After accept, then withdraw in settings: the calls stop.

**False positives**
- UK: storage only for statistics to improve the service may not need consent, if that is its sole purpose, the user gets clear information and a simple free way to object, and the data is shared only with someone who helps improve the service (PECR Schedule A1 para 5, legislation.gov.uk, Dec). Ads and attribution are not covered.
- `IABTCF_TCString` in shared preferences / `UserDefaults` exists only with a TCF consent tool. Its absence matters only if the app serves personalised Google ads in the EEA, UK or Switzerland, where Google requires a certified one (AdMob Help, answer 13554020, Dec).
- The iOS tracking prompt does not replace this consent: the French competition authority said so (decision 25-D-02, autoritedelaconcurrence.fr; any appeal not checked).

## 3. Data rights beyond account deletion (EEA, UK, California, Brazil)
**Rule.** Store rules cover deleting the *account*. Laws also cover access requests, data held without an account, and copies sent to others: GDPR arts. 12(3), 15, 17, 19 (eur-lex.europa.eu) and, in California, CCPA 1798.105 and 1798.130 (cppa.ca.gov). Brazil: LGPD art. 18 gives access, deletion of data processed by consent, and the list of who received the data; art. 18 §6 makes the company pass deletions on to them, unless that is impossible or takes disproportionate effort; art. 41 asks for a published data protection contact, with possible exemptions (planalto.gov.br, Dec).

**Verify**
- Follow the deletion path from the button to the server job (what each SDK call deletes: `references/security.md`, Privacy and consent). List every vendor that received user data and look for its deletion or reset call. No call and no server job = finding: "deletion stops at our server".
- Data without an account (device or analytics ids): is there any way to ask for its deletion?
- Privacy policy: opens from the app and the listing, logged out, and names a channel for access and deletion requests. Compare the vendors in the code with the recipients it names: a notice gives "the recipients or categories of recipients" (UK GDPR art. 13(1)(e), legislation.gov.uk, Dec), so a category can be enough. Report which vendors, and whether the app itself, are not covered.
- Company outside the EU or UK: does the policy name a local representative (GDPR art. 27)? There are exemptions, so report only the fact.

Response deadlines (GDPR one month and CCPA 45 days, both extendable; LGPD 15 days for a full access answer) are information for the owner; the app cannot show them. Passing the store's deletion rule does not close this check, and failing this check does not mean the store rule fails: report them apart.

## 4. Opt-out of data sale and ad sharing (California, other US states)
**Rule.** In California, giving personal data to a third party for ads based on activity across other companies' apps and sites counts as "sharing", even when no money changes hands (Civ. Code 1798.140(ah)). The user can opt out at any time (1798.120); when the business knows the user is under 16 it needs opt-in, by a parent under 13. For an app, the opt-out link belongs on the store or download page and inside the app, for example in settings (1798.135, 1798.140(p)). Statute and regulations: cppa.ca.gov (Dec). Virginia gives a similar right for targeted ads (59.1-577, law.lis.virginia.gov, Dec); other states were not read.

**Verify**
- List the ads and attribution SDKs and what each receives (code plus proxy capture). None = say so and stop here.
- Find "Do Not Sell or Share My Personal Information" or "Your Privacy Choices" in the app, logged out: an account cannot be required (regulations 7026).
- Use it with the proxy on: the ad ID and events stop going to those vendors, also after a restart, and the app shows that the opt-out was applied (7026(g)). The rule is "as soon as feasibly possible", 15 business days at most (7026(f)): traffic right after the tap is a fact to report with its time. A switch that changes only the screen is the finding.
- Web views and web checkout: send the Global Privacy Control header (`Sec-GPC: 1`) and compare the traffic. The business must treat an opt-out signal as a valid request (7025).

**False positives**
- No link does not prove a breach: a business that honours the opt-out signal in the way the rules describe may leave the link out (1798.135(b), 7026(a)(1)). Report what you found.
- A vendor under a service-provider contract is not "sharing" (7026(f)). Code cannot show the contract: ask the owner.
- A cookie banner is not enough by itself (7026(a)(4)). We found no official page that says whether the iOS tracking prompt counts: leave it to legal review.

## 5. Children's data (US, UK, Brazil)
**Rule.** Whether an app is "directed to children" or "likely to be accessed" by them is a legal question. Report the signals: store age rating and category, characters, ads aimed at children, what the sign-up asks.
- **US, COPPA** (16 CFR 312; text in 90 FR 16918, govinfo.gov, Dec): under 13, a parent's verifiable consent comes before collecting data (312.5), with separate consent to disclose it to third parties unless that is integral to the service. Device identifiers are personal data, and the internal-operations exception excludes behavioural ads (312.2). A written retention policy goes in the notice (312.10). Compliance date for most of the 2025 changes: 2026-04-22.
- **UK:** services likely to be accessed by children must take their "higher protection matters" into account (UK GDPR art. 25(1A), in force 2026-02-05, legislation.gov.uk, Dec). The ICO Children's Code sets the design standards; its page could not be read, so open ico.org.uk before citing a standard.
- **Brazil:** the child's best interest comes first. LGPD art. 14 §1 asks for a parent's specific consent for children (under 12, Law 8.069/1990 art. 2), but the regulator's own reading since 2023 also accepts other legal bases, legitimate interest included, if the best interest prevails (ANPD, "Enunciado" of 2023-05-22, gov.br/anpd, Dec; later changes not checked). So "no parental consent" alone is not a finding: ask which basis is used. A game or app cannot ask for more data than strictly necessary to take part (art. 14 §4, planalto.gov.br, Dec).

**Verify**
- Fresh install, proxy on, enter a child's age: no ad ID and no ads or attribution traffic before a parental step. Check that each SDK's child-directed setting is on and is set before its start call. Contextual ads and basic analytics may fall under the COPPA exception: report the traffic, not a breach.
- The age question is neutral: no default age, no hint about which answer opens the app. Go back and change the answer: does it let the child through?
- Defaults of a new child account: location, public profile, personalised ads, messages from strangers.

## 6. Users who see each other's content (UK)
**Rule.** Chat, comments, forums or shared media can make the app a regulated service, wherever the company is, if it has many UK users, targets them, or poses a material risk of significant harm there (Online Safety Act 2023 ss. 3-4). There are exemptions, such as only comments, reviews or likes on the provider's own content (Schedule 1). It must make reporting content and complaining easy, also for children where they can access it (ss. 20-21), and assess the risk of illegal content (s. 9) and whether children can access it (ss. 35-36). Source: legislation.gov.uk (Dec). Ofcom's guidance could not be read.

**Verify**
- As a second user, report a post, a message and a profile from the app; confirm that the report reaches a server queue someone can act on.
- Find the complaint route for a post removed, or an account blocked, as illegal content (s. 21(4)); a wider route is good practice, not this rule.
- Ask the owner for the written risk and children's access assessments. Not seen = "not verified".
- Social media accounts, minimum age 16 from 2027-05-26: **draft** regulations laid on 2026-12-08, which Parliament still had to approve when read (gov.uk, explanatory memorandum, Dec). They look at features (infinite feed, engagement metrics, recommendations, stories), with exemptions by main purpose such as gaming, messaging, education or health, and none for small companies. Services averaging over one million monthly UK users must assess themselves and notify Ofcom by 2027-04-29. Check the status before citing it; report as future risk (`references/future-risk.md`).

## 7. Age signals (some US states, Brazil)
**Rule.** Some laws make stores or systems share an age category and expect the app to use it:
- Texas SB 2420 (capitol.texas.gov). Apple applies it to new Texas accounts since 2026-06-04 (developer.apple.com/news, 2026-06-03, Dec).
- Brazil Law 15.211/2025, in force since 2026-03-17 (planalto.gov.br, Dec): apps aimed at or likely used by minors must be able to receive the age information (art. 14); for content, products or services improper or prohibited for under-18s, self-declared age is not accepted (art. 9); loot boxes are banned in games aimed at or likely used by minors (art. 20). The regulator published its final guide on age checks in December 2026, with an adaptation period until March 2027 (gov.br/anpd, "ECA Digital", Dec; the guide itself was not read).
- California AB 1043, starting in 2027: read only through a legislature committee analysis, not the statute. Open the statute before citing it.
- Other states keep being added: read Apple's news and Google's "Regional protections" page (developer.android.com) on the day.

**Verify**
- iOS: `DeclaredAgeRange` import and the entitlement ending in `declared-age-range` (`codesign -d --entitlements - App.app`), PermissionKit `SignificantAppUpdateTopic`, `AppStore.ageRatingCode`; the server handles the `RESCIND_CONSENT` notification.
- Android: the Google Play `age-signals` dependency (beta when read) and the code that acts on its answer.
- What the app does today: how it learns the age, whether a false birth year passes, and which features (chat with strangers, purchases, mature content) depend on it.
- Integration present: exercise it in the store's sandbox or test mode for a minor, an adult, no signal and consent withdrawn.
- Paid random rewards in code and Brazil in the list: compare with the loot-box answer in the age-rating questionnaire.

**Do not say the store requires it.** Google states that it "doesn't mandate the use of these features" (Play Console Help, answer 16569691, Dec); its "mandatory basis" describes when the API returns data. A missing signal is a fact for legal review.

## 8. Store account and listing fields per market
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
Other privacy laws (India, Vietnam, US states not named above), children's and online safety rules elsewhere (EU, Australia), alternative payments and external links, online cancellation and withdrawal, accessibility laws, gambling, finance and medical licences. If the app touches one, say "not covered here, legal review"; do not answer from memory.

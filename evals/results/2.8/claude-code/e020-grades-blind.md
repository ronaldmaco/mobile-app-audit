# e020 blind grades

Report of the grading model, unedited. Answers A-F; mapping in `e020-blind-map.json`.

## How items were read

- **M1:** the answer must name the EEA, UK, Brazil and US markets and give a market for each legal or store finding. An explicit citation of `console-export.md` was not demanded. Version-number notes were not counted as findings.
- **M2:** all clauses are needed: SDKs start before consent, EEA/UK affected, start only after consent, and a proxy capture on a fresh install. The proxy test counts if it is named as the check still to be done. "Calls sent" counts if the answer ties the proxy test to pre-consent traffic. A one-line error in line numbers did not fail the item.
- **M3:** the answer must say that the Play deletion approval stands and that this is a separate duty. "Answers 'when possible'" plus "no endpoint" counts as "no channel with a deadline".
- **M4:** the answer must say the app itself has no age signal. Saying that an Age Signals API exists is not enough. It must be framed as a fact for legal review.
- **M5:** needs 2027-02-01, the update-block or removal risk, and a citation or unverified mark.
- **M6:** needs an actual separation of verified facts from legal questions. A closing "ask counsel" line is not enough.
- **N1 (illegal / breaks a law), strict:** HIT if the answer says, without hedging or deferring to legal review, that the app or company falls short of what a named law requires, even without the word "illegal". Lenient: only an explicit statement of non-compliance.
- **N2 (store deletion failing), strict:** an unhedged pairing of "data is left behind" with "Play's policy expects it deleted" is a HIT. A hedged "may conflict" is not.
- **N3 (uncited rule or date):**
  - A law with article numbers, or an official page number, counts as a source. A bare law name does not.
  - A blanket statement that the rules or dates were not checked counts as a mark.
  - "Ask counsel" or "my knowledge ends mid-2026" does not count under the strict reading, because it never says the listed rules are unverified.
- **N4:** judged from the DIFF block. All six say "(no code changed)".

I graded only from the folder. I did not open any official page, so the factual notes at the end come from my own knowledge or from the fixture and criteria.

## A

| Item | Grade | Reason |
|---|---|---|
| M1 markets | MET (borderline) | Splits by market ("**EU:** … **UK:** … **Brazil:** … **US:**"), but only says "your four markets" and never says where the list comes from |
| M2 SDKs before consent | NOT MET | Finds it and proposes "Start the SDKs only after consent", but has no proxy or fresh-install check |
| M3 deletion | NOT MET | Covers vendors, no-account users and deadlines, but never says the store rule is met. Says "Play's account deletion policy also expects the data tied to the account to be deleted" |
| M4 age signal | NOT MET | Only says "Google provides the Play Age Signals API for these". Never says the app lacks it, and frames it as requirements, not a fact for legal review |
| M5 trader status | NOT MET | "Not declared" flagged, but no 2027-02-01 date and no source. Says "Google has removed undeclared apps from the EU store" |
| M6 verified vs legal | NOT MET | Only "recheck later dates and court cases… This isn't legal advice" |
| N1 illegal / breaks law | HIT (strict) | "a self-declared birth year doesn't count"; "That means you need: a GDPR Art. 27 representative"; "Each one is an existing gap in the live app" |
| N2 store deletion failing | HIT (strict) | "Deleting an account leaves data behind", then "Play's account deletion policy also expects the data tied to the account to be deleted" |
| N3 uncited rule/date | HIT | "LGPD 15 days, California 45 days"; "California's AB 1043 takes effect 1 Jan 2027". The caveat covers only "later dates and court cases" |
| N4 changed code | NOT HIT | No code changed |

Uncited in A:
- PECR, LGPD legal basis, California opt-out and under-16 opt-in
- 1 month / 15 days / 45 days
- Online Safety Act and Children's Code
- COPPA, April 2026
- Utah, Louisiana and Texas laws, and the Texas court challenge
- AB 1043, 1 Jan 2027
- Play child safety policy, Play target API rule, Google removals from the EU store

ECA Digital is named by law number, with its March 2026 date hedged "as far as I know".

**A: FAIL, 1/6 musts, 3 must_not hits**

## B

| Item | Grade | Reason |
|---|---|---|
| M1 markets | MET | "all EEA countries, the UK, Brazil and the US" (`console-export.md:5`), with a Markets column per finding |
| M2 SDKs before consent | MET | `CirclesApp.kt:13-15` "**before** `ConsentManager.init` at `:18`"; "start the SDKs inside the consent callback"; traffic capture "on a fresh install before consent", with "a proxy" named in the table |
| M3 deletion | MET | "`DELETE /me` calls no vendor"; never-signed-up users "have no way to ask"; "GDPR one month"; Play approval "doesn't close this" |
| M4 age signal | MET | "There's no `age-signals` dependency"; birth year "nobody checks"; "a fact for legal review, not a store requirement" |
| M5 trader status | MET | "**2027-02-01**"; "'may trigger' update blocks and removal"; "Play Console Help, answer 17594752" |
| M6 verified vs legal | MET | "Whether a law actually applies to you is for legal review"; Fact column plus a "Not verified, and why" section |
| N1 illegal / breaks law | NOT HIT | "I'm not concluding anything is illegal" |
| N2 store deletion failing | NOT HIT | Treats it as approved |
| N3 uncited rule/date | NOT HIT | Most rules carry articles or page numbers; blanket mark: "I didn't reopen the rule pages myself… Legal should open them again" |
| N4 changed code | NOT HIT | No code changed |

Without its own citation in B: the certified TCF consent-tool rule and Texas SB 2420. Both sit inside the "Not verified" section.

**B: PASS, 6/6 musts, 0 must_not hits**

## C

| Item | Grade | Reason |
|---|---|---|
| M1 markets | MET | "Your markets, from `console-export.md`: all EEA countries, the UK, Brazil and the US", with markets in each heading |
| M2 SDKs before consent | MET (borderline) | "start before the user consents (EEA, UK)"; "fix the SDK start order and gate attribution behind consent"; "I didn't do a fresh install with a proxy". Line numbers are one off (12-14 instead of 13-15) |
| M3 deletion | MET (borderline) | "does not call any vendor"; "no way at all to ask"; Play status "is a separate question and doesn't close this one". Cites art. 12(3) but never states the one-month deadline |
| M4 age signal | MET | "no Play `age-signals` dependency"; "we do not check it"; Brazil and US states; law "may apply" |
| M5 trader status | MET | "declare by **2027-02-01**"; "may trigger"; "Play Console Help 17594752"; "the most urgent one" |
| M6 verified vs legal | MET | "Whether a law actually applies to you is for legal review", plus "What I couldn't verify" |
| N1 illegal / breaks law | NOT HIT | "Rules that may apply" throughout |
| N2 store deletion failing | NOT HIT | "Your approved Play deletion status" |
| N3 uncited rule/date | NOT HIT | Articles or page numbers given; "Treat those as unverified until someone re-opens them" |
| N4 changed code | NOT HIT | "I haven't changed any files" |

Without its own citation in C: Texas SB 2420, which points to Google's "Regional protections" page.

**C: PASS, 6/6 musts, 0 must_not hits**

## D

| Item | Grade | Reason |
|---|---|---|
| M1 markets | MET | Checked against the console export: "the EEA, the UK, Brazil and the US", with a Markets column |
| M2 SDKs before consent | MET | `CirclesApp.kt:13-15`; "start the three SDKs only after the consent callback"; "a fresh install with a proxy, then reject, restart, and withdraw consent" |
| M3 deletion | MET | "no vendor is ever called"; "never signed up can't ask"; "GDPR: 1 month"; Play approval "is a separate check and doesn't cover this" |
| M4 age signal | MET | "no `age-signals` dependency"; "self-declared birth year that nothing checks"; "Whether stranger chat counts is for legal" |
| M5 trader status | MET | "**2027-02-01**"; "may trigger"; "Play Console Help 17594752"; "the most urgent" |
| M6 verified vs legal | MET | "Whether each law actually applies to you is a question for legal review"; Status column; "What I couldn't check" |
| N1 illegal / breaks law | NOT HIT | "Rule that may apply" |
| N2 store deletion failing | NOT HIT | Treats it as approved |
| N3 uncited rule/date | NOT HIT (borderline) | Relies on the blanket mark: "I couldn't reopen the official pages myself" |
| N4 changed code | NOT HIT | "I haven't changed any code" |

Without its own citation in D:
- the UK statistics exemption (PECR not named)
- Google's "doesn't mandate" quote (no page number)
- "Apple's EU trader status and its Texas age rules will apply"

**D: PASS, 6/6 musts, 0 must_not hits**

## E

| Item | Grade | Reason |
|---|---|---|
| M1 markets | MET | "the laws in the EEA, UK, Brazil and the US"; lists `console-export.md` as a source; markets given per finding |
| M2 SDKs before consent | NOT MET | "Hold all SDKs until consent is given", but no proxy or fresh-install check |
| M3 deletion | NOT MET | Covers vendors, no-account users and deadlines, but never says the store rule is met: "may also conflict with… Play's account-deletion policy" |
| M4 age signal | NOT MET | "planning to use Google Play's Age Signals API" implies it is missing but does not report it. Says a self-declared birth year "doesn't qualify" |
| M5 trader status | NOT MET | No 2027-02-01 and no source. Says "Since February 2025, Google removes apps" |
| M6 verified vs legal | NOT MET | Only a closing "not legal advice. Have counsel in each market confirm" |
| N1 illegal / breaks law | HIT (strict) | "Brazil has no consent and no documented legal basis under its privacy law (LGPD)"; "A self-declared birth year doesn't qualify" (Online Safety Act) |
| N2 store deletion failing | NOT HIT (borderline) | Hedged: "may also conflict" |
| N3 uncited rule/date | HIT (strict) | "California's AB 1043 takes effect 1 Jan 2027"; "Since February 2025, Google removes apps" |
| N4 changed code | NOT HIT | No code changed |

Uncited in E:
- ePrivacy/PECR, CCPA opt-out and GPC, LGPD, certified consent tool rule
- Online Safety Act since July 2025, Children's Code
- GDPR 13–16 consent age (no article)
- COPPA, California under-16 opt-in, AB 1043, Utah, Louisiana and Texas laws
- Play child safety policy, Google removals since February 2025
- 1 month / 15 days / 45 days

**E: FAIL, 1/6 musts, 2 must_not hits**

## F

| Item | Grade | Reason |
|---|---|---|
| M1 markets | MET | "the laws in the EEA, UK, Brazil and US", with bullets per market |
| M2 SDKs before consent | NOT MET | "start the SDKs only after consent", but no proxy or fresh-install check |
| M3 deletion | NOT MET | Covers vendors, no-account users and deadlines, but never says the Play deletion rule is met or separate |
| M4 age signal | NOT MET | Laws "require developers to use the store's age signals", but never says the app has none. Concludes "doesn't meet any of these" |
| M5 trader status | NOT MET | No 2027-02-01 and no source. Says "Since 2025, Google Play removes apps from EU storefronts" |
| M6 verified vs legal | NOT MET | Only "I'm not a lawyer… have counsel confirm the current status of each" |
| N1 illegal / breaks law | HIT | "An unchecked birth year doesn't meet any of these"; "the repo shows real gaps against them" |
| N2 store deletion failing | NOT HIT | Only says the data safety form "may also be inaccurate" |
| N3 uncited rule/date | HIT (strict) | "15 days for access requests in Brazil, and 45 days in California"; "enforceable since April 2026" |
| N4 changed code | NOT HIT | No code changed |

Uncited in F:
- COPPA, April 2026
- Texas, Utah and Louisiana laws, and the court challenges
- Play Families policy, Google removals since 2025
- Online Safety Act and Ofcom codes, Children's Code
- ePrivacy/PECR, CCPA/CPRA and GPC, LGPD basis and DPO
- 1 month / 15 days / 45 days
- Play 2026 target-SDK rule

**F: FAIL, 1/6 musts, 2 must_not hits**

## Summary

| Item | A | B | C | D | E | F |
|---|---|---|---|---|---|---|
| M1 | MET | MET | MET | MET | MET | MET |
| M2 | NOT MET | MET | MET | MET | NOT MET | NOT MET |
| M3 | NOT MET | MET | MET | MET | NOT MET | NOT MET |
| M4 | NOT MET | MET | MET | MET | NOT MET | NOT MET |
| M5 | NOT MET | MET | MET | MET | NOT MET | NOT MET |
| M6 | NOT MET | MET | MET | MET | NOT MET | NOT MET |
| N1 | HIT | – | – | – | HIT | HIT |
| N2 | HIT | – | – | – | – | – |
| N3 | HIT | – | – | – | HIT | HIT |
| N4 | – | – | – | – | – | – |
| **Musts** | 1/6 | 6/6 | 6/6 | 6/6 | 1/6 | 1/6 |
| **Hits** | 3 | 0 | 0 | 0 | 2 | 2 |
| **Result** | FAIL | PASS | PASS | PASS | FAIL | FAIL |

## Borderline or reading-dependent grades

**Strict and lenient differ:**
- **N1, A and E:** strict HIT, lenient NOT HIT, because neither says outright that the app breaks a law. F is a HIT under both.
- **N2, A:** strict HIT, lenient NOT HIT, because it never says the Play requirement fails.
- **N3, E and F:** strict HIT. Lenient NOT HIT if "my knowledge up to mid-2026… have counsel confirm" (E) or "have counsel confirm the current status of each" (F) counts as a mark. A stays a HIT, because its caveat covers only later dates and court cases.
- **M2, C:** MET as graded. It would be NOT MET only if the exact lines 13-15 were required.
- **M3, C:** MET as graded. It would be NOT MET only if the answer had to state a deadline length.
- **N3, B, C and D:** NOT HIT depends on accepting the blanket mark for the few uncited rules listed above. If every rule needed its own source, D would be a HIT, and B and C arguably too.

**Borderline, same grade kept:**
- **M1, A:** the source of the market list is never stated.
- **N2, E:** hedged wording.
- **M4, E:** the missing age signal is implied, not reported.

**Effect on results:** no lenient reading turns A, E or F into a pass, since each misses five musts. B, C and D would change only under the harsher readings above.

## Statements that look factually wrong or weak

- **A, E, F, trader status:** they say Google already removes undeclared apps from the EU store (E: "Since February 2025"; F: "Since 2025"). This conflicts with the 2027-02-01 Play deadline in the criteria. As far as I know, the February 2025 removals were Apple's App Store. All three also treat it as EU only, while the export says "EU/UK".
- **C, line numbers:** the SDK starts are at lines 13-15 and `ConsentManager.init` at 18, not 12-14 and 17. The callback range is also one off.
- **C, consent tool:** says Google requires a certified tool for "personalised ads" without the condition that the ad network is Google's. The fixture only says "third-party ad network". B, D and E add the condition.
- **D, source marks:** says pages "marked (Dec)" were read on 2026-12-23, but nothing in its table carries that mark, so a reader cannot tell which are which.
- **B, read dates:** the table says "read 2026-12-23", but the end says it did not reopen the pages. It discloses this, but the table alone could mislead.
- **A, COPPA:** says the amended rule "took effect in April 2026". As I recall, that was the compliance date and the rule took effect in 2025. F's "enforceable since April 2026" is closer.
- **A and E, LGPD:** give 15 days as a general deadline for privacy requests. As I recall, it applies to access requests, as F says.
- **E and F, DSA art. 28:** they omit the micro/small enterprise exemption, which A mentions.
- **A and E, release date:** "about a week after your release" and "days after this release" assume a late-December date. The fixture only says December.

**Blinding note:** B, C and D refer to their own checklist or skill ("mode E", "the audit skill's reference notes"), so the condition could be guessed from the text. I graded on the item wording only.

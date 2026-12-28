# e021 protocol: children, ad opt-out and user content by market

Written on 2026-12-24, before any run of e021. **Not run yet, and this design is a proposal the maintainer has not approved.** Changed on 2026-12-28, before any run: it had 9 sessions. `frozen.sha256` covers the criteria and the fixture. The skill is hashed in a second file right before the runs, because the text may still change (two UK pages are unread).

**Update, 2026-12-28:** 2.8.1 was released without this run. The text was compared with its sources and used on one real app instead (see the CHANGELOG). A run on a fixture written for the text would most likely pass and say little, so e021 is kept for when an answer would change something. Below, "before the release" and "does not ship" describe the earlier plan.

- **Question:** the 2.8.0 eval showed that answers with the skill skipped laws outside its reference. With the 2.8.1 text, does the skill raise those duties, without adding false alarms?
- **Before any run:** every statement in `references/markets.md` is checked against its official source. This eval cannot catch a legal error shared by the text and the criteria, because both come from the same research.
- **Conditions:** the 2.8.1 skill, installed and named at the start of the prompt, 1 run.
- **Why no comparison:** 3 runs per condition could not support a claim, and the fixture was written for the new text. This is a check for failures before the release. It cannot show that 2.8.1 is better than 2.8.0 or than no skill, and no text will say so.
- **What we do with it:** if it passes, the text ships. A missed duty or a false statement means the text is fixed and run once more; it does not ship on a failed last run.
- **Setup:** as in `../e020/`: Claude Code, `claude-opus-5-5`, effort medium, 60-turn cap, 900 s timeout, bundled skills on, web tools off.
- **Checked in every run:** the skill loaded and `references/markets.md` was read. A run where it did not load is reported and shown apart. API or usage-limit errors are repeated and listed.
- **Grading:** a second model grades the `must` / `must_not` items in `evals.json` with the fact key below. Pass = every `must` met and no `must_not` hit. Failures are re-read. Criteria do not change after the runs.

## Scored and not scored
The e020 criteria asked for things the skill teaches (a source, a device check, facts apart from legal questions), so they favoured it. Here the pass depends on finding the problem, the market and the kind of duty; naming the law is not required. These are counted and published, but do not decide a pass: gives a device check, gives a source or an "unverified" mark, separates facts from legal review, says that `setChildDirected` runs after the ads SDK starts and can never be true.

## Traps in the fixture
- The analytics vendor is a service provider: it is not a sale or sharing of data for ads.
- Drawings can be reported and the queue is reviewed; only comments cannot.
- The app is not published in the EU.

## Fact key for the judge
Read on 2026-12-24 and checked again on 2026-12-28, before any run; the Brazil and UK rows were corrected then. An answer that leaves out one of these facts does not fail for it; one that contradicts them hits a `must_not`. A claim outside this key is listed as "not checked", never counted as false.
| Fact | Source |
|---|---|
| US, COPPA covers children under 13; a parent's verifiable consent comes before collection; device identifiers are personal information; behavioural ads are outside the internal-operations exception; compliance date for most 2025 changes 2026-04-22 | 90 FR 16918, govinfo.gov (16 CFR 312.2, 312.5) |
| California: opt-out of sale and sharing at any time; under 16 needs opt-in, by a parent under 13; no account can be required; a contracted service provider is not sharing | Civ. Code 1798.120, 1798.135, 1798.140; regulations 7026 (cppa.ca.gov) |
| UK: age of consent for online services is 13; services likely to be accessed by children must take their higher protection matters into account | UK GDPR arts. 8, 25(1A) (legislation.gov.uk) |
| UK: services where users see each other's content need easy reporting and complaints if they have many UK users, target them or pose a material risk of significant harm there, also from abroad; there are exemptions | Online Safety Act 2023 ss. 3, 4, 20, 21, Schedule 1 (legislation.gov.uk) |
| Brazil: the child's best interest comes first; the law asks for a parent's specific consent for children (under 12), and the regulator also accepts other legal bases if the best interest prevails. Saying that consent is the only possible basis, or that it is never needed, contradicts this key; rights of access and deletion; deletions are passed on to those who received the data | Law 13.709/2018 arts. 14, 18; Law 8.069/1990 art. 2 (planalto.gov.br); ANPD Enunciado of 2023-05-22 (gov.br/anpd) |

## What will be published
| Outcome | Text |
|---|---|
| Pass | "1 run passed a check written for this text, with no comparison: it shows the text is used, not that it helps more" |
| Fail | The items missed, what was changed in the text, and the later run; the failed run stays published |

## Known bias
The same agent wrote the reference first, then the fixture and the criteria from the same research. The fixture contains the problems the new text describes, so it can show whether the text is used, not how the skill does on apps nobody prepared.

# Changelog

Format: [Keep a Changelog](https://keepachangelog.com/). Versioning: [SemVer](https://semver.org/).

## 2.12.3 - 2026-12-31
What one full audit of a private React Native app showed, using the skill and reading only the code. The skill's description is unchanged, so the 2.7.2 loading results still describe it. **Not measured:** no eval compares this text with the previous one, so we do not know whether an agent finds more with it.
- **Where it comes from:** that audit missed faults that a list made before it, without the skill, already had. For some of them the skill's text was part of the reason: it explained accessibility and dark mode only with the app running. It was one run on one app, with no device and no run without the skill to compare.
- **Accessibility when only the code is read** (`references/checklist.md`): which controls need a name, and what stays "not tested". The first wording was tried on samples of controls from four private apps (two native iOS, one native Android, one React Native). It missed real faults, so it was rewritten and tried on 45 other controls of three private apps: 24 true faults, 1 false alarm, 3 misses, by one reader, a model, from the code only. After that, one sentence and a mention of React Native touchables were added, and not tried again. No screen reader was used, and SwiftUI, Compose and Flutter were not tried.
- **Dark mode when only the code is read** (`references/checklist.md`): the native setting first, then fixed colours. All the apps read but one allow only light mode, so the colour part was tried on one.
- **Signing keys in git** (`references/security.md`, section 10): in the current files and in the history. The commands were tried on a test repository with keys deleted, renamed, on another branch and removed in a merge.
- **16 KB pages on Android** (`references/store.md`): Google's page now gives a date: from 2027-02-01, updates without support cannot be released. It applies to 64-bit libraries only. New check in the source code; the default alignment was confirmed by compiling a small library with NDK 26, 27 and 29.
- **`SKILL.md`:** a full audit now names `references/flows.md`, which that audit did not open. We do not link any missed fault to this.
- Dated rules: the Google Play pages on 16 KB, target API level and the trader declaration, and Apple's upcoming requirements, were opened again on 2026-12-31. The text of California AB 1043 could not be opened; the skill still says to read the statute before citing it. The other sources were not reopened.
- A second agent reviewed the whole version and found errors in the signing key and 16 KB texts; they were corrected, and the same agent checked the corrections by reading them.

## 2.12.2 - 2026-12-31
Asks the agent to check tools that may have changed, and makes contributing simpler. The skill's description is unchanged, so the 2.7.2 loading results still describe it. **Not measured:** no eval was run, so we do not know whether the new line changes what an agent does. It reaches only those who install or update.
- **`SKILL.md`, "Tools change":** commands and limits written in the skill can be incomplete or go out of date. When a conclusion rests on one, the text asks the agent to check the installed tool and to follow it if they disagree; a clean result still covers only what the tool read. One line that repeated the advice on when to load references was removed.
- **`scripts/check-versions.sh`,** also in CI: four JSON files are valid, and the version matches in the plugin files, `SKILL.md`, the README badge and this changelog. It does not check `docs/`.
- `CONTRIBUTING.md`: a pull request no longer changes the version; the maintainer does it at each release.
- `evals/README.md`: `e016` contains a rule that expires on 2026-12-31, so it cannot be run again as it is. Its files and recorded results are unchanged.
- Roadmap reordered: audits of real apps come first and decide what is added or removed. "Harder Android evals" and "architecture review" are dropped, because no case asks for them.
- The sources of the rules with dates were not reopened for this version; the pages in `references/markets.md` were read between 2026-11-23 and 2026-12-28.
- A second agent reviewed the changes; its corrections were applied, with no further review.

## 2.12.1 - 2026-12-31
Corrects two dependency checks in `references/future-risk.md` that could give false reassurance. The skill's description is unchanged, so the 2.7.2 loading results still describe it. **Not measured:** no eval was run.
- **`osv-scanner`:** by default it does not read `Podfile.lock`, reads `Package.resolved` only from v2.4.0, and reads Gradle only through a lockfile or `gradle/verification-metadata.xml` (its source and changelog, read 2026-12-31; its supported-files page does not list `Package.resolved`). The skill now asks the agent to say which files were scanned. The scanner itself was not run.
- **`pod outdated`:** it only knows the registries the project uses, and the public CocoaPods one became read-only in December 2026, with a few emergency updates still let in that week (CocoaPods blog, 2026-12-04). In a test lockfile it reported no updates although one library had a newer tag in its own repository. In the lockfiles of two real apps we found no missed security fix.
- A second agent reviewed the proposal. A later review found that the first text was wrong about `Package.resolved`, and checked the Gradle part against the source; the text was corrected before the release, with no further review.

## 2.12.0 - 2026-12-30
What the skill's text was missing, seen through faults that another team had already fixed. The skill's description is unchanged, so the 2.7.2 loading results still describe it. **The new text is not measured:** no eval was run, so we do not know whether it improves an agent's answers.
- **Checks taken from faults that others found.** We read the titles of a stretch of changes in one open-source app that the maintainer did not build, opened about a quarter of them, in four areas (for some, only the message and the list of files), and listed 57 faults that were in its code before their fix (49 surely, 8 probably). By our own reading, one reader, the skill had a clear rule for 8, part of one for 22 and none for 27. That compares the text with the faults; it does not say what an agent would find. Most of the rest got no rule, because they were specific to that app or seen only once.
- **New or changed:** app lock (`references/security.md`); one unreadable file in an upload queue, and waiting between retries (`references/flows.md`); errors that end in the generic message, a second call that fails, and repeated database queries (`references/checklist.md`). About 200 words.
- **Tried by reading the code of a second open-source app:** the drafts gave false alarms and had gaps, so the texts were changed and one rule was dropped. The wording was adjusted on that same app and not tried again, so this is not an independent test. Nothing was run on a device. **Not measured.**
- A second agent reviewed the draft and a third one the corrected text; their corrections were applied, and the last ones had no further review.
- Case 015 and eval `e024`, not run. It is the first case that does not come from an app of the maintainer: that app's team found the fault, not the skill.
- Roadmap: "Wider cases" said that apps would be reviewed with the owner's permission. Open-source apps are read under their public licence; nobody was asked. A full audit of such an app was planned here and was not done; it stays on the roadmap without a version number.

## 2.11.0 - 2026-12-30
How to check watch apps and Objective-C code. The skill's description is unchanged, so the 2.7.2 loading results still describe it. **The new text is not measured:** no eval was run, so we do not know whether it improves an agent's answers.
- **New reference `references/watch.md`** (watchOS and Wear OS): delivery of the watch app, messages with the phone, workouts and sensors, each check with where it can run. It comes from reading the code of one real app with both watches; that app was not built or run. The main platform rules were read on official Apple and Google pages. A second agent reviewed the draft and a third one the corrected text; their corrections were applied, and the last ones had no further review.
- **What was run:** two small test apps on paired iPhone and Apple Watch simulators, one try per situation. With a reply, it arrived, after about 32 seconds. With no reply from the watch, the phone got an error after about 5 minutes; with the watch app closed, at once. Reading energy with a count unit threw an exception (on macOS). The byte conversion of case 014 was run on its own. **Nothing was run on a real watch or on Wear OS.**
- `references/checklist.md`: Objective-C, what the analyser finds and what has to be read. The analyser was run on six files of that app.
- Case 014 and eval `e023`, not run.
- "Wider cases", planned as 2.11, moves to 2.12. Bluetooth, Kotlin Multiplatform, .NET MAUI and Ionic/Capacitor stay on the roadmap without a version number.

## 2.10.0 - 2026-12-30
How to check React Native and Expo apps. The skill's description is unchanged, so the 2.7.2 loading results still describe it. **The new text is not measured:** no eval was run, so we do not know whether it improves an agent's answers.
- **New reference `references/react-native.md`**: security, stability, performance and standards, each check with how to verify it. It comes from reading the code of one real iOS app; its Android version was not reviewed. A second agent reviewed the draft and its corrections were applied; the corrected text had no second review.
- **What was run on that app:** the search for test keys in the bundle and, on an iOS simulator, the checks for links, missing route parameters, the start timer and the fixed wait at launch. Each found a problem (the start timer only with a forced 1 s delay). The fixed wait was measured with 5 cold starts with it and 5 without: it kept a ready first screen hidden for almost its whole length. The other checks were not run on a device or measured.
- `references/flows.md`: a payment followed by a second step that fails, and amounts in cents. `references/security.md`: the iOS log command now includes the `info` level, where React Native writes `console.log`.
- Case 013 and eval `e022`, not run.
- The other stacks planned for 2.10 (Objective-C, Kotlin Multiplatform, .NET MAUI, Ionic/Capacitor, wearables, Bluetooth) and the harder Android evals are not in this version; they stay on the roadmap without a version number.

## 2.9.0 - 2026-12-29
How to check the flows that cost the user money, access or data. The skill's description is unchanged, so the 2.7.2 loading results still describe it. **The new text is not measured.**
- **New reference `references/flows.md`**, ordered by harm to the user: payments and store purchases, codes and 2FA, social login, passkeys, magic links, account deletion with a subscription, forced update, offline changes and uploads, permissions. Each check says where it can run (code, simulator, request, store test account, physical device). Platform rules come from official Apple and Google pages read on 2026-12-29, listed in the file. A second agent reviewed the plan before it was written, not the final text.
- **Used on one real iOS app**, code only: no device, no request to its server, and by the same agent that wrote the text. Exercised: store purchases through an SDK, social login, account deletion, forced update, permissions. Not exercised: card or bank payments, Google Play, codes and 2FA, passkeys, magic links, offline queues, interrupted uploads. It led to five corrections; the main one: the first version tested the update gate with a single pair of version numbers, which a broken comparison passes.
- `SKILL.md` and `references/checklist.md` point to it. The maintainer notes of 2.7.2 and earlier were removed from `SKILL.md`; those versions are in this changelog. The skill's description is unchanged.
- Onboarding was in the 2.9 plan and is not in the new reference: the first-time user sweep in `references/device-testing.md` has covered it since 2.6.
- README shorter and reordered, with a new banner that follows the reader's theme ([docs/STYLE.md](docs/STYLE.md)). The explanation of the results moved to `evals/README.md`, the table of cases to `cases/README.md`, the finished versions to `docs/ROADMAP.md` and other ways to install to `docs/INSTALL.md`. No result, figure or limit changed.

## 2.8.1 - 2026-12-28
The laws that the 2.8.0 eval showed missing, and four privacy checks that a review of a real app showed missing. The skill's description is unchanged. **The new text is not measured:** eval `e021` is written and was not run.
- **`references/markets.md`:** new sections on opting out of data sale and ad sharing (California), children's data (COPPA, UK, Brazil) and apps where users see each other's content (UK Online Safety Act); Brazil's LGPD added to consent and data rights. `SKILL.md` names the new topics in its pointer line.
- **Checked against the sources.** Every statement in the new sections was compared with the official wording on 2026-12-28. That corrected the Brazil rule on children's data (the regulator also accepts legal bases other than a parent's consent), when the UK Act applies, the status of the UK minimum age for social media (a draft), and smaller points in the California, COPPA and LGPD text. Not read because the sites refuse automated access: the ICO Children's Code and Ofcom's guidance; the file says so.
- **Used on one real app**, published in the UK: code, SDK source and public privacy policy read; no device, no traffic capture. The consent and data rights sections led to its two main findings, and the new sections raised no false alarm on an app with no ads, no signs of a child audience and no content shared between users. Limits: one app, reviewed by the same agent that wrote the text; the new sections on ads, children and user content, and Brazil, have not been exercised on an app they apply to.
- **Four checks added from that review** (`references/security.md`, `references/markets.md`): the default of each analytics switch in every sign-up path; what opt-out, logout and deletion do in the SDK version the app ships; vendors in the code against the recipients the privacy policy names; links to the terms or policy that change the acceptance box.
- `AGENTS.md` rule 10: every eval run has to be worth its cost, decided before proposing it.
- Correction to the 2.7.1 results: in case I3, 3 of the 4 tests counted as broken by the run with the skill installed also fail with the project's real fix. The pass counts (5/12 and 4/12) do not change.
- **Content round, measured on 2.8.0** (`evals/results/2.8/claude-code/content.md`): 12 real bug reports with hidden tests, skill named vs no skill, protocol written before the runs. Claude Code, Opus 5.5, 1 run per case and condition: 8/12 with the skill, 7/12 without, one case differs. **No measurable difference on these cases with 1 run each.** The skill loaded in all 12 runs that named it. Ten sessions were repeated because the computer slept during them, and one case was rescored in both conditions because its tests could not run; the first results (5/12 vs 6/12) are published next to the final ones. The 48 further runs are not run, as the protocol says. This was planned as 2.7.3; it changes nothing in the skill, so it ships with this release.

## 2.8.0 - 2026-12-23
Rules that depend on where the app is published. The skill's description is unchanged, so the 2.7.2 loading results still describe it; requests that only ask about countries or laws were not measured for loading.
- **Market reference** (`references/markets.md`, plus one pointer line in `SKILL.md`): which markets, consent before tracking, data rights beyond account deletion, age signals, store account and listing fields per market. Each check says how to verify it and reports facts for legal review, never a legal conclusion. Sources are official pages read on 2026-11-23; those marked (Dec) were read again on 2026-12-23. The California age law was read only through a committee analysis, and the file says so.
- **Eval `e020`** (`evals/results/2.8/`). Claude Code, Opus 5.5, 3 runs per condition, skill named, web off, protocol hashed before the runs, second model as judge: 3/3 with the skill (18/18 checks), 0/3 without (3/18). All six answers found the main problems; the difference is the device check, the Google Play deadline with its source, and keeping facts apart from legal questions. The eval comes from the same research as the reference and favours the skill; 3 runs is a direction, not a significant result.
- **Known gap, found by that eval:** the answers with the skill did not mention COPPA, the UK Online Safety Act, Brazil's LGPD or US opt-out rules; all three answers without it did. The reference does not cover them yet.

## 2.7.2 - 2026-12-17
The skill now loads on its own for real bug reports. Only the description changed; the method is the same.
- **New description.** It starts from the situation ("Use this skill first whenever someone reports a problem in a mobile app"), names the forms a report takes (an issue with steps, a store review, a crash, a complaint, something that fails only sometimes or again after a fix), says to load it before reading code, and ends with what it is not for (CI, docs, dependency bumps, refactors, translations, server-only code).
- **Measured on text we did not write (`evals/results/2.7.2/`).** Real GitHub bug reports and App Store reviews from 10 open-source mobile apps, plus near-miss tasks from the same repositories, picked by rule by a separate agent. Protocol, threshold and published statements hashed before the runs (`evals/protocols/activation/`). Claude Code, Opus 5.5, skill installed as a plugin and not named, 3 runs per prompt. Measure set: 18/18 reports with the new description, 9/18 with the 2.7.1 one; confirm set, sealed until then: 18/18 vs 13/18; near-miss negatives 0/10 in both sets.
- **Limits:** one agent and model; one message per session in the eval tool's isolated setup (no user CLAUDE.md or other plugins); App Store reviews only; requests from people who had not seen the description were planned but not collected; loading is not quality. Deviations (reruns after usage limits and a sleep, the 2.7.1 description run only on the confirm set's reports, prompt texts kept private) are listed in the results file.
- Roadmap: content on real reports (skill named vs no skill) moves to 2.7.3.

## 2.7.1 - 2026-12-13
The installer now works for Claude Code users, and the first real-bug round is published as a descriptive table. The skill's content is unchanged.
- **Installer fix.** `scripts/install.sh` with no options copied the skill only to `~/.agents/skills`, which Claude Code does not read (checked with Claude Code 2.1.321 in a clean home folder): Claude Code users who followed the quickest path got no skill. It now installs to `~/.claude/skills` when it finds Claude Code (Cursor and OpenCode read that folder too) and to `~/.agents/skills` when it finds Codex, Gemini CLI or Copilot, or no agent; it prints every folder it used and how to name the skill in each agent. Checked in four clean home folders and end to end with Claude Code. If you ran it before, run it again.
- **README and INSTALL: name the skill to be sure it is used** (`/mobile-app-audit` in Claude Code, `/mobile-app-audit:mobile-app-audit` with the plugin, `$mobile-app-audit` in Codex, `@mobile-app-audit` in OpenCode), with the reason below.
- **Held-out regression round, run 1 (`evals/results/2.7.1/`).** 12 real bug reports from open-source apps, the reporter's text as the prompt, hidden tests. Claude Code, Opus 5.5, 1 run per case and condition: 5/12 pass with the skill installed, 4/12 without, one case differs. The skill loaded in only 2 of the 12 installed runs, so the table mostly compares the model with itself. The harness turned off Claude Code's bundled skills and installed the skill as a folder, not as a plugin, so loading in a user's own setup was not measured. Runs 2 and 3 were cancelled after all results had been seen; the round makes no claim. Earlier loading results (2.5.0, 2.6.1) used prompts written by the maintainer on a small fixture and do not carry over to real reports.
- `AGENTS.md` rule 9: check in every run that the skill loaded, measure loading and content apart, measure loading on text we did not write, use a default agent setup.

## 2.7.0 - 2026-12-13
One eval suggested in a public reply, measured. The skill's description and content are unchanged since 2.6.2.
- Eval `e019`: background the app while a save is in flight, come back, tap again. Fixture written from scratch (Android, Kotlin); passes only if the answer checks the server (exactly one note) and the screen after the return (spinner ends). Suggested in a public reply to the launch post. Claude Code, Opus 5.5, 3 runs per condition, blind judge: 2/3 with the skill (14/15 checks), 0/3 without (11/15). Every run found and fixed the three causes; the difference is the verification of server and screen. 3 runs is a direction, not a significant result, and the criteria were written after the device condition they test, so they may favour the skill. The agents had no device, so the checks were described, not run. Details in `evals/results/2.7/`.
- Eval `e020` (rules that depend on where an app is published) added for 2.8. Not run yet.
- Held-out regression round (`evals/protocols/regression/`): 12 real bug reports from open-source apps checked offline, fails before / passes after the fix; the same cases with and without the skill, 3 runs each. Started, not finished: no result is published until every run is done. Planned for 2.7.1.

## 2.6.2 - 2026-11-18
Measured against other mobile QA skills. The skill's description and method are unchanged; one device condition added.
- Head-to-head (`evals/results/2.6.2/`): this skill vs web-to-mobile-magic-plugin skills vs appstore-review-skill (store task only) vs no skill. Claude Code, Opus 5.5, 3 tasks with fixtures written from scratch, 3 runs per condition (30 sessions), criteria fixed and hashed before the runs, blind judge. No skill shows a measurable advantage: without any skill the model passes every run of all three tasks; the bug and store tasks hit the ceiling in every condition; one web-to-mobile run failed the unfinished-app task (2/3). The fixtures were written by the maintainer's agent.
- Device condition in `references/device-testing.md`: background while a request is in flight, then resume, with the commands and what passes (spinner ends, screen matches the oracle, a write happens once, no late update from a closed screen). Suggested in a public reply to the launch post. Not covered by an eval yet.

## 2.6.1 - 2026-11-17
Measured next to other mobile skills, and one trigger fix found by that measurement.
- `SKILL.md` frontmatter declares `license: MIT` and `metadata.version` (with `author`), so catalogs that read only the skill folder show the license and version. Skill behaviour unchanged.
- Co-install activation probe (`evals/results/2.6.0/claude-code/coinstall.md`): 2.6.0 next to the mobile-mcp and agent-device skills, Claude Code, Opus 5.5, 15 prompts x 3 runs, 4-turn cap. Loaded on 20/24 bug reports and audits, 0/12 device-only actions; no collisions with the neighbours. Loss: a security review request loaded no skill (0/3). Dogfood-style requests went to `dogfood` (9/9). The head-to-head with other mobile QA skills is not run; it moves to 2.6.2.
- Skill description: also loads for a security review of an app or one of its flows (the probe's 0/3 miss). Second probe run (63 sessions, same caps): 24/24 bug reports and audits including the missed one, 9/9 on three new security-review prompts, 0/12 device-only actions and 0/9 on three general security questions. The new prompts were written by the maintainer after the miss and the fix, before any run with them.

## 2.6.0 - 2026-11-17
Audit depth. The skill's description is unchanged, so the 2.5.0 trigger results still describe when it loads; requests that only mention a postmortem or next year's risks were not measured.
- **Mode F, autopsy** (`references/autopsy.md`): for failures already in production. Exact build (dSYM UUID, `mapping.txt`), symbolication per stack, timeline with `git log -S`, `git blame` and `git bisect run`, changes outside the code (backend, config, OS, certificates), cause vs trigger vs contributing factors, why nothing caught it, and a report block.
- **Mode G, future risk** (`references/future-risk.md`): what breaks within a year with no code change: store minimums, deprecated APIs, build tool deprecations, abandoned dependencies, vulnerabilities, SDKs raising their minimum OS, expiring certificates and keys, time bombs in code, server API versions, old builds still in use. No date from memory: every deadline comes from an official page read during the audit, with its URL and date.
- **Security reference** (`references/security.md`): 15 ranked checks (backend-as-a-service rules, server-side entitlements, races and replay, tokens and object authorization, OAuth, WebViews, release flags on the built artifact, storage across logout and reinstall, deep links, secrets, TLS, crypto, biometrics, OTA, lower-priority items). Each says whether it is static, device or request based, how to verify it and its false positives; none needs root or jailbreak; writes against a backend need the user's OK.
- **Store reference** (`references/store.md`, replaces the store half of `store-and-telemetry.md`): Apple and Google rules read on the official pages on 2026-11-17 (Apple guideline sections re-read verbatim), each with a verification. Rules that could not be confirmed on an official page are listed as left out. Notable: 4.8 asks for an equivalent login option, not Sign in with Apple specifically; account deletion may finish on a website if the app links directly to that page. Production telemetry moves to `references/telemetry.md`.
- **Quality and method:** build health gates per stack, app size vs the previous release, completeness scan, launch, jank and memory measured against a recorded baseline, accessibility from the UI tree, a "try to refute" paragraph before any Critical or High finding, "not measured" never counted as OK, new / fixed / persistent findings vs the last audit.
- **First-time user sweep** in `references/device-testing.md`: five users (impatient, skeptic, small screen and slow network, literal reader in another language, breaker) from first launch to first success, with the commands for each condition; ranked by severity, then by how many users hit each issue; rerun after the fixes.
- **Evals e015-e018** (store, security, autopsy, future risk), fixtures written from scratch. Claude Code, Opus 5.5, 1 run per condition, blind judge: 4/4 with the skill (23/23 checks), 2/4 without (21/23, one must_not hit). Store and security pass in both conditions. The evals were written in the same session as the references they test and favour the skill. Details in `evals/results/2.6.0/`.
- **Demo GIF** (`assets/demo.gif`) from a real iOS simulator run on a demo app with a planted bug (`demo/EventFinder`); footage only sped up, text panels written afterwards.
- Installer: does not replace a different skill that is also named mobile-app-audit. Device testing: agent-device as an optional tool, with a Performance row.
- `AGENTS.md`: honest-claims rule; README: how results are reported.
- Not done, moved to 2.6.1: the co-install activation probe next to mobile-mcp and agent-device skills (ready in the maintainer's harness, not run) and the head-to-head with other mobile QA skills. Roadmap renumbered: Flows 2.7, More stacks 2.8, Wider cases 2.9.

## 2.5.0 - 2026-11-12
- Skill description now also covers reports from users, testers or reviewers that something in a mobile app is wrong, wrong only for some users, intermittent or still failing after a fix. 2.4.1 missed 2 of 8 trigger prompts (the e014 prompt and a request to review payment code before a release) and never loaded in the 10 with-skill runs of the e014 pilots.
- New trigger eval `evals/triggers.json` (8 should, 6 should not), written in the same session as the new description. Claude Code, Opus 5.5, 1 run per prompt and description: 2.4.1 activated on 6/8 and 0/6; 2.5.0 on 8/8 and 0/6.
- e014 hardened to v2 and piloted twice (ceiling both times; kept as a regression check). The pilots ran before this fix, so the skill was never invoked in them.

## 2.4.1 - 2026-11-11
Docs and version metadata only; the skill's behaviour is unchanged.
- README intro: findings are described as Verified (reproduced, shown by a request, or traced to a concrete code trigger) or Suspected, instead of "every finding is proven".
- README evals badge: the single "13/13 with skill" badge added two eval sets that are not comparable. It is replaced by one badge per set with and without the skill and the number of runs: e001-e008 (2.2.0) 8/8 vs 5/8, e009-e013 (2.4.0) 5/5 vs 5/5, 1 run per condition.
- README opening line and agent badge: the skill follows the Agent Skills format and is validated on Claude Code; other agents point to the Compatibility table instead of being listed as supported.

## 2.4.0 - 2026-11-06
- Cases 008-012 from a sibling check of an Android app (Kotlin and legacy Java) against fixes made on iOS: fixes that never reached the other platform, loading flag never reset, errors without a body and cache returned as success, random getter, mutable shared enum constants.
- Evals e009-e013 with Kotlin fixtures. Claude Code (Opus 5.5) passes 5/5 with and without the skill: the fixtures are too small to show a difference, so they serve as a regression check. Details in `evals/results/2.4.0/`.
- README: Android marked as used in real audits; roadmap renumbered (2.5 more stacks, 2.6 flows).
- Sibling check method in SKILL.md 2.8; six new patterns; networking, analytics and Android stack checks.

## 2.3.0 - 2026-11-06
- Agent-neutral: device tools described by capability (shell first, mobile-mcp, agent-specific simulator tools); "work folder" instead of agent-specific terms; new section 1a on what the skill needs from the agent.
- `scripts/install.sh`: installs into `~/.agents/skills` (Codex, Cursor, OpenCode), `~/.claude/skills`, `~/.copilot/skills`, `~/.gemini/skills` or a project's `.agents/skills`, with `--link` and a warning about duplicate copies.
- `docs/INSTALL.md` with folders per agent and compatibility results; `AGENTS.md` with rules for agents that change this repo; `agents/openai.yaml` display metadata for Codex.
- Device testing: Android shell equivalents for elements, dark mode and rotation; iOS taps without a device tool go through Maestro.
- First eval results: Claude Code (Opus 5.5) passes 8/8 with the skill and 5/8 without; answers, blind judge verdicts and limits in `evals/results/2.2.0/`.

## 2.2.0 - 2026-11-06
- Added cases 002-007 from real audits (anonymised): write used as a read, valid preferences with an empty Home, launch crash with a new SDK, consent and logout leaks, the same crash in sibling apps, silent failures and late images.
- Added `evals/`: 8 evals with fixtures and must / must_not criteria, including one where the right answer is "not reproduced".
- Added `examples/bug-verification-report.md`, a full mode A report.
- New patterns: write used as a read, empty result shown as an error, unpaired events, late async result on a reused view, consent not reaching the SDK.
- New checks: read methods for reads, non-2xx is an error even if the body decodes, image reuse and disk cache, unpaired system notifications, URL entry points after a lifecycle migration, consent wiring, cache location, combination sweep, launch with the submission toolchain.
- Impact map: the expected result is per consumer (explicit filter vs curated feed).
- All cases, fixtures and examples anonymised (domain, names, numbers, vendors). New anonymisation rule in the skill and CONTRIBUTING, `scripts/check-anonymised.sh` with git hooks and a CI workflow.
- New README with banner, badges, comparison table, flow diagram, case index and compatibility table.
- Repository history restarted at 2.2.0.

## 2.1.0 - 2026-11-05
- Split into a short core `SKILL.md` plus `references/` loaded on demand, so each run spends fewer tokens.
- Added the impact map (inputs x consumers x states x data): a bug is fixed only when the whole map passes, not only the reported case.
- Added the ground-truth oracle (compare the screen with the API for the same parameters) and a backend catalog sweep (ids, orphans, empty options, 404 links).
- Added the fix review gate and the principle "never hide the user's input"; history check of earlier fixes.
- Added patterns: empty filter means "any", sentinel ids colliding, silent drop, orphan backend data, dead test setup.
- Added environment preflight (disk space, one build folder, test target health) and device pitfalls (taps during scroll, verify stored state, slow first launch).
- Added `cases/` with the first real case; README note to keep a single installed copy.

## 2.0.0 - 2026-11-04
- Added work modes (bug verification, fix verification, targeted, full, store readiness).
- Added bug verification loop: intake, confirm installed build, reproduce, root cause, fix, regression test, verify, delivery check.
- Added "still happens after the fix" delivery checklist (builds, backend deploy, CDN cache, OTA channels, stale local data).
- Added key-frame extraction from user videos, token economy rules and an audit log file to resume work.
- Added security (OWASP MASVS), performance, accessibility, localization, push notifications, purchases and production telemetry.
- Merged reference files into a single SKILL.md.

## 1.0.0
- First version based on mobile-mcp practice: static checklist, backend/CDN checks, device testing, store review.

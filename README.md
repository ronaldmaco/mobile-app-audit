<p align="center">
  <img src="assets/banner.svg" alt="mobile-app-audit: prove the bug, prove the fix, on the build your users actually run" width="100%">
</p>

<p align="center">
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/version-2.7.2-22c55e" alt="Version 2.7.2"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="MIT license"></a>
  <img src="https://img.shields.io/badge/iOS%20%C2%B7%20Android%20%C2%B7%20Flutter%20%C2%B7%20React%20Native-supported-0ea5e9" alt="iOS, Android, Flutter, React Native">
  <a href="#-compatibility"><img src="https://img.shields.io/badge/Agent%20Skills%20format-validated%20on%20Claude%20Code-d97757" alt="Agent Skills format, validated on Claude Code"></a>
  <a href="evals/results/2.2.0/claude-code/summary.md"><img src="https://img.shields.io/badge/evals%20e001--e008%20%282.2.0%29-with%20skill%208%2F8%20%C2%B7%20without%205%2F8%20%C2%B7%201%20run%20each-8b5cf6" alt="Evals e001-e008 (2.2.0): with skill 8/8, without 5/8, 1 run per condition"></a>
  <a href="evals/results/2.4.0/claude-code/summary.md"><img src="https://img.shields.io/badge/evals%20e009--e013%20%282.4.0%29-with%20skill%205%2F5%20%C2%B7%20without%205%2F5%20%C2%B7%201%20run%20each-8b5cf6" alt="Evals e009-e013 (2.4.0): with skill 5/5, without 5/5, 1 run per condition"></a>
  <a href="evals/results/2.5.0/claude-code/triggers.md"><img src="https://img.shields.io/badge/trigger%20eval%20%282.5.0%29-loads%208%2F8%20%C2%B7%20false%200%2F6%20%C2%B7%201%20run%20each-8b5cf6" alt="Trigger eval (2.5.0): loads on 8/8 requests it should, 0/6 it should not, 1 run each, prompts written with the description"></a>
  <a href="evals/results/2.6.0/claude-code/summary.md"><img src="https://img.shields.io/badge/evals%20e015--e018%20%282.6.0%29-with%20skill%204%2F4%20%C2%B7%20without%202%2F4%20%C2%B7%201%20run%20each-8b5cf6" alt="Evals e015-e018 (2.6.0): with skill 4/4, without 2/4, 1 run per condition, written with the references they test"></a>
  <a href="evals/results/2.6.2/claude-code/summary.md"><img src="https://img.shields.io/badge/head--to--head%20%282.6.2%29-no%20measurable%20advantage%20%C2%B7%203%20runs%20each-64748b" alt="Head-to-head 2.6.2: no measurable advantage, 3 runs each"></a>
  <a href="evals/results/2.7/claude-code/e019.md"><img src="https://img.shields.io/badge/eval%20e019%20%282.7%29-with%20skill%202%2F3%20%C2%B7%20without%200%2F3%20%C2%B7%203%20runs%20each-8b5cf6" alt="Eval e019 (2.7): with skill 2/3, without 0/3, 3 runs each, not significant"></a>
  <a href="evals/results/2.7.1/claude-code/regression-run1.md"><img src="https://img.shields.io/badge/real%20bugs%20run%201%20%282.7.1%29-5%2F12%20vs%204%2F12%20%C2%B7%20skill%20loaded%202%2F12%20%C2%B7%20no%20claim-64748b" alt="Real bugs run 1 (2.7.1): 5/12 with skill installed vs 4/12 without, skill loaded in 2 of 12 runs, descriptive, no claim"></a>
  <a href="evals/results/2.7.2/claude-code/activation.md"><img src="https://img.shields.io/badge/loads%20on%20real%20reports%20%282.7.2%29-18%2F18%20vs%2013%2F18%20before%20%C2%B7%20negatives%200%2F10%20%C2%B7%203%20runs%20each-8b5cf6" alt="Loads on real reports (2.7.2): 18/18 vs 13/18 before, negatives 0/10, 3 runs each"></a>
  <a href="https://github.com/ronaldmaco/mobile-app-audit/actions/workflows/anonymised.yml"><img src="https://github.com/ronaldmaco/mobile-app-audit/actions/workflows/anonymised.yml/badge.svg" alt="Anonymisation check"></a>
</p>

<p align="center">
  <b>An evidence-based QA skill for AI coding agents.</b> It follows the open Agent Skills format and is validated on Claude Code; see the <a href="#-compatibility">Compatibility table</a> for other agents.<br>
  It does not stop at "it seems to work": a finding is <b>Verified</b> when it is proven (reproduced, shown by a request, or traced to a concrete code trigger) and <b>Suspected</b> otherwise, and every fix is checked on the build your users actually run.
</p>

<p align="center">
  <a href="#-quick-start">Quick start</a> ·
  <a href="#-how-it-works">How it works</a> ·
  <a href="#-what-you-get">Example report</a> ·
  <a href="#-real-cases">Real cases</a> ·
  <a href="#-roadmap">Roadmap</a>
</p>

---

<p align="center">
  <img src="assets/demo.gif" alt="Demo: a bug report, reproduced on an iOS simulator, root cause with file and line, the smallest fix, and the impact map re-verified" width="100%">
  <br><sub>Real simulator run, only sped up, on a demo app with a planted bug (<a href="demo/">how it was made</a>). It shows the method, not a measured result.</sub>
</p>

## 🤔 The problem

> *"We fixed that last week. Why are users still sending videos of it?"*

Usually the code is only part of the problem. The user is on an old build. The backend was never deployed. A CDN serves a cached response. The fix landed on iOS but not Android. Or the fix hid the user's input, so the bug now shows up somewhere else.

Device tools such as mobile-mcp let an agent see and tap the phone. **This skill adds the judgement of a QA specialist:** what to check, how to prove it, and when a bug is really done.

## ✨ What makes it different

| | Typical AI review | mobile-app-audit |
|---|---|---|
| Findings | "This might cause an issue" | Each finding is **Verified** (reproduced, proven by a request, or traced to a concrete code trigger) or **Suspected** |
| Fixes | Patch the reported case | Build an **impact map** (inputs × screens × states × data) and require every cell to pass |
| Backend | Assumed correct | A **ground-truth oracle** compares the screen with the API for the same parameters |
| "Done" | Code merged | **Delivered**: the fix is in the build, backend, cache and OTA channel that users actually get |
| Design | May "improve" the UI | **Keeps the design.** Only loading, error and retry states are added |

## 🚀 Quick start

**Claude Code (recommended)**
```
/plugin marketplace add ronaldmaco/mobile-app-audit
/plugin install mobile-app-audit@mobile-app-audit
```
Update later with `/plugin marketplace update mobile-app-audit`.

<details>
<summary><b>Other ways to install</b></summary>

**Claude Code, manual copy.** Copy `skills/mobile-app-audit/` into `~/.claude/skills/` (all projects) or `.claude/skills/` (one project). Keep only **one** installed copy: a manual copy and the plugin share a name, and an outdated copy can load instead of the latest one.

**Claude.ai / Claude desktop.** Zip the folder `skills/mobile-app-audit/` (the one that contains `SKILL.md`) and upload it in **Settings → Capabilities → Skills**.

**Codex, Cursor, Gemini CLI, GitHub Copilot, OpenCode and other agents.** The skill follows the open [Agent Skills](https://agentskills.io) format. One command installs it for the agents it finds on your machine: `~/.claude/skills` if Claude Code is installed (Cursor and OpenCode read it too), and `~/.agents/skills` for Codex, Gemini CLI and Copilot:
```bash
git clone https://github.com/ronaldmaco/mobile-app-audit.git && mobile-app-audit/scripts/install.sh
```
Folders for every agent, project installs and what the skill needs from the agent: [docs/INSTALL.md](docs/INSTALL.md).

**skills CLI (any agent).** `npx skills add ronaldmaco/mobile-app-audit`. It is a third-party installer: it asks which agents to install for and whether to install for the project or globally, and may offer an unrelated extra skill (you can answer no). Keep only one installed copy. Another project's skill is also named `mobile-app-audit`; see [docs/INSTALL.md](docs/INSTALL.md) before installing both.
</details>

**Then just ask, or name the skill to be sure.** Since 2.7.2, Claude Code loaded the skill on its own for 18 of 18 real bug reports and store reviews it had never seen, and for 0 of 10 tasks that were not app bugs (Opus 5.5, 3 runs each, one message per session; [details and limits](evals/results/2.7.2/claude-code/activation.md)). Other agents were not measured, and agents may still skip a skill when a request looks like a task they can do alone. Naming it makes sure it is used:

| Agent | Start your message with |
|---|---|
| Claude Code, plugin install | `/mobile-app-audit:mobile-app-audit` |
| Claude Code, folder install; Cursor; Copilot | `/mobile-app-audit` |
| Codex | `$mobile-app-audit` |
| OpenCode | `@mobile-app-audit` |

For example: `/mobile-app-audit Users say the app charges them twice when they pay.` Other requests it is made for:

- *"A user sent this video: saving the profile fails. Verify the bug and fix it."*
- *"We fixed this last week but users still see it. Find out why."*
- *"Audit the login and checkout flows."*
- *"Get the app ready for App Store review."*

## 🔍 How it works

The agent picks the **smallest mode** that answers your question:

| Mode | Use it when |
|---|---|
| **A · Bug verification** | A user reports a bug (with videos or screenshots), or a fix "did not work" |
| **B · Fix verification** | Someone says it is fixed and you want proof before closing |
| **C · Targeted audit** | One area: login, filters, payments, push… |
| **D · Full audit** | Before a release, or on a codebase you just inherited |
| **E · Store readiness** | Before App Store / Google Play submission, or after a rejection |
| **F · Autopsy** | Something already failed in production: how, when it entered, why nothing caught it |
| **G · Future risk** | "Will it still work next year?": store minimums, deprecations, abandoned libraries, expiring certificates, each with a dated official source |

Every bug goes through the same loop:

```mermaid
flowchart LR
    A["1 · Intake<br/>report → test case<br/>+ earlier fixes"] --> B["2 · Reproduce<br/>exact build + state<br/>screen vs API"]
    B --> C["3 · Root cause<br/>+ impact map"]
    C --> D["4 · Fix + tests<br/>review gate"]
    D --> E["5 · Verify<br/>release build<br/>+ sibling apps"]
    E --> F{"6 · Delivered?"}
    F -- yes --> G["✅ Done"]
    F -- not yet --> H["Report the<br/>exact state"]
```

It covers code review, build health (lint, tests, release build), device testing under bad conditions (slow or lost network, app killed, other regions, old data), a first-time user sweep (impatient, skeptic, small screen and slow network, other language, breaker), backend and CDN checks, security (ranked checks based on OWASP MASVS, each with a way to verify it), measured performance, accessibility, production crashes and store rules confirmed on the official Apple and Google pages. Before a Critical or High finding, the agent writes down how it tried to prove itself wrong.

## 📄 What you get

A report where you can tell what was proven, what is only suspected, and what could not be tested. Here is one finding from the [full example](examples/bug-verification-report.md):

```
[F1] [High] The venue filter is dropped for venues without events
Status: Verified
Cause: the day-1 fix removed id 0 from the request; with only unlinked venues
       selected the list is empty, and the API reads an empty list as "any venue"
Evidence: oracle row "as the app sends it" = 180 events, same titles as the user's screenshot
Impact map: 8 rows checked, 3 failing, 1 not tested (no old build available)
Delivery: app build 3.4.2 (1); CMS fix by the content team, no build needed
```

## 🧪 Real cases

The core method and the patterns come from real audits on iOS and Android. The security, store and future-risk references added in 2.6 come from official documentation and OWASP MASVS instead, and say so. Each case is **anonymised**: the domain, names and numbers are changed, and only the mechanism is kept.

| # | Case | What it taught the skill |
|---|---|---|
| [001](cases/001-dropped-filter-returns-everything.md) | A filter fix made the list ignore the filter | Impact map, ground-truth oracle, "never hide the user's input" |
| [002](cases/002-write-used-as-read.md) | The profile was "read" with an empty PUT | Reads must use read methods |
| [003](cases/003-valid-preferences-empty-home.md) | Valid preferences, empty Home | Combination sweep; the right result for empty data depends on the screen |
| [004](cases/004-sdk-lifecycle-launch-crash.md) | The app did not launch with the new SDK | Launch with the submission toolchain before you submit |
| [005](cases/005-analytics-switch-and-logout-leaks.md) | Analytics off, still tracked; logout kept the user | Consent must reach every SDK; where caches live |
| [006](cases/006-same-crash-in-sibling-apps.md) | The same crash in two sibling apps | Unpaired system events; sibling check |
| [007](cases/007-silent-failures-and-late-images.md) | Endless spinners, 4xx as success, wrong images | Status codes, cell reuse races |
| [008](cases/008-fixes-never-reached-the-other-platform.md) | The iOS fixes never reached Android | A cheap sibling check, platform by platform |
| [009](cases/009-loading-flag-never-reset.md) | A loading flag that never resets | Clear in-flight flags on every outcome |
| [010](cases/010-errors-without-body-and-cache-as-success.md) | Offline errors vanish; failed writes "succeed" from cache | Transport errors and cache fallbacks |
| [011](cases/011-random-getter.md) | The card opens a different item than it shows | Non-deterministic getters, empty `random()` |
| [012](cases/012-shared-enum-mutated.md) | Analytics context leaks between screens | Mutable shared constants |

The cases are also an **[eval set](evals/)**: each one has a prompt, a small fixture, and a list of what the answer must and must not do, so every release can be measured. Run it with and without the skill to see what the skill adds.

**First results (2.2.0, Claude Code, Opus 5.5):** with the skill 8/8 evals pass; without it 5/8. The model is already strong on its own (26 of 29 checks); the skill adds the impact map, the right meaning of empty results per screen, and consent handled end to end. These evals come from the cases that shaped the skill, so they favour it. [Details and limits](evals/results/2.2.0/claude-code/summary.md).

**Android evals (2.4.0):** e009-e013 pass with and without the skill (5/5 each). They are too small to show a difference, so they serve as a regression check; harder Android fixtures are on the roadmap. [Details](evals/results/2.4.0/claude-code/summary.md).

**Trigger eval (2.5.0):** on 14 prompts written together with the new description (1 run each), the skill loaded on 8/8 it should and 0/6 it should not; 2.4.1 loaded on 6/8. A second check with 8 prompts, 3 runs each (5 should load, one of them the e014 prompt and the rest new; 3 should not), capped at 4 turns, loaded on 14/15 and 0/9; it measures activation, not answer quality. e014, a harder eval where the fix exists on the other platform, hit the ceiling twice: the model found the fix without the skill, and the skill (2.4.1) never loaded, so the pilots did not test it. Kept as a regression check. [Details](evals/results/2.5.0/claude-code/triggers.md).

**Store, security, autopsy and future risk (2.6.0):** e015-e018 pass 4/4 with the skill and 2/4 without (1 run each, blind judge). Store and security pass in both conditions; the differences are method (why a crash was missed, a dated source for every future risk). These evals were written together with the references they test, so they favour the skill. [Details and limits](evals/results/2.6.0/claude-code/summary.md).

**Next to other mobile skills (2.6.0, 2.6.1):** installed with the mobile-mcp and agent-device skills (`mobile-automation`, `agent-device`, `dogfood`), 3 runs per prompt, capped at 4 turns: the skill loaded on 20/24 bug reports and audits and on 0/12 device-only actions, and the neighbours never took a bug report from it. Loss: a request for a security review loaded no skill at all (0/3). After the description named a security review (2.6.1), a second run loaded on 24/24 bug reports and audits, 9/9 new security-review prompts and 0/21 requests it should not take (device-only actions, general security questions); the fixed prompt overlaps the change, the new ones were written by the maintainer after it. Requests that say dogfood, exploratory QA or bug hunt went to `dogfood` (9/9 in both runs). It measures which skill loads, not answer quality. [Details and limits](evals/results/2.6.0/claude-code/coinstall.md).

**Against other mobile skills (2.6.2):** three tasks with fixtures written from scratch (verify and fix a reported bug, audit an unfinished Expo app, App Store readiness), run with this skill, the web-to-mobile-magic-plugin skills, appstore-review-skill (store task only) and no skill; 3 runs each, criteria hashed before the runs, blind judge. **No skill showed a measurable advantage:** without any skill the model passed every run of all three tasks, and the bug and store tasks hit the ceiling in every condition. One web-to-mobile run failed the unfinished-app task (2/3). The fixtures were written by the maintainer's agent. [Details and limits](evals/results/2.6.2/claude-code/summary.md).

**Background while a save is in flight (2.7):** e019, suggested in a public reply to the launch post: background the app during a save, come back, tap again. With the skill 2/3 pass, without 0/3 (3 runs each, blind judge). All six answers found and fixed the three causes; the difference is the check of both the server (exactly one note) and the screen after the return. 3 runs is a direction, not a significant result; the criteria were written after the device condition they test, so they may favour the skill, and the agents had no device, so the checks were described, not run. [Details and limits](evals/results/2.7/claude-code/e019.md).

**Held-out real bugs (2.7.1), descriptive only.** 12 real bug reports from open-source apps (4 Android, 4 iOS, 4 Flutter / React Native), each with a hidden test that fails before the fix and passes after it; the prompt is the reporter's text and does not name the skill. 1 run per case: 5/12 pass with the skill installed, 4/12 without, one case differs. **The skill loaded in only 2 of 12 runs** where it was installed, so the table mostly compares the model with itself. Runs 2 and 3 were cancelled after the results were seen, so the round makes no claim; the harness was not a default Claude Code setup. [Details, limits and deviations](evals/results/2.7.1/claude-code/regression-run1.md).

**Loading on real reports (2.7.2).** That low loading led to a measurement with the skill installed as a plugin and not named: real GitHub bug reports and App Store reviews from 10 open-source mobile apps, plus near-miss tasks in the same repositories (CI, docs, dependency bumps, refactors, translations, server code), picked by rule, with the threshold and the text to publish fixed and hashed before the runs. With the 2.7.1 description, 9 of 18 reports loaded it; with the new one, 18 of 18, confirmed on a set kept sealed until then (18/18 vs 13/18 before) and 0 of 10 negatives in both sets. Claude Code, Opus 5.5, 3 runs per prompt. Limits: one agent and model, one message per session in the eval tool's isolated setup, App Store reviews only, no requests from people who had not seen the description, and loading is not quality. [Details, limits and deviations](evals/results/2.7.2/claude-code/activation.md).

**How we report results.** Every number above links to a results file with its runs, model and limits. Results where the skill adds nothing (Android 5/5 with and without it, e014 at the ceiling, the 2.6.2 head-to-head) are published like the rest, and where an eval favours the skill, the results say so. If a claim here says more than its data, please [open an issue](https://github.com/ronaldmaco/mobile-app-audit/issues).

## 🔌 Compatibility

| Agent | Install | Status |
|---|---|---|
| Claude Code | plugin or `~/.claude/skills` | ✅ Real audits + [evals](evals/results/2.2.0/claude-code/summary.md) |
| Claude.ai / Claude desktop | skill upload | ✅ |
| OpenCode | `~/.agents/skills` | 🟡 Finds the skill; full eval run not completed yet |
| Gemini CLI | `~/.gemini/skills` | 🟡 Ran one eval; the skill did not activate in that run |
| Codex, Cursor, GitHub Copilot | `~/.agents/skills`, `~/.copilot/skills` | ⚪ Same skill format, not run yet |

The skill only needs file reading and a shell; device tools are optional. See [docs/INSTALL.md](docs/INSTALL.md).

| Stack | Status |
|---|---|
| Native iOS (Swift, UIKit) | ✅ Used in real audits |
| Native Android (Kotlin, legacy Java, XML views) | ✅ Used in real audits (cases 008-012) |
| Flutter, React Native / Expo | ✔️ Covered by the checklist |
| Objective-C, KMP, MAUI, Ionic, wearables, BLE | 🧭 Planned for 2.10 |

## 🧭 Roadmap

- [x] **2.1** Impact map, ground-truth oracle, lighter core with references loaded on demand
- [x] **2.2** Seven anonymised real cases, eval set, example report, anonymisation check in CI
- [x] **2.3 Any agent:** tools described by what they do, installer for any agent, `AGENTS.md`, per-agent install guide and compatibility results
- [x] **2.4 Android:** five real Android cases (Kotlin, legacy Java), Kotlin evals, sibling check method across platforms
- [x] **2.5 Trigger:** the skill loads for reported mobile bugs, trigger eval in `evals/triggers.json`, e014 eval hardened and piloted (ceiling reached; kept as a regression check)
- [x] **2.6 Audit depth:** autopsy and future-risk modes, first-time user sweep, build health gates, measured performance, a security reference and store rules confirmed on the official pages (each check with a way to verify it), evals e015-e018, a demo GIF from a real simulator run
- [x] **2.6.1 Next to neighbours:** which skill loads when mobile-mcp and agent-device skills are installed too ([results](evals/results/2.6.0/claude-code/coinstall.md)); a security review request loaded no skill, fixed in the description and re-measured; license and version in the skill's own metadata
- [x] **2.6.2 Head-to-head:** against other mobile QA skills and no skill on the same tasks; no measurable advantage with these fixtures ([results](evals/results/2.6.2/claude-code/summary.md))
- [x] **2.7 Background mid-save:** eval e019 from a public suggestion, 2/3 with the skill vs 0/3 without, 3 runs each ([results](evals/results/2.7/claude-code/e019.md))
- [x] **2.7.1 Real bugs, run 1:** 12 real bug reports from open-source apps; the skill loaded in 2 of 12 runs, so the round makes no claim ([results](evals/results/2.7.1/claude-code/regression-run1.md)); installer fixed for Claude Code; how to name the skill in each agent
- [x] **2.7.2 Loading:** the description rewritten so the skill loads on real bug reports and store reviews: 18/18 vs 13/18 before on a sealed set, 0/10 near-miss negatives ([results](evals/results/2.7.2/claude-code/activation.md))
- [ ] **2.7.3 Content:** on real bug reports, the skill named in the prompt vs no skill
- [ ] **2.8 Markets:** checks for rules that depend on where an app is published (consent before tracking, data rights, age signals, store fields per market), each with its official source
- [ ] **2.9 Flows:** OTP and 2FA, social login and passkeys, magic links, payments and subscriptions, onboarding and permissions, offline sync, uploads, forced update
- [ ] **2.10 More stacks:** Objective-C, Kotlin Multiplatform, .NET MAUI, Ionic/Capacitor, CocoaPods/SPM, watchOS/Wear OS, Bluetooth; harder Android evals
- [ ] **2.11 Wider cases:** apps the maintainer did not build, reviewed with the owner's permission (open-source apps, or under a client agreement); each finding is rewritten as an anonymised case that states its origin
- [ ] A Maestro flow for every verified bug, so the scenario runs in CI
- [ ] Spec conformance, data correctness (calculations, time zones, sync), architecture review

## 🤝 Contributing

Real cases make this auditor sharper. When the skill misses something, open a **[Case report](.github/ISSUE_TEMPLATE/case-report.md)**. Before you share anything from a private app, read the anonymisation rules in [CONTRIBUTING.md](CONTRIBUTING.md#anonymise-everything).

## 👤 Author

Created and maintained by **[Ronald Maco](https://github.com/ronaldmaco)**. The cases and the judgement behind the method come from his audits of real mobile apps; he decides what goes in and reviews every change. He uses [Claude Code](https://claude.com/claude-code) to automate parts of the work (running evals, checks, drafts) and as support.

## 📜 License

[MIT](LICENSE) © 2026 Ronald Maco

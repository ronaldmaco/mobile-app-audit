<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/banner-night.svg">
    <img src="assets/banner-day.svg" alt="mobile-app-audit: prove the bug, prove the fix, on the build your users actually run. The drawing is an impact map: one cell is the reported bug, two more are broken by the same cause, one was not tested and the rest work" width="100%">
  </picture>
</p>

<p align="center">
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/version-2.12.3-0f766e" alt="Version 2.12.3"></a>
  <a href="#compatibility"><img src="https://img.shields.io/badge/platforms-iOS%20%C2%B7%20Android%20%C2%B7%20Flutter%20%C2%B7%20React%20Native-475569" alt="Platforms: iOS, Android, Flutter, React Native"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-475569" alt="MIT license"></a>
  <a href="https://github.com/ronaldmaco/mobile-app-audit/actions/workflows/anonymised.yml"><img src="https://github.com/ronaldmaco/mobile-app-audit/actions/workflows/anonymised.yml/badge.svg" alt="Anonymisation check"></a>
</p>

<p align="center">
  <b>An evidence-based QA skill for AI coding agents.</b><br>
  It proves the bug, looks for what else the same cause broke, and checks the fix on the build your users actually run.
</p>

<p align="center">
  <a href="#quick-start">Quick start</a> ·
  <a href="#what-you-get">What you get</a> ·
  <a href="#how-it-works">How it works</a> ·
  <a href="#what-has-been-measured">What has been measured</a> ·
  <a href="#roadmap">Roadmap</a>
</p>

<p align="center">
  <img src="assets/demo.gif" alt="Demo: a bug report, reproduced on an iOS simulator, root cause with file and line, the smallest fix, and the impact map re-verified" width="100%">
  <br><sub>Real simulator run, only sped up, on a demo app with a planted bug (<a href="demo/">how it was made</a>). It shows the method, not a measured result.</sub>
</p>

## The problem

> *"We fixed that last week. Why are users still sending videos of it?"*

Usually the code is only part of the problem. The user is on an old build. The backend was never deployed. A CDN serves a cached response. The fix landed on iOS but not Android. Or the fix hid the user's input, so the bug now shows up somewhere else.

Device tools such as mobile-mcp let an agent see and tap the phone. **This skill adds the judgement of a QA specialist:** what to check, how to prove it, and when a bug is really done.

## Quick start

**Claude Code (recommended)**
```
/plugin marketplace add ronaldmaco/mobile-app-audit
/plugin install mobile-app-audit@mobile-app-audit
```
Update later with `/plugin marketplace update mobile-app-audit`.

**Codex, Cursor, Gemini CLI, GitHub Copilot, OpenCode and other agents**
```bash
git clone https://github.com/ronaldmaco/mobile-app-audit.git && mobile-app-audit/scripts/install.sh
```
It installs the skill for the agents it finds on your machine. Manual copy, Claude.ai, the skills CLI and the folder of each agent: [docs/INSTALL.md](docs/INSTALL.md).

**Then ask, naming the skill to be sure it is used.** Without the name, the agent decides on its own.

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
- *"We publish in the EU, Brazil and the US. What are we missing?"*

## What you get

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

## How it works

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

**What makes it different**

- **Findings:** each one is **Verified** (reproduced, proven by a request, or traced to a concrete code trigger) or **Suspected**.
- **Fixes:** an **impact map** (inputs × screens × states × data), and every cell has to pass.
- **Backend:** a **ground-truth oracle** compares the screen with the API for the same parameters.
- **"Done" means delivered:** the fix is in the build, backend, cache and OTA channel that users actually get.
- **Your design stays.** Only loading, error and retry states are added.
- **Doubt first.** Before a Critical or High finding, the agent writes down how it tried to prove itself wrong.

**What it covers**

- **Code and build:** code review, lint, tests, release build.
- **Device, under bad conditions:** slow or lost network, app killed, other regions, old data.
- **A first-time user sweep:** impatient, skeptic, small screen and slow network, other language, breaker.
- **Backend and CDN**, measured performance, accessibility and production crashes.
- **Security:** ranked checks based on OWASP MASVS, each with a way to verify it.
- **Store rules** confirmed on the official Apple and Google pages.
- **Rules by country**, when you name where you publish: consent, data rights, ad opt-out, children's data, user content, age signals, store fields. It reports facts for legal review, not legal advice.

## What has been measured

Claude Code with Opus 5.5 is the only agent measured. In short: it loads for real bug reports, and on real bugs we found **no measurable difference** against the model alone.

| Test | Result | Limits |
|---|---|---|
| [Loads on its own](evals/results/2.7.2/claude-code/activation.md) for real bug reports and store reviews (2.7.2) | 18/18; with the 2.7.1 description, 13/18 | 3 runs per prompt. Near-miss tasks: 0/10 |
| [Real bugs, hidden tests](evals/results/2.8/claude-code/content.md) (2.8) | 8/12 with the skill, 7/12 without | 1 run each. First results 5/12 vs 6/12, before repeats. Median run 9.8 vs 5.6 minutes |
| [Next to other mobile QA skills](evals/results/2.6.2/claude-code/summary.md) and no skill, 3 tasks (2.6.2) | Passed every run with the skill and without any | 3 runs each. No measurable advantage |
| [Evals from our own cases](evals/README.md#results) (2.2 to 2.8) | With: 8/8, 5/5, 4/4, 2/3, 3/3. Without: 5/8, 5/5, 2/4, 0/3, 0/3 | They favour the skill. Most are 1 run each |

The rules added in 2.8.1, the flow checks added in 2.9, the React Native checks added in 2.10, the watch and Objective-C checks added in 2.11 and the checks added or changed in 2.12 to 2.12.3 are not measured yet. What each result means, with its limits: [evals/README.md](evals/README.md#what-the-results-show). If a claim here says more than its data, please [open an issue](https://github.com/ronaldmaco/mobile-app-audit/issues).

## Real cases

The core method comes from real audits on iOS and Android. Each case is **anonymised**: the domain, names and numbers are changed, and only the mechanism is kept. Three of the 15:

| # | Case | What it taught the skill |
|---|---|---|
| [001](cases/001-dropped-filter-returns-everything.md) | A filter fix made the list ignore the filter | Impact map, ground-truth oracle, "never hide the user's input" |
| [005](cases/005-analytics-switch-and-logout-leaks.md) | Analytics off, still tracked; logout kept the user | Consent must reach every SDK; where caches live |
| [008](cases/008-fixes-never-reached-the-other-platform.md) | The iOS fixes never reached Android | A cheap sibling check, platform by platform |

[See all the cases](cases/README.md). They are also an [eval set](evals/README.md), so every release can be measured.

## Compatibility

| Agent | Status |
|---|---|
| Claude Code | ✅ Real audits + [evals](evals/README.md#results), loading measured on real reports (2.7.2) |
| Claude.ai / Claude desktop | ✅ |
| OpenCode | 🟡 Finds the skill; full eval run not completed yet |
| Gemini CLI | 🟡 Ran one eval; the skill did not activate in that run |
| Codex, Cursor, GitHub Copilot | ⚪ Same skill format, not run yet |

| Stack | Status |
|---|---|
| Native iOS (Swift, UIKit) | ✅ Used in real audits |
| Native Android (Kotlin, legacy Java, XML views) | ✅ Used in real audits (cases 008-012) |
| React Native / Expo | ✔️ Own reference (2.10), from one real iOS app: code and some simulator checks; Android not tried |
| Flutter | ✔️ Covered by the checklist, no real audit yet; like React Native, tested with real bug reports from open-source apps in the [2.7.1](evals/results/2.7.1/claude-code/regression-run1.md) and [2.7.2](evals/results/2.7.2/claude-code/activation.md) tests |
| watchOS, Wear OS | ✔️ Own reference (2.11), from the code of one real app; phone and watch messages tried with two small test apps on Apple simulators; no real watch, nothing run on Wear OS |
| Objective-C | ✔️ Covered by the checklist (2.11), from the code of one real app |
| KMP, MAUI, Ionic, BLE | 🧭 Planned, no version yet |

The skill follows the open [Agent Skills](https://agentskills.io) format. It only needs file reading and a shell; device tools are optional.

## Roadmap

- [ ] **Next: audits of real apps with the skill,** noting which parts it uses, what it misses and its false alarms. Among them, apps the maintainer did not build: open-source apps, read under their public licence, or client apps under an agreement. The first full audit, of one private app, code only, led to 2.12.3; no app that the maintainer did not build has had one yet
- [ ] **What those audits show:** fix or remove checks that miss faults or raise false alarms. CocoaPods/SPM, data correctness (calculations, time zones, sync) and spec conformance go in only if an audit shows the need
- [ ] **Waiting for something to try them on:** a Maestro flow for every verified bug, Bluetooth (real devices), Kotlin Multiplatform, .NET MAUI and Ionic/Capacitor (a real app, or a contributor who has one)

What each version added: [finished versions](docs/ROADMAP.md) and [changelog](CHANGELOG.md).

## Read more

| To know | Read |
|---|---|
| How a full report looks | [Example report](examples/bug-verification-report.md) |
| How to install it in each agent | [Install guide](docs/INSTALL.md) |
| How it is measured, and every result | [Evals](evals/README.md) |
| How the demo was made | [Demo](demo/README.md) |
| How the images are drawn | [Visual style](docs/STYLE.md) |

## Contributing

Real cases make this auditor sharper. When the skill misses something, open a **[Case report](.github/ISSUE_TEMPLATE/case-report.md)**. Before you share anything from a private app, read the anonymisation rules in [CONTRIBUTING.md](CONTRIBUTING.md#anonymise-everything).

## Author

Created and maintained by **[Ronald Maco](https://github.com/ronaldmaco)**. The cases and the judgement behind the method come from his audits of real mobile apps, except case 015, from an open-source app; he decides what goes in and reviews every change. He uses [Claude Code](https://claude.com/claude-code) to automate parts of the work (running evals, checks, drafts) and as support.

## License

[MIT](LICENSE) © 2026 Ronald Maco

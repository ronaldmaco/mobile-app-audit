# Install

The skill is a folder, `skills/mobile-app-audit/`, with a `SKILL.md` file that follows the open [Agent Skills](https://agentskills.io) format. Any agent that reads that format can use it. Install **one** copy per agent: some agents read several folders, and a second, older copy can load instead of the latest one.

## Quickest: one command for the agents on your machine

```bash
git clone https://github.com/ronaldmaco/mobile-app-audit.git
cd mobile-app-audit
scripts/install.sh
```

The script looks for the agents installed on your machine. If it finds Claude Code, it copies the skill to `~/.claude/skills` (Claude Code does not read `~/.agents/skills`, checked with 2.1.321; Cursor and OpenCode read `~/.claude/skills` too). If it finds Codex, Gemini CLI or Copilot, or no agent at all, it also copies it to `~/.agents/skills`. It prints every folder it used. Before 2.7.1 the script used only `~/.agents/skills`, so Claude Code users who ran it without `--agent claude` did not get the skill; run it again.

**Make sure it is used:** start your message with the skill's name, for example `/mobile-app-audit` in Claude Code (`/mobile-app-audit:mobile-app-audit` with the plugin), `$mobile-app-audit` in Codex, `@mobile-app-audit` in OpenCode. Without the name, the agent decides on its own. Since 2.7.2, Claude Code loaded it on its own for 18 of 18 real bug reports in our measurement (Opus 5.5); other agents were not measured.

Add `--link` to symlink the folder instead of copying it, so `git pull` updates the skill. The script warns you if it finds another copy.

## Per agent

| Agent | User-wide folder | Project folder | Install | Tested |
|---|---|---|---|---|
| **Claude Code** | plugin, or `~/.claude/skills` | `.claude/skills` | `/plugin marketplace add ronaldmaco/mobile-app-audit` then `/plugin install mobile-app-audit@mobile-app-audit` | ✅ real audits + evals |
| **Claude.ai / desktop** | Settings → Capabilities → Skills | n/a | Upload a zip of `skills/mobile-app-audit/` | ✅ |
| **OpenAI Codex** | `~/.agents/skills` | `.agents/skills` | `scripts/install.sh` | not yet |
| **Cursor** | `~/.agents/skills` or `~/.cursor/skills` | `.agents/skills` or `.cursor/skills` | `scripts/install.sh` | not yet |
| **OpenCode** | `~/.agents/skills` or `~/.config/opencode/skills` | `.agents/skills` or `.opencode/skills` | `scripts/install.sh` | see [compatibility](#compatibility-results) |
| **Gemini CLI** | `~/.gemini/skills` or `~/.agents/skills` | `.gemini/skills` or `.agents/skills` | `scripts/install.sh --agent gemini` | see [compatibility](#compatibility-results) |
| **GitHub Copilot** (CLI, VS Code agent mode, cloud agent) | `~/.copilot/skills` or `~/.agents/skills` (CLI) | `.github/skills` or `.agents/skills` | `scripts/install.sh --agent copilot` | not yet |

Folders for Gemini CLI and Copilot are taken from their official docs ("Managing Agent Skills" for Gemini CLI, "Adding agent skills" for Copilot CLI; checked 2026-12-17), not tested by us.

For one repository only, shared with your team through git: `scripts/install.sh --project /path/to/app` puts it in `.agents/skills`, which Codex, Cursor, Copilot, Gemini CLI and OpenCode all read.

**Cursor also reads `~/.claude/skills` and `~/.codex/skills`.** If you use Claude Code and Cursor on the same machine, one copy in `~/.claude/skills` (or the plugin) can be enough; do not add a second one in `~/.agents/skills`.

**Same name, different skill.** The open-source web-to-mobile-magic-plugin also ships a skill named `mobile-app-audit` (a completeness audit of unfinished Expo or Swift apps); it is a separate project. As Claude Code plugins both can be installed, because plugin skills are namespaced. In a plain skills folder only one of them fits: `scripts/install.sh` stops instead of replacing the other one (add `--force` to replace it); with `npx skills add`, check that it is not replacing the other one. If you need both, install one of them as a plugin.

Folder names and paths come from each agent's official docs as of November 2026. Agents change quickly; if a skill does not show up, check the agent's docs and restart it.

## Other ways to install

**Claude Code, manual copy.** Copy `skills/mobile-app-audit/` into `~/.claude/skills/` (all projects) or `.claude/skills/` (one project). Keep only **one** installed copy: a manual copy and the plugin share a name, and an outdated copy can load instead of the latest one.

**Claude.ai / Claude desktop.** Zip the folder `skills/mobile-app-audit/` (the one that contains `SKILL.md`) and upload it in **Settings → Capabilities → Skills**.

**skills CLI (any agent).** `npx skills add ronaldmaco/mobile-app-audit`. It is a third-party installer: it asks which agents to install for and whether to install for the project or globally, and may offer an unrelated extra skill (you can answer no). Keep only one installed copy. Another project's skill is also named `mobile-app-audit`; see "Same name, different skill" [above](#per-agent) before installing both.

## What the skill needs from the agent

| Capability | Needed? | Used for |
|---|---|---|
| Read files, search code | Required | Every mode |
| Run shell commands | Required for device, backend and build checks | `xcrun simctl`, `adb`, `curl`, build tools |
| Device tool (e.g. mobile-mcp, or the agent's own simulator tool) | Optional | Element lists and taps on iOS. Without it, use Maestro or ask the user to tap |
| Browser | Optional | Store pages, web views, CMS |
| Sub-agents / background tasks | Optional | Wide code searches |

## Compatibility results

How the skill behaved in each agent, on the eval set in [`evals/`](../evals/). An agent is marked tested only after a real run.

| Agent | Version | Result |
|---|---|---|
| Claude Code (Opus 5.5) | 2.2.0 | 8/8 evals with the skill, 5/8 without. [Details](../evals/results/2.2.0/claude-code/summary.md) |
| Claude Code (Opus 5.5) | 2.4.0 | Android evals e009-e013: 5/5 with and without the skill. [Details](../evals/results/2.4.0/claude-code/summary.md) |
| Claude Code (Opus 5.5) | 2.6.0 | Store, security, autopsy and future-risk evals e015-e018: 4/4 with the skill, 2/4 without (1 run each, blind judge; written with the references they test, so they favour the skill). [Details](../evals/results/2.6.0/claude-code/summary.md) |
| Claude Code (Opus 5.5) | 2.5.0 | Trigger eval: the skill loads on 8/8 requests it should and 0/6 it should not (1 run per prompt; prompts written with the description; 2.4.1: 6/8). [Details](../evals/results/2.5.0/claude-code/triggers.md) |
| Claude Code (Opus 5.5) | 2.6.0, 2.6.1 | Co-install probe next to the mobile-mcp and agent-device skills: loads on 20/24 bug reports and audits, 0/12 device-only actions; a security review request loaded no skill (0/3); dogfood-style requests went to `dogfood` (3 runs each, 4-turn cap). Second run with the 2.6.1 description: 24/24 bug reports, 9/9 new security reviews, 0/21 should-not. [Details](../evals/results/2.6.0/claude-code/coinstall.md) |
| Claude Code (Opus 5.5) | 2.6.2 | Head-to-head with the web-to-mobile-magic-plugin skills, appstore-review-skill (store task only) and no skill: 3 tasks, 3 runs each, blind judge. Every condition passed the bug and store tasks in every run; unfinished-app audit: this skill 3/3, no skill 3/3, web-to-mobile 2/3. No measurable advantage for this skill. [Details](../evals/results/2.6.2/claude-code/summary.md) |
| Claude Code (Opus 5.5) | 2.7.0 | Eval e019 (background while a save is in flight): 2/3 with the skill, 0/3 without (3 runs each, blind judge; not significant; criteria may favour the skill). [Details](../evals/results/2.7/claude-code/e019.md) |
| Claude Code (Opus 5.5) | 2.7.1 | 12 real bug reports from open-source apps, reporter's text as the prompt, 1 run each: 5/12 pass with the skill installed, 4/12 without; the skill loaded in only 2 of 12 installed runs (bundled skills off, folder install). Descriptive, no claim. Name the skill in the prompt to be sure it is used. [Details](../evals/results/2.7.1/claude-code/regression-run1.md) |
| Claude Code (Opus 5.5) | 2.7.2 | Installed as a plugin, not named: loaded for 18/18 real bug reports and App Store reviews on a sealed set (13/18 with the 2.7.1 description) and 0/10 near-miss tasks; 3 runs each, one message per session, `claude plugin eval` 2.1.326. [Details](../evals/results/2.7.2/claude-code/activation.md) |
| Claude Code (Opus 5.5) | 2.8.0 | Eval e020 (rules by market), skill named, web off: 3/3 with the skill, 0/3 without (3 runs each, second model as judge; favours the skill; its answers left out laws the reference does not cover). [Details](../evals/results/2.8/claude-code/e020.md) |
| Claude Code (Opus 5.5) | 2.8.0 | 12 real bug reports from open-source apps, skill named (loaded in 12 of 12), hidden tests, 1 run each: 8/12 with the skill, 7/12 without. No measurable difference. [Details](../evals/results/2.8/claude-code/content.md) |
| Claude Code | 2.8.1 | No eval run. Text added to the market and privacy references; the description is the one measured in 2.7.2. [Changelog](../CHANGELOG.md) |
| Claude Code | 2.9.0 | No eval run. New reference for payments, login, forced update, offline and permissions, used on one real iOS app, code only; the description is the one measured in 2.7.2. [Changelog](../CHANGELOG.md) |
| Claude Code | 2.10.0 | No eval run. New reference for React Native and Expo, from one real iOS app: code and some simulator checks; the description is the one measured in 2.7.2. [Changelog](../CHANGELOG.md) |
| Claude Code | 2.11.0 | No eval run. New reference for watchOS and Wear OS and an Objective-C line in the checklist, from the code of one real app; the description is the one measured in 2.7.2. [Changelog](../CHANGELOG.md) |
| Claude Code | 2.12.0 | No eval run. New checks for app lock, upload queues, error messages and repeated database queries, from the later fixes of one open-source app and tried by reading the code of another; the description is the one measured in 2.7.2. [Changelog](../CHANGELOG.md) |
| Claude Code | 2.12.1 | No eval run. Two dependency checks corrected (`osv-scanner`, `pod outdated`), from their documentation, source and a test lockfile; the description is the one measured in 2.7.2. [Changelog](../CHANGELOG.md) |
| Claude Code | 2.12.2 | No eval run. One line in the core on tools that change; the description is the one measured in 2.7.2. [Changelog](../CHANGELOG.md) |
| Claude Code | 2.12.3 | No eval run. Checks for accessibility, dark mode, signing keys in git and 16 KB pages, from one real audit; the description is the one measured in 2.7.2. [Changelog](../CHANGELOG.md) |
| OpenCode 1.18 | 2.3.0 | `opencode debug skill` lists the skill from a project's `.agents/skills`. Eval runs did not finish: the default model was unavailable and two free models timed out, so behaviour is not measured yet. |
| Gemini CLI 0.58 | 2.3.0 | Ran eval e003 headless (`--skip-trust`, plan mode) with the skill in the project's `.agents/skills`. The answer found the cause but showed no sign of the skill (no impact map, no Verified/Suspected, no Home fallback), so the skill was most likely not loaded or not triggered. Checking discovery was blocked by the account's daily quota. To retry: install with `scripts/install.sh --agent gemini`, check `gemini skills list`, and ask for the skill by name. |

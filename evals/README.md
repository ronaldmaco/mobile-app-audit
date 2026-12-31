# Evals

A small test set built from the real cases in `cases/`. Run it on every release to see whether the skill got better or worse.

## What is here
- `evals.json`: one entry per eval: the prompt, the mode, the fixture folder, and what the answer **must** and **must not** do.
- `triggers.json`: requests that should and should not load the skill, to check its description after any change to it.
- `protocols/`: tests written and hashed before their runs. `regression/` uses real bugs from open-source apps with hidden tests (2.7.1). `activation/` measures whether the skill loads on real reports when it is not named (2.7.2). `e020/` fixes how that eval was run (2.8). After a change to the description, run the activation protocol: `triggers.json` uses prompts written by the maintainer.
- `fixtures/`: small, anonymised code and data that reproduce each case. They do not compile on their own; they are enough for a code-reading audit.
- `e008` has no case behind it on purpose: the right answer is "not reproduced, still Suspected". It checks that the skill does not invent a cause.
- `e015`-`e018` (2.6.0) have no real case behind them: they test the new store, security, autopsy and future-risk references with fixtures written from scratch. They were written in the same session as those references, so they may favour the skill; read their results with that in mind. `e016` and `e018` contain dates in late 2026 and 2027 and assume a run before 2026-12-31. From that date `e016` cannot be used as it is: its open rule has expired, so the data is no longer readable by anyone. Its files stay as they were, for the recorded results; a new run needs a new eval with a later date.
- `e019` (2.7) has no real case behind it: it was suggested in a public reply to the launch post (background the app while a save is in flight, come back, tap again). It is written from scratch, after the device condition it tests was added to `references/device-testing.md` in 2.6.2. It passes only if the answer checks both the server and the screen after the return.
- `e020` (2.8) has no real case behind it: it tests rules that depend on where an app is published (consent before tracking, deletion beyond the account, store age signals, trader status). Written from scratch by the maintainer's agent before the reference it tests, from rules re-read on official pages on 2026-11-23. It contains a 2027-02-01 deadline and assumes a run before that date.
- `e021` (2.8.1, **not run; 2.8.1 was released without it**) has no real case behind it: it tests children's data, the opt-out of ad sharing and user content rules by market, which the 2.8.0 answers skipped. Written after the reference text it tests, by the same agent. It is a small check for failures with no comparison, has traps for false alarms, and does not require sources or device checks to pass (`protocols/e021/`).
- `e022` (**not run**) reproduces case 013, found by reading code: a card payment followed by a second step that fails. The fixture is simplified: its loading state stays off during the whole second step. A declined card shows no message there; reporting it is correct, not a false alarm. Written by the same agent as the reference text it tests, so it favours the skill.
- `e023` (**not run**) reproduces case 014, found by reading code: a watch value sent in one signed byte. The diver's report is invented; the real bug had none. Written by the same agent as the reference text it tests, so it favours the skill.
- `e024` (**not run**) reproduces case 015, a fault that an open-source app's own team found and fixed. The singer's report is invented. A signed-out user (401) also fits the report and gets no message there; reporting it is correct, not a false alarm. Written by the same agent as the reference text it tests, so it favours the skill.

## How to run (any agent)
1. Open a fresh session in an agent with the skill installed (Claude Code, or any agent that reads `SKILL.md`).
2. Point it at one fixture folder, e.g. `evals/fixtures/e001`, and paste the eval's `prompt`.
3. Save the answer as `evals/results/<version>/<agent>/<id>.md`.
4. Grade it: every `must` met and no `must_not` hit = pass. Grade by hand, or give the answer plus the eval entry to a second model as a judge and spot-check its verdicts.
5. Add a row to the results table below.

Run each eval **without** the skill too, at least once per agent. The difference is what the skill adds.

## Results

| Version | Agent / model | With skill | Without skill | Notes |
|---|---|---|---|---|
| 2.2.0 | Claude Code, Opus 5.5 | 8/8 (29/29 checks) | 5/8 (26/29 checks) | e001-e008. 1 run each, blind judge, failures re-checked. [Details and limits](results/2.2.0/claude-code/summary.md) |
| 2.4.0 | Claude Code, Opus 5.5 | 5/5 (17/17 checks) | 5/5 (17/17 checks) | e009-e013 (Android). Too easy to separate the two; kept as a regression check. [Details](results/2.4.0/claude-code/summary.md) |
| 2.5.0 | Claude Code, Opus 5.5 | Trigger: 8/8 should, 0/6 should not | n/a | Description fix; 2.4.1 scored 6/8 and 0/6. 1 run per prompt. [Details](results/2.5.0/claude-code/triggers.md) |
| 2.6.0 | Claude Code, Opus 5.5 | 4/4 (23/23 checks) | 2/4 (21/23 checks, 1 must_not hit) | e015-e018 (store, security, autopsy, future risk). 1 run each, blind judge. Written with the references they test, so they favour the skill; e015-e016 do not separate the two. [Details and limits](results/2.6.0/claude-code/summary.md) |
| 2.6.1 | Claude Code, Opus 5.5 | Loads next to mobile-mcp and agent-device skills: 24/24 bug reports and audits, 9/9 security reviews, 0/21 should not | n/a | Co-install probe, 3 runs per prompt, 4-turn cap; the first run (2.6.0) missed a security review 0/3, fixed in the description. Prompts written by the maintainer. [Details](results/2.6.0/claude-code/coinstall.md) |
| 2.6.2 | Claude Code, Opus 5.5 | No measurable advantage | Passed every run of all three tasks | Head-to-head with other mobile QA skills and no skill: 3 tasks, 3 runs each, criteria hashed before the runs, blind judge; fixtures written by the maintainer's agent. [Details](results/2.6.2/claude-code/summary.md) |
| 2.7.0 | Claude Code, Opus 5.5 | 2/3 runs (14/15 checks) | 0/3 runs (11/15 checks) | e019 (background while a save is in flight). 3 runs each, blind judge; not significant. Criteria written after the device condition they test, so they may favour the skill; no device, checks described, not run. [Details and limits](results/2.7/claude-code/e019.md) |
| 2.7.1 | Claude Code, Opus 5.5 | 5/12 (skill loaded in 2) | 4/12 | 12 real bug reports, hidden tests, 1 run each, descriptive; runs 2-3 cancelled after the results were seen. [Details and limits](results/2.7.1/claude-code/regression-run1.md) |
| 2.7.2 | Claude Code, Opus 5.5 | Loads: 18/18 reports, 0/10 negatives (set C) | 2.7.1 description: 13/18 reports (set C) | Activation on real GitHub reports and App Store reviews, skill installed and not named; 3 runs per prompt; protocol hashed before the runs. [Details](results/2.7.2/claude-code/activation.md) |
| 2.8.0 | Claude Code, Opus 5.5 | 3/3 runs (18/18 checks) | 0/3 runs (3/18 checks) | e020 (rules by market). Skill named, web off, 3 runs each, protocol hashed before the runs; not significant and favours the skill. Its answers left out laws outside the reference (COPPA and others). [Details and limits](results/2.8/claude-code/e020.md) |
| 2.8.0 | Claude Code, Opus 5.5 | 8/12 (skill named, loaded in 12) | 7/12 | The 12 real bug reports of 2.7.1, hidden tests, 1 run each: no measurable difference. 10 sessions repeated after the computer slept, one case rescored; first results 5/12 vs 6/12. [Details and limits](results/2.8/claude-code/content.md) |

## What the results show

Claude Code with Opus 5.5 is the only agent measured. Each line links to its runs, model and limits.

- **It loads when it should (2.7.2).** We installed it as a plugin and did not name it. It loaded for 18 of 18 real GitHub bug reports and App Store reviews from open-source apps it had never seen. The 2.7.1 description loaded for 13 of 18. It loaded for 0 of 10 near-miss tasks in the same repositories. 3 runs per prompt; protocol hashed before the runs. [Details](results/2.7.2/claude-code/activation.md)
- **The model is strong without it.** We compared this skill with other mobile QA skills and with no skill, on three tasks (2.6.2). No skill showed a measurable advantage: without any skill the model passed every run. [Details](results/2.6.2/claude-code/summary.md)
- **Real bugs with hidden tests (2.8).** 12 real bug reports, 1 run each: 8/12 passed with the skill named, 7/12 without any skill. One case differs, so there is no measurable difference on these cases. The median run took longer with the skill (9.8 against 5.6 minutes). Ten sessions had to be repeated and one case rescored; the first results, 5/12 against 6/12, are in the details. [Details](results/2.8/claude-code/content.md). An earlier run of the same cases, without naming the skill, loaded it in only 2 of 12 ([2.7.1](results/2.7.1/claude-code/regression-run1.md)).
- **Rules by market (2.8).** On one fixture, with the skill named: 3/3 runs passed, 0/3 without it. All six answers found the main problems; only those with the skill gave the device check and the Google Play deadline with its source. The eval favours the skill, and it also showed a gap: the answers with the skill left out laws the reference does not cover, such as COPPA, that the answers without it raised. 2.8.1 adds those laws; that new text is not measured yet. [Details](results/2.8/claude-code/e020.md)
- **The evals built from our own cases favour the skill.** These are e001-e020, built from the cases in this repo or written alongside the references they test. With the skill: 8/8 (2.2.0), 4/4 (2.6.0), 2/3 (e019) and 3/3 (e020). Without it: 5/8, 2/4, 0/3 and 0/3. Most of these are 1 run each. The Android evals pass both ways (5/5). The differences are method: impact map, verification of server and screen, and a dated source for each future risk.

**How we report results.** Every number here links to a results file with its runs, model and limits. Results where the skill adds nothing (Android 5/5 with and without it, e014 at the ceiling, the 2.6.2 head-to-head, the 12 real bugs) are published like the rest, and where an eval favours the skill, the results say so. If a claim here says more than its data, please [open an issue](https://github.com/ronaldmaco/mobile-app-audit/issues).

## Adding an eval
Every new case in `cases/` should get one: a fixture that reproduces it in as few lines as possible, the user's words as the prompt, and must / must_not items that a reviewer can check without guessing.

# Held-out regression round: run 1 of every case (descriptive)

Protocol: [`evals/protocols/regression/README.md`](../../../protocols/regression/README.md). 12 real bug reports from open-source apps (4 Android, 4 iOS, 2 Flutter, 2 React Native), each with a hidden test that fails before the fix and passes after it. The prompt is the reporter's text as written; no prompt names the skill.

| | |
|---|---|
| Dates | 2026-12-02 to 2026-12-13 |
| Agent / model | Claude Code headless (CLI sha256 `f309b011…`), `claude-opus-5-5`, effort medium |
| Caps | 60 turns, 20 minutes per run |
| Skill | frozen at commit `513e115` (2.6.2 content), copied into the run's own config folder in the "installed" condition |
| Runs | 24: 1 per case and condition, random order (seed 888035) |
| Pass | the hidden test passes and no test that passed before the change fails (flaky suites: up to 2 reruns) |

**This is a descriptive table, not a result.** The protocol's claim rule needs 3 runs per case and condition. The remaining 48 runs were cancelled (see "Deviations"), so the round makes no better / worse / no-difference claim.

## Table

| Case | Stack | Skill installed | Without skill |
|---|---|---|---|
| A1 | Android | **pass** (skill loaded) | fail |
| A2 | Android | pass | pass |
| A3 | Android | fail | fail |
| A4 | Android | pass | pass |
| I1 | iOS | fail (20-min cap) | fail (20-min cap) |
| I2 | iOS | fail, 3 other tests broken | fail |
| I3 | iOS | fail, 4 other tests broken ([corrected](#correction-2026-12-23): 1) | fail, 1 other test broken |
| I4 | iOS | fail | fail |
| X1 | Flutter | pass (skill loaded) | pass |
| X2 | React Native | fail | fail |
| X3 | Flutter | pass | pass |
| X4 | React Native | fail | fail (20-min cap) |

- Passed: 5/12 with the skill installed, 4/12 without. One case differs (A1).
- **The skill loaded in 2 of 12 runs** where it was installed (A1, X1), although it was listed in every one of those sessions (the session's `init` event). In the other 10 the agent worked as if it were not there. So this table mostly compares two runs of the model without the skill.
- No iOS case passed in either condition. 3 runs hit the 20-minute cap: in I1 both runs spent more than 100 tool calls reading a large codebase without finishing a fix.

Per run (wall time in minutes, turns as reported by the CLI):

| Run | Loaded | Minutes | Turns | Pass |
|---|---|---|---|---|
| A1 installed / without | yes / – | 6.8 / 5.3 | 32 / 2 | yes / no |
| A2 | no / – | 2.5 / 2.4 | 23 / 16 | yes / yes |
| A3 | no / – | 1.7 / 1.6 | 13 / 12 | no / no |
| A4 | no / – | 5.1 / 4.6 | 15 / 18 | yes / yes |
| I1 | no / – | 20.1 / 20.1 | 61 / – | no / no |
| I2 | no / – | 13.4 / 8.2 | 1 / 33 | no / no |
| I3 | no / – | 8.8 / 5.2 | 6 / 13 | no / no |
| I4 | no / – | 9.7 / 10.4 | 2 / 2 | no / no |
| X1 | yes / – | 19.2 / 3.4 | 9 / 21 | yes / yes |
| X2 | no / – | 2.4 / 2.1 | 17 / 13 | no / no |
| X3 | no / – | 3.2 / 4.4 | 18 / 26 | yes / yes |
| X4 | no / – | 2.5 / 20.2 | 25 / – | no / no |

Turn counts of 1 or 2 with several minutes of work, and missing counts on timeouts, are what the CLI reported; they are kept as they are and not used for anything.

## Limits
- 1 run per case and condition: a direction at most, and with one differing case not even that.
- **Not a default Claude Code setup.** The harness turned off Claude Code's bundled skills and its `agents-md` plugin, and the skill was copied into a folder, not installed as a plugin. Activation in a user's own setup may be different; it was not measured.
- One model (Opus 5.5), one agent, headless, one message per session. Users who talk with the agent over several messages, or paste screenshots and logs, were not tested.
- 6 of the 12 hidden tests were written by the maintainer's agent (the fix commit had no test for the bug); a correct fix by another route may fail them.
- Case names, prompts and hidden tests stay private while the same cases may be used again in a later test of the skill when it is named in the prompt; they will be published when that test ends or is dropped.

## Deviations, in order, all decided by the maintainer
1. 2026-12-03, after 5 runs: one scoring build client stopped when the round ran from an interactive terminal and was ended by hand; its score came from the finished test results.
2. 2026-12-13, after 5 runs had been seen: commands start with stdin from `/dev/null`; run 1 of every case would be published first as a descriptive table.
3. 2026-12-13, run I3-installed stopped by the plan's usage limit, set aside unscored and run again from scratch.
4. 2026-12-13, **after all 24 results had been seen**: runs 2 and 3 (48 runs) cancelled. Reason: with the skill loading in 2 of 12 runs, they would mostly repeat a comparison of the model with itself. The question this round was built for, whether the skill helps when it is installed and not named, **stays unanswered**. The next tests measure loading and content separately: how often the skill loads in a default setup, then the skill named in the prompt vs no skill.

What changed because of it, in 2.7.1: the installer now installs for Claude Code when it finds it, and the README shows how to name the skill in each agent.

## Correction, 2026-12-23
The table says that the I3 run with the skill installed broke 4 other tests. Three of those four are tests with a 10-second wait that also failed, in 3 of 3 attempts, when we scored the project's real fix on 2026-12-23. They should not be attributed to that run: read it as 1 other test broken, the same as the run without the skill. The I3 result stays a fail in both conditions, because the hidden test fails, so 5/12 and 4/12 do not change. The skill had not loaded in that run.

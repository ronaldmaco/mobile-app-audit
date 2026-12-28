# Content round: real bug reports, skill named vs no skill

**No measurable difference on these cases with 1 run each:** 8/12 with the skill named, 7/12 without it. One case differs. The skill loaded in all 12 runs that named it, so this time the table does compare the skill with no skill.

Protocol, written before any run: [`evals/protocols/content/README.md`](../../../protocols/content/README.md). It fixed this sentence for 0 to 2 differing cases, and that the 48 further runs (stage 2) are then not run.

| | |
|---|---|
| Dates | 2026-12-23 to 2026-12-28 |
| Agent / model | Claude Code headless, `claude-opus-5-5`, effort medium, bundled skills on, web tools off |
| Caps | 60 turns, 20 minutes per run |
| Skill | commit `22755e7` (2.8.0), installed and named with `/mobile-app-audit` at the start of the prompt |
| Cases | the 12 real bug reports of the [2.7.1 round](../../2.7.1/claude-code/regression-run1.md), the reporter's text as written |
| Runs | 24 counted: 1 per case and condition. 10 of them are repeats (see below) |
| Pass | every hidden test passes and no test that passed before now fails. Automatic, no judge |

## Table

| Case | Stack | Skill named | No skill | First result, where the run was repeated (skill / none) |
|---|---|---|---|---|
| A1 | Android | pass | pass | fail / pass |
| A2 | Android | pass | pass | pass / not repeated |
| A3 | Android | fail | fail | fail / not repeated |
| A4 | Android | pass | pass | pass / pass |
| I1 | iOS | fail, no code changed (20-min cap) | fail, no code changed (20-min cap) | |
| I2 | iOS | pass | pass | |
| I3 | iOS | fail, no code changed (20-min cap) | fail, 1 other test broken | |
| I4 | iOS | pass | pass | fail / fail |
| X1 | Flutter | pass | pass | |
| **X2** | React Native | **pass** | **fail** | pass / not repeated |
| X3 | Flutter | pass (rescored) | pass (rescored, 20-min cap) | not repeated / pass |
| X4 | React Native | fail | fail | |

**The case that differs (X2) is narrower than pass and fail suggest.** The run without the skill fixed the symptom in the report. It also described a second, related defect, said it had left it unfixed, and offered to fix it. The hidden test, written by the project, checks that second defect. The run with the skill fixed both.

### Three ways to count
| Count | Skill named | No skill | Cases that differ |
|---|---|---|---|
| **Repeats, X3 rescored (the result)** | **8/12** | **7/12** | 1 (X2) |
| Repeats, X3 as first scored | 7/12 | 6/12 | 1 (X2) |
| First results, before any repeat or rescore | 5/12 | 6/12 | 3 (A1 and X3 to no skill, X2 to the skill) |

The first results lean the other way. They include 10 sessions during which the computer slept and one score that ran no tests, so they are listed and not used.

## Per run
Wall time and turns as recorded; not used for any claim. Turn counts of 1 to 6 with several minutes of work are what the CLI reported.

| Case | Minutes (skill / none) | Turns (skill / none) |
|---|---|---|
| A1 | 9.4 / 6.9 | 52 / 29 |
| A2 | 4.6 / 3.2 | 6 / 17 |
| A3 | 10.2 / 2.7 | 1 / 19 |
| A4 | 13.2 / 5.5 | 1 / 15 |
| I1 | 20.1 / 20.1 | 61 / 61 |
| I2 | 10.6 / 12.5 | 34 / 48 |
| I3 | 20.1 / 3.6 | – / 27 |
| I4 | 13.0 / 11.8 | 37 / 2 |
| X1 | 6.2 / 2.4 | 40 / 16 |
| X2 | 5.1 / 2.5 | 29 / 16 |
| X3 | 5.4 / 20.1 | 29 / 30 |
| X4 | 4.7 / 5.6 | 40 / 35 |

The median run took 9.8 minutes with the skill and 5.6 without it.

## What went wrong, and what was done
1. **The computer slept during 10 sessions** (A1, A4 and I4 in both conditions; A2, A3 and X2 with the skill; X3 without). The protocol says that runs stopped by power or the machine are repeated from scratch. All ten were repeated on 2026-12-28, whatever they had scored, with the computer awake. **Their first results had been seen before that decision**; the table shows them. Three repeats changed the result, all from fail to pass: A1 and I4 with the skill, I4 without it. X3 without the skill went from pass to the scoring problem below.
2. **X3 was scored in an environment that could not run its tests.** Both patches declare an SDK package, and the scoring sandbox did not let the package tool write one of its own folders: 0 tests ran, in 3 of 3 attempts for each patch. The rule for this was written with 5 of 24 runs scored: rescore the saved patch with only that permission added, for both conditions, after controls. The controls behaved as expected (no change fails, the real fix passes), and both patches pass. No agent was run again.
3. **X3 without the skill hit the 20-minute cap** while waiting for its own test command. The same offline package step takes about 25 minutes when scoring, so the cap probably comes from the setup. The patch was already written and counts as it scored.
4. A low-disk stop interrupted one scoring (I2 with the skill). It was scored again from the saved patch.
5. The real-fix controls due after the runs (I1, I2, I4, X3, X4) all pass. No further test was excluded.

## Limits
- 1 run per case, one agent, one model. A true difference of a few cases in either direction would not show here. "No measurable difference" does not mean "the same".
- The cases are not new: their 2.7.1 results had been seen, and their reports were used to rewrite the skill's description in 2.7.2. The method had not changed since the cases were picked.
- The measure is whether the hidden tests pass. The skill also asks for a proven cause, an impact map and a check of delivery; this round did not score any of that.
- Naming the skill also tells the agent that this is an audit; the plain prompt does not.
- 6 of the 12 hidden tests were written by the maintainer's agent. A correct fix by another route may fail them. The model may have seen these public fixes in training; that holds for both conditions.
- Case names, prompts and hidden tests are still private.

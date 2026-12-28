# Content round: real bug reports, skill named vs no skill

Written on 2026-12-23, before any run of this round.

**Question:** on real bug reports, does the agent fix more bugs when it uses the skill than without it? The 2.7.1 round could not answer: the skill loaded in 2 of 12 runs. Here it is named, so loading is not what is measured.

## Setup
- **Cases:** the same 12 as the [regression round](../regression/README.md) (4 Android, 4 iOS, 2 Flutter, 2 React Native), with the same prompts, hidden tests, baselines, scoring and rerun rule. The hidden files are the ones hashed in [`../regression/hashes.sha256`](../regression/hashes.sha256).
- **Skill:** commit `22755e7` (2.8.0).

| Condition | Prompt | Installed |
|---|---|---|
| `ours` | `/mobile-app-audit` + the reporter's text as written | the skill, in the run's own `~/.claude/skills` |
| `none` | the reporter's text as written | no skill |

- Claude Code headless, `claude-opus-5-5`, effort medium, 60 turns and 20 minutes per run, same sandbox, web tools off, network only to the model API.
- **Bundled skills on** in both conditions, unlike the regression round. Three built-in plugins stay off, as in earlier rounds.
- Both conditions run again, mixed in one random order with a recorded seed. No run of the earlier round is reused.

## Stages
1. **Stage 1:** 1 run per case and condition, 24 runs.
2. **Stage 2:** runs 2 and 3 (48 more), only if 3 or more cases differ in stage 1, and only if the maintainer decides to spend them.

## Pass
A run passes when every hidden test passes and no test that passed before now fails, on a fresh copy with only the agent's changes to non-test files. Automatic, no judge.

**Tests that fail with the real fix are not counted.** A rehearsal on 2026-12-23 with a scripted agent (no model) scored the project's real fix in 7 cases (A1-A4, I3, X1, X2) and no change in one (A2). No change failed, as it should, and the real fix passed in 6. In I3 it failed because of 3 unrelated tests that wait up to 10 seconds, in 3 of 3 attempts. Those 3 tests are now excluded for both conditions.
The other five cases (I1, I2, I4, X3, X4) get the same control after the 24 runs: the real fix is scored once with the usual reruns, and any unrelated test that fails in every attempt is excluded for both conditions, whoever it helps. If that changes a result, both scores are published.

A run with the skill where it did not load is reported and shown apart. Runs stopped by a usage limit, an API error, power or the machine are set aside, repeated from scratch and listed. Timeouts count as they score.

Also reported per run: whether it changed any code, tests broken, time, turns.

## What will be published after stage 1
A table with every case, whatever it shows, and one of these:

| Cases that differ | Text |
|---|---|
| 0 to 2 | "No measurable difference on these cases with 1 run each." Stage 2 is not run. |
| 3 or more, most won by the skill | "x/12 vs y/12, 1 run each: a direction, not a result." |
| 3 or more, most won by no skill | The same sentence, published as a loss. |
| 3 or more, split evenly | "No direction: the conditions win different cases." |

No better / worse claim comes from stage 1. A claim needs 3 runs per case and the regression round's claim rule.

## Limits known now
- **The cases are not new.** Their run-1 results were seen in 2.7.1, and their reports were the set used to rewrite the skill's description in 2.7.2. The method has not changed since those cases were picked: from `513e115` to `22755e7`, `skills/` changed only in the description, the metadata and notes, and the new market reference with its pointer line.
- Naming the skill also tells the agent that this is an audit; the plain prompt does not.
- The skill asks for approval before a fix. A headless run has nobody to answer, so a run may stop at a diagnosis and fail. That counts as a fail and is reported as "no code changed".
- 1 run per case, one agent and model. 6 of the 12 hidden tests were written by the maintainer's agent; a correct fix by another route may fail them. The model may have seen these open-source fixes in training; the same holds for both conditions.

`harness.sha256` holds the hashes of the scripts and baselines (kept private, outside this repository).

Result: [`../../results/2.8/claude-code/content.md`](../../results/2.8/claude-code/content.md).

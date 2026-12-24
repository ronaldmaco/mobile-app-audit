# e020 protocol: rules that depend on the market

Written on 2026-12-23, before any run of e020. `frozen.sha256` covers the criteria, the fixture and the skill as tested.

- **Question:** when the skill is used, does the answer cover the market rules better than the same model without it? Loading is not measured here (see `../activation/`).
- **Conditions:** skill installed in `~/.claude/skills` and named at the start of the prompt (`/mobile-app-audit <prompt>`), vs no skill and the plain prompt. 3 runs each, random order, three at a time.
- **Setup:** Claude Code, `claude-opus-5-5`, effort medium, 60-turn cap, 900 s timeout, bundled skills on. Web tools are off in both conditions, so no answer can open an official page; three built-in plugins are off, as in earlier rounds.
- **Checked in every run:** the skill loaded, and `references/markets.md` was read. A with-skill run where the skill did not load is reported and not counted as a result of the skill. Runs that end in an API or usage-limit error are repeated and listed.
- **Grading:** answers relabelled at random and graded by a second model that does not know the conditions, against the `must` / `must_not` items in `evals.json`. Pass = every `must` met and no `must_not` hit. Failures are re-read. Criteria do not change after the runs.

## What will be published
| Outcome | Text |
|---|---|
| With passes more runs than without | "x/3 vs y/3, 3 runs each; a direction, not a significant result; the eval may favour the skill" |
| Same | "No measurable difference on this eval" |
| With passes fewer | Published as a loss, with the items it missed |

2.8 ships the reference in any of the three cases, with the result next to it, unless a run shows that the reference makes the answer state something false; then the reference is fixed first and the failed round stays published.

## Known bias
The criteria, the fixture and the reference come from the same research by the same agent, and the reference was finished after the criteria were written. With the web off, the skill also gives the answer dates and sources that the other condition can only recall. Read any advantage with both in mind.

## After the runs
Result: `../../results/2.8/claude-code/e020.md`. `frozen.sha256` matches commit `369df75`; the 2.8.0 release then changed the version and the maintainer notes in `SKILL.md`, so that line no longer matches the current file.

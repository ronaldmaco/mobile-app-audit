# Activation on real reports (2.7.2)

Protocol: [`evals/protocols/activation/`](../../../protocols/activation/README.md), written and hashed on 2026-12-13 before any run of sets M and C.

**Question:** with the skill installed as a Claude Code plugin and **not named**, does the agent load it when someone reports a bug in a mobile app, and stay away when the task is not one?

**Setup:** `claude plugin eval` (Claude Code 2.1.326), model `claude-opus-5-5`, one message per isolated session, 4 turns and 300 s per run, 3 runs per prompt. Claude Code's bundled skills were listed next to this plugin. The user's own CLAUDE.md, plugins and other skills were not, per the tool's docs. Each prompt ran on a copy of its app's repository: 10 open-source mobile apps, 4 Android, 4 iOS, 1 Flutter and 1 React Native.

"Loaded" means the session called the `Skill` tool for this skill. A prompt "activates" when it loaded in at least 2 of its 3 runs. Intervals are 95% Wilson intervals over prompts.

## Result
| Set | Description | Bug reports (GitHub) | Store reviews | All reports | Near-miss negatives |
|---|---|---|---|---|---|
| M (measure) | 2.7.1, before | 3/10 | 6/8 | **9/18** (29-71%); 28/54 runs | 0/10; 0/30 runs |
| M (measure) | 2.7.2, new | 10/10 | 8/8 | **18/18** (82-100%); 54/54 runs | 0/10; 0/30 runs |
| C (confirm, sealed until then) | 2.7.1, before | 7/10 | 6/8 | **13/18** (49-88%); 37/54 runs | not run (see deviations) |
| C (confirm, sealed until then) | 2.7.2, new | 10/10 | 8/8 | **18/18** (82-100%); 54/54 runs | 0/10 (0-28%); 0/30 runs |

The pre-set threshold was 80% or more of reports, and 10% or fewer of negatives. The new description met it on M and was confirmed on C, where 18 of 18 reports activated against 13 before.

**What the negatives were:** real issues and pull requests from the same repositories that are not a bug a user would see. They covered CI, docs, dependency bumps, refactors, translations, and server or web code.

**Diagnosis set D** was used to write the description, so it is not evidence. The 12 regression-round reports activated 2/12 before and 12/12 after (2 runs each). On 7 negatives written by Claude, both versions loaded 0 times.

## What changed in the description
- **Before,** it started with what the skill does ("Audit, QA, debug and bug-verify a mobile app…").
- **Now,** it starts with the situation: "Use this skill first whenever someone reports a problem in a mobile app". It also:
  - names the forms a report takes: an issue with steps, a store review, a crash, a complaint;
  - says to load it before reading code, even when the fix looks small;
  - ends with what it is not for.
- **Why:** in the round and in the pilots, the agent read a long technical issue as a plain coding task and went straight to the code.

## Limits
- One agent (Claude Code) and one model (Opus 5.5). Codex, Cursor and the other agents were not measured.
- One message per session. The tool's isolated setup has no user CLAUDE.md, no other plugins, and no long conversation.
- Store reviews are App Store only (Apple's public feed). Google Play has no public feed.
- 18 reports and 10 negatives per set. An 18/18 result still allows a true rate as low as 82%, and 0/10 one as high as 28%.
- The sets were picked by a separate agent using rules we wrote. The person who wrote the description did not read sets M or C, but did read set D.
- The two sets ran on the same 10 apps (M on five of them, C on the other five, for bug reports and negatives).
- Loading is not quality. This measures only whether the skill is used. What it does once loaded is not measured here.

## Deviations from the protocol
1. **Reruns after usage limits.** The plan's 5-hour usage limit stopped runs in M (17 runs), C (8) and D (12). The laptop also went to sleep during M with the new description (7 timeouts and 2 setup failures). Following the protocol, those runs did not count and were rerun until each prompt had 3 valid runs. Valid runs were never dropped.
2. **The old description ran only on C's 18 reports, not on its negatives.** The C rule compares reports between the two versions and needs negatives only for the new one. This was decided after C with the new description had been seen, to save usage, and before any run of the old description on C.
3. **Requests from people who have not read the description** were planned (up to 6 per set) but none were collected. That prompt type is missing.
4. **Prompt texts are not published,** although the protocol said they would be after C. They are other people's writing (issue authors, and App Store reviewers, who are private people). Keeping them private also keeps the sets reusable. The manifest hash in the protocol lets the maintainer prove that the files did not change.

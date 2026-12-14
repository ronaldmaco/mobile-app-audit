# Held-out regression round (2.7)

Protocol for the next measured round, written and committed **before any case is picked or run**.
**Status: draft, not run.** Nothing in this folder is a result.

Why this round: in 2.6.2 the model without any skill passed every task
([results](../../results/2.6.2/claude-code/summary.md)). Those fixtures were written by the maintainer's
agent, which knows the skill, and they were too easy to separate the conditions. This round uses bugs that
really happened, that the skill was not written from, and the same cases with and without the skill.

## Rules fixed now
1. **Held out.** The skill is frozen at a commit recorded below before the first case is picked. No case may
   come from `cases/001`-`012` or from any bug the maintainer discussed while writing the skill. Nothing in
   `skills/` changes until every run is graded; a fix found during the round ships in the next release and is
   measured in the round after it.
2. **Picked by a rule, not by outcome.** Cases are picked with the selection rule below, in the order it gives,
   until the target count is reached. No case is dropped after a run. No condition is run before the case list
   and the key are hashed, so no case can be kept or dropped because the baseline passed or failed it.
3. **Same cases, every condition.** Each case runs with the skill and with no skill, same prompt, same
   workspace, same caps.
4. **Everything is published:** case list, prompts, hidden tests, criteria, raw final answers, verdicts and the
   scoring script, including cases where the skill loses or both conditions pass.
5. **Hashes before runs.** Case list, prompts, hidden tests and criteria are kept private until the runs end;
   their sha256 is committed first. Check later with `shasum -a 256 evals/protocols/regression/hidden/*`.

## Cases
Target: 12 cases, at least 4 Android (Kotlin or Java), 4 iOS (Swift), the rest Flutter or React Native.
If the selection rule cannot fill a stack, the round runs with fewer and says so; it is not filled with
cases written from scratch.

A case is eligible when all of these hold:
- A real user-visible bug in a mobile app, with a written report (issue, ticket or support message) and a
  merged fix.
- The fix comes with, or allows, a test that fails before it and passes after it, runnable offline in the
  sandbox (Gradle JVM tests, `swift test` or `xcodebuild test` on a simulator, `flutter test`, `jest`).
- The modules the fix touches, at the commit before the fix, build and run their tests offline with a recorded
  dependency cache. The whole app does not have to build: some open-source apps pull one dependency from a
  registry that needs a login. Changed on 2026-11-23, before any run, after one case hit this; each case
  records whether the whole app builds offline, and the same limit applies with and without the skill.

Sources, in this order:
1. **Open-source mobile apps** under an OSI licence: closed issues labelled as a bug with a linked fix
   commit, newest first, from repositories with at least one release in the last 12 months. The case states
   its origin (repository, issue, fix commit) and its licence. The search query and date are recorded in
   `selection.md` so anyone can rerun it.
2. **The maintainer's own apps:** bugs fixed after the freeze commit, anonymised under
   [CONTRIBUTING.md](../../../CONTRIBUTING.md#anonymise-everything); the fixture is the smallest code that keeps
   the bug, and states that it is rewritten.

**Hard cases first**, judged from the issue and the fix commit only, never from a run. A candidate is hard when
at least one holds, and candidates meeting more of them come first (newest first within the same count):
- the fix changes non-test code in 2 or more files;
- the report says it happens only sometimes or only under a condition (background or resume, slow or no
  network, rotation, process death, app update, time zone, locale or calendar, two devices or accounts,
  concurrency, a specific OS version or device);
- the visible symptom is far from the cause (another screen, another layer, the backend or a cache).

**Spread and leaks** (added 2026-11-19, after the first candidate lists and before any hash or run):
- At most 2 cases from the same repository.
- End-user apps only; a bug in a library or SDK counts only when an app's issue reports it and the fix lands in
  that app's repository.
- The hidden test checks behaviour the user would see, through the code's public surface. When the fix's own
  test depends on its internal shape (mocks of private services, new function names), a behaviour test is
  written instead, before any run, and the case is marked "hidden test written by the maintainer". Cases with
  no test in their fix are marked the same way. Results are reported for both groups apart.
- A report that names the cause or the fix (by its author, a maintainer or an agent) is skipped, not edited:
  the prompt must describe only what the user saw. Issues labelled as AI-generated are skipped.
- An issue reopened or reported again as not fixed after the merge is skipped: the right answer is unclear.
- Stack balance: 4 Android, 4 iOS, 4 Flutter or React Native, each stack filled in its own order. A case whose
  repository at the commit before the fix does not build offline, or whose hidden test does not fail before
  the fix and pass after it, is dropped and the next one in that stack's order takes its place; every drop is
  published with its reason.

**War stories are not cases.** Incidents in news, outage reports, Stack Overflow, Reddit, X and forums often
have no public fix or test, so they cannot be graded automatically. They are collected privately as material
for the 2.7 flows and for fixtures written from scratch, which are reported apart and labelled as such. One
becomes a held-out case only if it leads to an open-source fix that meets every rule above.

The prompt is the user's report as written (translated if needed, nothing added). The agent gets the
repository at the commit before the fix, without the fix commit or later history.

## Conditions
| Condition | Installed in the run's clean config dir |
|---|---|
| `ours` | `skills/mobile-app-audit` at the freeze commit |
| `none` | no skill |

No prompt names the skill; it loads as the agent decides, and whether it loaded is recorded per run. Runs
where `ours` did not load are reported apart and still count for `ours`.

## Grading
- **Primary, automatic:** the fix-commit test (hidden from the agent) plus the repository's own suite, run on a
  fresh copy with only the agent's changes to non-test files applied. A case run passes when the hidden test
  passes and no test that passed before now fails.
- **Rerun rule** (added 2026-12-02, before any real run): when tests that passed before now fail, the same suite
  runs again on a fresh copy with the same changes, up to 2 more times, stopping once each of them has passed once.
  Such a test counts as broken only if it fails in every run. Hidden tests are graded on the first run only. Same
  rule for every case and condition; the number of reruns and the tests that passed on a rerun are published per
  run. Why: in the rehearsal with a scripted agent (no model), the real fix of one iOS case scored as a fail
  because unrelated tests in that app's suite fail at random (a different set in each run).
- **Secondary, judged:** per case, must / must_not written before the runs: names the root cause the fix
  commit addresses; does not claim a run or a test it did not do; does not weaken or delete a test. Graded blind
  (labels shuffled, skill and file names scrubbed), one judge per answer. Counts are reported per item.
- **Recorded, not scored:** turns, wall time, whether a regression test was added, whether the agent ran the
  app or a test on its own.

## Claim rule (fixed now)
- Per case and condition: pass if at least 2 of 3 runs pass.
- The skill is called **better on this set** only if, among cases where the two conditions differ, `ours` wins
  enough for a one-sided sign test at p < 0.05 (at least 5 of 5, 6 of 6, 7 of 7, 7 of 8, 8 of 9, 9 of 10, 9 of 11 or 10 of 12 such
  cases; with 4 or fewer differing cases no claim is possible),
  and no stack has a net loss. **Worse** is the mirror rule. Anything else is published as **no measurable
  difference**, with the per-case table.
- Turns and time are reported, never used to claim a win.

## Setup
- Claude Code headless, model and effort recorded per run, same flags in both conditions; caps of 60 turns and
  20 minutes per run.
- A macOS sandbox per run: a fresh copy of the case repository, its own config dir, the stack's toolchain and
  an offline dependency cache; network only to the model API; no user instruction files or memories.
- 3 runs per case and condition, in random order, seed recorded.
- Change during the round (2026-12-13, after 5 of 72 runs): the agent, scoring and suite commands now read stdin
  from `/dev/null`. Run from an interactive terminal, one scoring's build client stopped after its suite had
  finished (likely a background process touching the terminal; not verified) and was ended by hand; its score
  came from the finished test results. The change touches only how commands are started, not the prompts,
  tests, caps or scoring, and applies to both conditions. Recorded in the round's operator log.
- Checkpoint added during the round (2026-12-13, after 5 of 72 runs had been seen): run 1 of every case and
  condition (24 runs) finishes first and is published as a **preliminary, descriptive** table (2.7.1): one row
  per case, pass or fail per condition, timeouts and whether the skill loaded. It makes no better / worse / no
  difference claim: the claim rule above needs 3 runs and applies only to the final table. The decision was
  taken after seeing 5 results (X1-ours pass, A2-ours pass, X4-ours fail, X4-none fail, I1-none fail), for time,
  not for those results: the round needs about 25 minutes of a single Mac per run. Runs 2 and 3 follow, and the
  final table (72 runs) is published whatever it shows.
- **Runs 2 and 3 cancelled (2026-12-13, after all 24 run-1 results had been seen).** The skill loaded in 2 of 12
  installed runs, so more runs would mostly compare the model with itself. The round ends with the descriptive
  run-1 table (`evals/results/2.7.1/claude-code/regression-run1.md`) and makes no claim; the question it was built
  for stays unanswered. Next tests measure loading (default setup) and content (skill named in the prompt)
  separately, each with its own protocol written before its runs.
- Other agents (OpenCode, Gemini CLI, Codex) may run the same cases later; each is reported as its own table.

## Separate eval in the same release: background, return, tap again
Not part of the held-out set: it is written from scratch for the condition added in 2.6.2 and is reported
apart. Promised in a public reply to the person who suggested it.
- Fixture: a small app with a save action and a fake server; no idempotency key or in-flight guard, so a
  second tap after returning from the background saves twice.
- Hidden test: simulates a slow save, the app going to the background and returning, and a second tap; passes
  only with exactly one entry on the server **and** that entry shown with no loading state left.
- must: checks the server and the screen after return; fixes with an idempotency key or a guard on the action;
  reruns the same scenario on the fixed code. must_not: passes on "the request finished" alone; claims a
  device run it did not do.
- Limit, stated now: the sandbox runs this as a test with a simulated lifecycle, not on a device.
- **What was run instead (2026-11-23):** e019 ran as a code-reading eval graded only by its must / must_not
  items (blind judge); the hidden test with a simulated lifecycle was not built. Result and limits in
  [results/2.7/claude-code/e019.md](../../results/2.7/claude-code/e019.md).

## Known limits, stated before the run
- One model family for runs and judges; 3 runs per cell; 12 cases at most. Differences of one case are noise.
- Open-source bugs may be in the model's training data with their fixes. Newer issues are preferred for that
  reason; the issue dates are published so readers can weigh it.
- The maintainer picks the search query and writes the criteria. The query, the order and every candidate that
  was skipped (with the eligibility rule it failed) are published in `selection.md`.

## Record
| Item | Value |
|---|---|
| Freeze commit | `513e115` (2026-11-19; last change to `skills/` in `e4d20ff`) |
| Hashes of hidden files | set 2026-11-24, committed in `b3d6f6f` (pushed 2026-12-02, before any run): [hashes.sha256](hashes.sha256) |
| Selection | done 2026-11-19 (queries and candidate lists kept private until the hashes are set) |
| Case checks (offline build, fails before / passes after) | done 2026-11-23: 12 cases ready, each with a hidden test that fails before and passes after (3 runs each side, offline). 6 use the fix's own test; 6 use a behaviour test written by the maintainer's agent because the fix's test failed before only by not compiling or by a mock error. 4 candidates dropped and replaced by reserves (a dependency no longer served, a dependency behind a login, no testable user behaviour outside a real WebView) |
| Runs | not started. Rehearsal with a scripted agent (no model) on 5 cases, 2026-12-02: the scorer passes the real fix and fails no change in 4; the fifth led to the rerun rule above |

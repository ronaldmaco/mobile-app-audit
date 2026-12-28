# Working on this repository

Instructions for coding agents (Claude Code, Codex, Cursor, Copilot, Gemini CLI, OpenCode...) that change this repo. To **use** the skill in an app, see [docs/INSTALL.md](docs/INSTALL.md) instead.

## Maintainer's checkout
If `.private/ESTADO.md` exists, read it before anything else: it holds the current state, the next step, open decisions and how the maintainer's test harness works. Update it when a piece of work ends. Contributors do not have this file.

## Layout
- `skills/mobile-app-audit/SKILL.md`: the core, kept short. Details go in `references/`, loaded on demand.
- `cases/`: anonymised real cases. `evals/`: prompts, fixtures and must / must_not criteria built from them. `examples/`: a full report.
- `scripts/check-anonymised.sh`: anonymisation check. `scripts/install.sh`: installer for any agent.

## Rules
1. **Anonymise everything.** Cases come from private apps. No real app, client, class, field, endpoint, string, exact number or vendor name, in files or in commit messages. Follow [CONTRIBUTING.md](CONTRIBUTING.md#anonymise-everything). Run `scripts/check-anonymised.sh` before every commit; enable the hooks once with `git config core.hooksPath .githooks`.
2. **Stay agent-neutral** in `skills/`. Describe tools by what they do (see the table in `references/device-testing.md`), never by one agent's tool names. Agent-specific notes go in `docs/INSTALL.md`.
3. **Keep the core short.** New detail goes in a reference file; `SKILL.md` only points to it.
4. **Every check says how to verify it** (a command, tool or code path), not only what to look for.
5. **New case = new eval.** Add `cases/NNN-*.md` and an entry in `evals/evals.json` with a minimal fixture written from scratch.
6. **Release:** update `CHANGELOG.md`; bump the version in `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` and `metadata.version` in `SKILL.md`; update the README (version badge, results, roadmap) and the compatibility table in `docs/INSTALL.md`; validate JSON with `python3 -m json.tool`.
7. **Honest claims.** Every number in a public text (README, CHANGELOG, results, badges, the skill description, posts) comes from a raw result file and states its runs, model and limits. Publish losses and ceilings too. Mark anything not verified as not verified. A store or security rule goes in only with its official source and a way to verify it. If a sentence says more than the data, rewrite it, even if the maintainer wrote it. Show this through our own evidence; never call other projects dishonest.
8. Do not push. The maintainer reviews and pushes.
9. **Evals measure what users get.** Learned the hard way twice (the 2.4.1 e014 pilots and the 2.7 regression round, where the skill rarely loaded, so the runs measured the model without it):
   - Check in every run whether the skill loaded before counting any result, and report it.
   - Measure loading and content separately: loading with the skill installed and not named; content with the skill named at the start of the prompt.
   - Loading is measured on text we did not write (real issues, store reviews, requests from people who have not read the description), with near-miss negatives.
   - Keep three prompt sets: one to diagnose, one to measure, one held back to confirm. Whoever edits the description sees only the first.
   - Use a user's default agent setup (bundled skills on, installed the way `docs/INSTALL.md` says), unless the goal is to isolate something; then say so.
   - Write down what will be published for each possible outcome before the runs. Check disk, power and usage limits before a long run.
   - Once a month, read the skills docs and changelogs of the agents in `docs/INSTALL.md`; note changes in the private backlog.
10. **Every eval run has to be worth its cost.** Before proposing one, write down what we will do if the result is yes and if it is no; if that is the same, do not run it. A negative result is fine when it can be used; a run that leads nowhere is not. Do this analysis before proposing, not after being asked. Also:
   - Say what earlier results already show, and leave out cases that cannot add information (they hit the cap or the ceiling in every condition). If the design cannot support a conclusion, change it or drop it.
   - Try the cheapest way first: read existing transcripts, or run 1 to 3 sessions and check them before any more.
   - State sessions and estimated tokens, repeats included, and get the maintainer's approval. The maintainer's harness enforces this; do not go around it.
   - Stop at the first sign that the run is not measuring its question. Finishing the plan is not a reason to continue.

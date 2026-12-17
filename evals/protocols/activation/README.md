# Activation on real reports (2.7.2): protocol

**Status: written and hashed on 2026-12-13, before any run of the sets below.**

**Run 2026-12-13 to 2026-12-17.** Results and the four deviations from this text: [`evals/results/2.7.2/`](../../results/2.7.2/claude-code/activation.md).

Question: with the skill installed as a Claude Code plugin and **not named in the prompt**, how often does the agent load it when someone reports a bug in a mobile app, and how often does it load it when it should not?

Why: in the 2.7 regression round the skill loaded in 2 of 12 runs on real bug reports ([results](../../results/2.7.1/claude-code/regression-run1.md)), while earlier loading tests used prompts written by the maintainer on a small fixture.

## Setup
- `claude plugin eval` (Claude Code 2.1.326), `--ablation none --no-publish --scaffold --runs 3`, model `claude-opus-5-5`, 4 turns and 300 s per run. Each run is a fresh, isolated session: Claude Code's bundled skills and this plugin are listed (checked in the pilot's session `init` events); the user's own CLAUDE.md, plugins and skills are not, per the tool's docs.
- Each prompt runs on a copy of its app's repository at a recorded commit: 10 open-source mobile apps (4 Android, 4 iOS, Immich in Flutter, Mattermost in React Native).
- "Loaded" = the session calls the `Skill` tool for `mobile-app-audit`. In the pilot, when it loaded, it did so at the first tool call.
- A run that ends in an error other than the turn cap (login, usage limit, setup) does not count and is run again; the number of reruns is reported.

## Prompt sets
Picked by a separate agent with fixed rules (newest first, round-robin over the apps, at most 2 per app and set, alternating between sets), so that whoever edits the skill's description never reads sets M and C:
- **D, diagnosis:** the 12 regression-round reports and 3 pilot prompts. The only set used to write a new description.
- **M, measure** and **C, confirm**, 28 prompts each: 10 real GitHub bug reports as written; 8 App Store reviews of 1-3 stars that describe something broken, verbatim; 10 near-miss negatives (real issues or PRs from the same repositories that are not a user-visible app bug: CI, docs, dependency bumps, refactors, translations, server or web code). Up to 6 requests from people who have not read the description may be added to each set, under the same rules, before that set's first run.
- Store reviews are written by private people: their text is not published, only the feed, review id and date.
- The manifest of every case file (224 files) has sha256 `5e846e29b3eb9e5979a6ddcc82fe7c7f05f23b3ae0eed9be938106faf464baa9`. Case texts are published after set C is run.

## Measure and threshold (fixed now)
- Per prompt: k of 3 runs loaded; a prompt "activates" when k is 2 or more.
- Per set and type: share of prompts that activate, with a 95% Wilson interval over prompts (not runs); share of runs as a second figure.
- **Pass:** in M, 80% or more of the positive prompts (reports and reviews) activate, and 10% or fewer of the negatives.
- **If M does not pass:** a new description is written from set D only, measured on M against the current one, and confirmed on C. It ships only if C shows more positive prompts activating with negatives still at 10% or fewer.

## What gets published (fixed now)
| Outcome | Statement |
|---|---|
| Pass | "Loaded on its own for X of N real reports, and for Y of Z tasks it should not take" (Claude Code, Opus 5.5) |
| Fail, then fixed by a new description | Both figures, before and after; the after figure from set C |
| Fail, not fixed | The figure, and the advice to name the skill (already in the README) |
| Always | One agent and model, one message per session, the eval tool's isolated setup, sets picked by rules we wrote |

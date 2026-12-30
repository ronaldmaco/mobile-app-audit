# Finished versions

What each version added, oldest first. What comes next is in the [README](../README.md#roadmap); every change, in the [changelog](../CHANGELOG.md).

- [x] **2.1** Impact map, ground-truth oracle, lighter core with references loaded on demand
- [x] **2.2** Seven anonymised real cases, eval set, example report, anonymisation check in CI
- [x] **2.3 Any agent:** tools described by what they do, installer for any agent, `AGENTS.md`, per-agent install guide and compatibility results
- [x] **2.4 Android:** five real Android cases (Kotlin, legacy Java), Kotlin evals, sibling check method across platforms
- [x] **2.5 Trigger:** the skill loads for reported mobile bugs, trigger eval in `evals/triggers.json`, e014 eval hardened and piloted (ceiling reached; kept as a regression check)
- [x] **2.6 Audit depth:** autopsy and future-risk modes, first-time user sweep, build health gates, measured performance, a security reference and store rules confirmed on the official pages (each check with a way to verify it), evals e015-e018, a demo GIF from a real simulator run
- [x] **2.6.1 Next to neighbours:** which skill loads when mobile-mcp and agent-device skills are installed too ([results](../evals/results/2.6.0/claude-code/coinstall.md)); a security review request loaded no skill, fixed in the description and re-measured; license and version in the skill's own metadata
- [x] **2.6.2 Head-to-head:** against other mobile QA skills and no skill on the same tasks; no measurable advantage with these fixtures ([results](../evals/results/2.6.2/claude-code/summary.md))
- [x] **2.7 Background mid-save:** eval e019 from a public suggestion, 2/3 with the skill vs 0/3 without, 3 runs each ([results](../evals/results/2.7/claude-code/e019.md))
- [x] **2.7.1 Real bugs, run 1:** 12 real bug reports from open-source apps; the skill loaded in 2 of 12 runs, so the round makes no claim ([results](../evals/results/2.7.1/claude-code/regression-run1.md)); installer fixed for Claude Code; how to name the skill in each agent
- [x] **2.7.2 Loading:** the description rewritten so the skill loads on real bug reports and store reviews: 18/18 vs 13/18 before on a sealed set, 0/10 near-miss negatives ([results](../evals/results/2.7.2/claude-code/activation.md))
- [x] **2.8 Markets:** checks for rules that depend on where an app is published (consent before tracking, data rights, age signals, store fields per market), each with its official source; eval e020: 3/3 with the skill named vs 0/3 without, 3 runs each, favours the skill ([results](../evals/results/2.8/claude-code/e020.md))
- [x] **Content, measured on 2.8:** 12 real bug reports, the skill named vs no skill, 1 run each: 8/12 vs 7/12, no measurable difference ([results](../evals/results/2.8/claude-code/content.md))
- [x] **2.8.1 Missing laws:** ad opt-out (California), children's data (US, UK, Brazil), user content (UK) and Brazil's data law, each compared with its official source; four privacy checks from a review of a real app. Not measured: eval e021 is written, not run ([changelog](../CHANGELOG.md))
- [x] **2.9 Flows:** how to check payments and store purchases, codes and 2FA, social login, passkeys, magic links, account deletion, forced update, offline changes, uploads and permissions, with the platform rules read on official pages. Not measured; used on one real iOS app, code only ([changelog](../CHANGELOG.md))
- [x] **2.10 React Native and Expo:** a reference with security, stability, performance and standards checks, each with how to verify it; one case and eval e022, not run. Not measured; from one real iOS app, code and some simulator checks. The other stacks once planned for this version are still to do ([changelog](../CHANGELOG.md))
- [x] **2.11 Watch apps and Objective-C:** a reference for watchOS and Wear OS (delivery, messages with the phone, workouts, sensors) and what to look for in Objective-C; one case and eval e023, not run. Not measured; from the code of one real app, with a message test on Apple simulators and nothing run on a real watch or on Wear OS. "Wider cases", once planned as 2.11, moves to 2.12 ([changelog](../CHANGELOG.md))

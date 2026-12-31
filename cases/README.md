# Real cases

The core method and the patterns come from real audits on iOS and Android. Case 015 is the exception: it comes from an open-source app whose team found the fault. The security, store and future-risk references added in 2.6 come from official documentation and OWASP MASVS instead, and say so. Each case is **anonymised**: the domain, names and numbers are changed, and only the mechanism is kept.

| # | Case | What it taught the skill |
|---|---|---|
| [001](001-dropped-filter-returns-everything.md) | A filter fix made the list ignore the filter | Impact map, ground-truth oracle, "never hide the user's input" |
| [002](002-write-used-as-read.md) | The profile was "read" with an empty PUT | Reads must use read methods |
| [003](003-valid-preferences-empty-home.md) | Valid preferences, empty Home | Combination sweep; the right result for empty data depends on the screen |
| [004](004-sdk-lifecycle-launch-crash.md) | The app did not launch with the new SDK | Launch with the submission toolchain before you submit |
| [005](005-analytics-switch-and-logout-leaks.md) | Analytics off, still tracked; logout kept the user | Consent must reach every SDK; where caches live |
| [006](006-same-crash-in-sibling-apps.md) | The same crash in two sibling apps | Unpaired system events; sibling check |
| [007](007-silent-failures-and-late-images.md) | Endless spinners, 4xx as success, wrong images | Status codes, cell reuse races |
| [008](008-fixes-never-reached-the-other-platform.md) | The iOS fixes never reached Android | A cheap sibling check, platform by platform |
| [009](009-loading-flag-never-reset.md) | A loading flag that never resets | Clear in-flight flags on every outcome |
| [010](010-errors-without-body-and-cache-as-success.md) | Offline errors vanish; failed writes "succeed" from cache | Transport errors and cache fallbacks |
| [011](011-random-getter.md) | The card opens a different item than it shows | Non-deterministic getters, empty `random()` |
| [012](012-shared-enum-mutated.md) | Analytics context leaks between screens | Mutable shared constants |
| [013](013-paid-then-told-no-balance.md) | The card is charged, then "not enough balance" | A payment followed by a second step that fails |
| [014](014-heart-rate-negative-on-the-phone.md) | The watch is right, the phone shows a negative value | Values at the limit of the type used to send them |
| [015](015-one-file-stops-every-upload.md) | One file that cannot be read stops every upload | One failed item must not stop a queue |

The cases are also an **[eval set](../evals/)**: each one has a prompt, a small fixture, and a list of what the answer must and must not do, so every release can be measured. Run it with and without the skill to see what the skill adds.

Every file starts with the note "Real case, anonymised". To add one, see [CONTRIBUTING.md](../CONTRIBUTING.md).

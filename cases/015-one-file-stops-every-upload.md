# Case 015: one file that cannot be read stops every upload after it

**Stack:** mobile app with an upload queue. **Mode:** A. **Evidence:** code before and after the fix, and the team's description of it; not run by us.

> Real case, anonymised.

**Origin:** an open-source app that the maintainer did not build. Its own team found the fault and fixed it; we read it in the public history. The skill did not find it.

## Report
None that we know of.

## What happened
The queue checked that each file existed, then read it and sent it. For one file the check said yes and the read failed. The error was caught outside the loop, so the run ended there. The next run took the same file, failed in the same place, and this could go on for a long time. The files behind it were not sent in that run.

"Exists" does not mean "can be read": the system may refuse access to it, or have only a remote copy.

## How to prove it
- Code: find the `try` around the queue. If it is outside the loop, one failure ends the run. Then see what the next run starts with.
- Test with a fake store: three items, reading the first one throws. The other two must be sent, and the first must end in a state that the user can see.
- Three readable items with no network: nothing is marked as failed for good, and all three wait.

## Fix
This is our proposal; the team's own fix covered one cause.

Catch per item and tell the causes apart. A file that cannot be read gets its own state, with a text for the user, and the queue goes on. No network, a signed-out user, or a server that asks to slow down stops the run and keeps every item. Moving the `catch` inside the loop without this turns one lost connection into a failed request for every file.

## Skill coverage
| Gap | Added in 2.12 |
|---|---|
| The offline queue checks covered server errors, not a local file that cannot be read | `references/flows.md` section 4 |

# Case 014: the watch shows the right value, the phone shows a negative one

**Stack:** Wear OS app and Android phone app (Kotlin). **Mode:** C (watch). **Evidence:** code, plus the conversion run on its own; no watch was used.

> Real case, anonymised.

## Report
None. Found while reading the watch code of a real app.

## What happened
The watch sent each sensor value to the phone as one byte, and the phone read that byte as a signed number. Values up to 127 arrive intact; 130 arrives as -126. For a pulse that is any hard effort. For a value that keeps growing, such as metres covered, it is almost every session, and above 255 the original value cannot be recovered.

A test with a person at rest would pass. The watch screen is right, so the watch looks fine.

Not seen on a device. In that app the package names of the watch and phone apps also differed, so by Google's rules the messages would not be delivered at all; the negative value would show only once that is fixed.

## How to prove it
- Code: find where the value becomes bytes and where it is read back; compare the range of the type with the range of the value.
- A unit test with no device: encode and decode 0, 127, 128, 200 and 300.
- Emulator or watch: set a pulse above 127 and compare both screens.

## Fix
Send the value in a type that holds its full range (four bytes, a `DataMap` or text) and use the same code to write and read it. Old and new versions can be installed at the same time, so give the new format its own path. Values saved before the fix stay wrong: say what happens to them.

## Skill coverage
| Gap | Added in 2.11 |
|---|---|
| Nothing about watch apps | `references/watch.md` |
| No check for values at the limit of the type used to send them | `references/watch.md`: values at the limits |

# Watch apps: watchOS and Wear OS

Read it when the project has a watch app or the phone app talks to one. **S** code or package, **D** paired simulators or emulators, **R** real watch. Mark what needs **R** and was not tried as not verified.

## Both platforms
- **The watch app reaches the user.** Look in the store build, not only at a target that compiles. iOS: `<App>.app/Watch/` contains the watch app; in the project, the phone target (a stub in watch-only apps) embeds it. Wear OS: it has its own upload; ask for the Play Console release. (S)
- **Values at the limits.** Send heart rate 127, 128 and 200, and 300 steps. The phone shows what the watch shows. One signed byte turns 130 into -126. After a format change, old and new versions must still work together. (S + D)
- **The other side is not there.** Phone app closed, watch out of range. Start, end and results arrive later or show an error, not only a log line. (S + D)
- **One full workout.** Start, screen off, app killed, open again, end: one saved result with the right totals. (S + D; screen off and sensors R)
- **Start, stop, start again** within the length of any timer: a timer from the first session must not stop the second. (S + D)
- **"Connected" means our app answers,** not that some watch is paired. (S + D)

## watchOS
- **The workout is saved:** after `endCollection`, call `finishWorkout`, or `discardWorkout` on purpose. Then look for it in Health. Nil without an error means a locked device, not a failure. (S + D)
- **Recovery:** after a crash in a workout the system calls `handleActiveWorkoutRecovery`; the app calls `recoverActiveWorkoutSession` and sets the data source and delegates again. (S)
- **Every message with a reply handler gets a reply.** Search `didReceiveMessage` with `replyHandler`: each path must call it; without a reply the sender may wait minutes for an error. (S + D)
- **Screens updated on the main thread:** `WCSessionDelegate` methods run on a background thread. (S)
- **Changing watch:** in the iPhone app, `sessionDidDeactivate` calls `activate()`. (S)
- **HealthKit units:** the unit in `doubleValue(for:)` must fit the type; a count unit on energy throws an exception. "Authorisation succeeded" does not mean that the user allowed it; a denied read looks like no data. Test it. (S + D)
- **Complications:** a registered one shows data. ClockKit is deprecated since watchOS 10 (WidgetKit replaces it). (S + D)

## Wear OS
- **Same package name and signature** as the phone app if they exchange data; otherwise Google Play services does not deliver it. Compare `applicationId` in both modules and the signing of both release builds. (S)
- **Heart rate on Wear OS 6:** apps that target API 36 need `android.permission.health.READ_HEART_RATE`, not only `BODY_SENSORS`. (S + D)
- **Steps:** `TYPE_STEP_COUNTER` counts since the last reboot. Subtract the value at the start of the workout. (S)
- **Measuring with the screen off:** a workout runs in a foreground service (Google recommends `ExerciseClient` with an ongoing activity). Sensors read only from an activity are a lead: check on a watch. (S + R)
- **Finding the other app:** query a capability from that app's `wear.xml` (phone or watch); a connected node may not have it. (S)

## Sources
Official pages read on 2026-12-30; reopen before citing. developer.apple.com: `WCSessionDelegate`, `HKWorkoutBuilder.finishWorkout`, `recoverActiveWorkoutSession`, `HKQuantity.doubleValue(for:)`, ClockKit. developer.android.com: "Data Layer overview", "Discover devices", "Package and distribute", "Wear OS 6 changes", "Record an exercise with ExerciseClient", `Sensor.TYPE_STEP_COUNTER`. The rest: one real app, code only.

# Runtastic 0.141 (141)

Recovered from ExplorerBeta121.apk (SHA-256 5bbbb9de3bac9fa4e90cdadf977550f3ed5a5f084a015c082e16c616caa1f2f5).
Package dev.running.explorer.beta, version 0.141 (141), min API 29, target 35.

## Build

On Linux x86-64 with Java 21 and keytool, run `./gradlew assembleDebug`.
Gradle 8.12 downloads once. The Unix wrapper sets GRADLE_USER_HOME=/tmp/gradle.
In a sandbox that blocks Gradle daemon sockets, run `bash tools/package.sh` directly.
Apktool 2.11.1 and the signing and alignment tools from Android Build Tools 35 are bundled.
The build replaces build/outputs/apk/debug/Runtastic-0.141.apk after verification and removes older Runtastic and ExplorerBeta APKs in that directory. Temporary unsigned files are removed on exit.
Run `./gradlew clean` to clear project build products. The temporary Gradle cache shares the workspace filesystem. Monitor usage with `df -h .`.


## Editing

This is an Apktool recovery project. The original Kotlin, Gradle configuration, tests and development history were unavailable.
Edit app/AndroidManifest.xml, app/apktool.yml (version and SDK), app/res and app/assets directly.
The executable app code is in app/smali_classes{2,4,6}/explorer. Search .source directives for Kotlin filenames.
Start in smali_classes4 for MainActivity, dashboard, Samsung Health, plan editing and runner rendering.
Classes 2 and 6 contain supporting models, workouts, records and UI. The remaining three DEX files preserve libraries and generated resource classes. Keep resource IDs stable.
reference/sources/explorer is a read-only JADX 1.5.2 interpretation of the baseline. It is outside the build and does not track edits. JADX reported five errors and left 140 method stubs. Consult Smali for complete instructions.

## Weekly UI in 0.137

The two-page section pager uses the poster variant of WeeklyPlan. The legacy layout remains in Smali. The ticket gestures, selection animation and warp are in weekly/Tickets.kt. The compile-only declarations in weekly/Bridge.kt correspond to app/smali_classes6/explorer/TicketBridge.smali. This calls the original tapDay and showEditor methods on the current draft.

app/classes7.dex contains the compiled Kotlin additions and ships in the project for normal packaging. After editing weekly Kotlin, run `bash weekly/compile.sh` first. It expects Gradle 8.12 libraries under /tmp/gradle-8.12/lib, Android API 35 android.jar in /tmp/android-35 and build tools d8.jar in /tmp/android-15/lib. Run `python3 weekly/verify.py` after creating the ZIP to verify the bridge and APK contents.

Device checks pending. Try a full cycle through workout types, edit and cancel, edit and save, swap two days and save, then switch to Yearly and back. Paused days are protected.
Expanded day artwork uses weekly/Paper.kt for the date and workout strips. The notes pill uses TicketBridge.pill in Smali.
Weekly and Yearly share the Training ticket effect. The section target changes only the ticket effect key and direction. The heat map retains its separate fold animation.

## Settings and backups

The bottom carousel uses positions -1 and 3 for the same private Settings activity. Normal navigation stays in 0..2. The Android document picker creates separate unencrypted ZIPs. Both carousel ends show a gear icon. Choose Apply Backup in the matching card and confirm replacement. Only open trusted ZIPs. Restore stages files, validates the archive and reloads the app on success. Plan ZIPs are limited to 16 MiB and races to 2 GiB with a 64 MiB limit per photo.

weekly/Settings.kt hosts the UI and weekly/Backup.kt writes schema 1 ZIPs. Each has manifest.json. workout-plans.json stores the week-plan, calendar-overrides and weekly-completion preference maps with type tags. Scalars are strings and sets are arrays. Race ZIPs preserve the native .finish records and album images in race-album/. Keep these archives private.

The JVM sample in weekly/tests/BackupTest.kt runs with weekly/Backup.kt and org.json:json:20240303. Android uses the system JSON implementation. The Android file picker, touch navigation and real device data still need device testing.
My Races uses RaceWindow.kt to include the selected historical year in Samsung month sync and to filter the picker by local start year. Run weekly/tests/RaceWindowTest.kt with RaceWindow.kt on the JVM for date checks.
The Samsung race picker defaults to morning starts (before 12:00 local time) for each picker session. Morning.kt supplies the Android switch, TicketBridge remembers its state, and RaceWindow applies the year and time predicate.
BibColor.kt selects the dominant chromatic hue from the existing bib, and BibTint.kt shares the resulting tint with RaceGlass. Run weekly/tests/BibTest.kt with BibColor.kt on the JVM.

## Run distance corrections
In Samsung running details, choose Edit Distance to save a local correction or Reset to remove it. The UI applies the correction to workout details, reports, weekly summaries, cached training metrics, heatmap distances and linked race distances. Cached summaries and linked races use the exact workout start instant. Ambiguous duplicate corrections for one start time are skipped there. Saving or resetting an edit updates the displayed summaries without rewriting the Samsung cache. The app keeps the original Samsung record and sample data intact. Corrections are stored in run-distances preferences keyed by Samsung UID and start time with a time and type fallback. They are separate from plan and race backups.

## Training calendar in 0.137
Yearly and the expanded statistics share a year in Compose state, initially the device year. The dropdown offers the current year back to 2012. The current year includes elapsed months plus this month. Prior years show January through December. The sync key includes the Training and My Races years and keeps the rolling twelve months for recent data. The daily streak summary uses the journal within the selected period. The All time shortcut remains available.

Heatmap colours use the existing running distance scale. The map adds Samsung OTHER sessions as strength, matching Weekly. A mixed day has a lime band. Five or more recorded runs and strength sessions in a Monday through Sunday week stripe its empty cells. Manual plan marks do not add sessions. Running metrics use corrected running distances and exclude strength sessions.

YearData.kt includes compile-only declarations for DayRuns and SessionRef. The build excludes these two classes from classes7.dex. The packaged app uses the existing model definitions.


## Expanded Weekly card
The close action is centered under the open card. The Samsung Health pill and recorded stats rows open the existing workout detail viewer. For multiple matches the viewer retains the original day’s session list. The compile-only Effort declaration in Corrections.kt is excluded from the APK.

CorrectionTest.kt tests the saved key formats, daily totals, pace, missing distances, duplicate keys and reset. Verify on a device by changing an imported distance, closing the viewer, checking the weekly and annual metrics, reopening after restart and resetting the correction.

## Expanded day layout in 0.137
The active Weekly page renders the selected date in a separate Compose dialog over the dimmed grid and footer. DayDialog.smali and YearKt$PosterWeek$3.smali use the window constraints, a 22 dp horizontal margin and 20 dp vertical margin. The graphic and the 58 dp close area are measured before the weighted, non-filling details column. Only the existing inner scroll viewport can scroll. DayRecord.smali dismisses the day before opening the full Samsung workout. The pill has 12 dp of additional top padding.

On a phone, test a short match, a long multi-set strength day, increased font size and a rotation. Verify the last exercise remains reachable, the close control stays in place and Back returns to Weekly. The layout checks in weekly/tests/card_layout.py are arithmetic and source checks, not rendered device tests.

## Day animation
Expanded.tile records the weekly tile bounds before selection. While the dialog is active the selected tile retains its layout slot but skips drawing. Expanded.motion moves the poster from that slot and reveals the details as it expands. The close button, backdrop and Back share the return animation. MotionTest.kt checks spring endpoints, overshoot and scale. Check all seven positions on a phone, including closing during the opening animation.

## Synchronized return in 0.137
The card and surrounding graphics layers use the same frame-driven progress. Their positions are calculated in screen coordinates across the two windows. The closing curve settles without overshoot over 420 ms at normal Android animator scale. The dim layer recedes with the card. MotionTest.kt samples the trajectory at 60, 90, 120 and 144 Hz. These checks do not measure GPU frame times. Test the X, outside tap, Back and a dismissal during opening on a phone.

## Momentum and rendering in 0.138
This supersedes the fixed 420 ms return. Expanded.Flight uses Choreographer timestamps to advance two damped springs until both position and velocity settle. The selected poster has less rebound than the surrounding tiles. Reversing mid-flight keeps velocity. The original tile and dialog use the same trajectory during the artwork handoff. A graphics layer isolates the detail content from the animated reveal clip. Legacy per-day animation targets stay idle.

MotionTest.kt checks spring motion, missed frame equivalence and mid-flight reversals. To evaluate actual display performance, record a system trace of repeated taps and closes at 120 Hz and check FrameTimeline for missed deadlines on both the activity and dialog.

## Opening in 0.139
The selected tile stays visible while the dialog measures and records the detail layer. The opening springs start only once both are ready. The return uses the unchanged 0.138 spring parameters and frame callback. MotionTest.kt also checks that position, velocity and settling mirror across the two directions under identical frame intervals.

## Single-window opening in 0.140
DayHost mounts a ComposeView in the activity content root while Weekly is live. It shares the parent composition context, passes touches through when idle and detaches when disposed. DayDialog now renders inside that host. The activity BackHandler continues to dismiss the day. Opening bounds the time step following missed frames, allowing the movement to take slightly longer during stalls. Closing uses the previous uncapped spring step.

Check the first tap and repeated taps on a device, including Back, the close button, workout detail links, scrolling long workouts, switching weeks, and switching away from Weekly. The timing tests simulate delays and cannot establish physical device frame rates.

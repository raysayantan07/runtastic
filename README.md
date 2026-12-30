# Runtastic

![Running mark](Runtastic.svg)

An Android training planner and workout journal with Samsung Health integration. Plan a week, review completed sessions, browse yearly activity, archive races with bibs, and export a single workout for coaching.

My Achievements groups the race collection and interactive milestone cards. In Milestones, swipe through earned cards or tap the count for locked milestones. Tap a card to lift it, drag to tilt, swipe to flip and use Back to return to the gallery.

Choose Arcane or Legacy with the 0.159 carousel and refreshed metal finishes in Settings → Milestone Cards. Both themes use the same earned milestones.
Newly earned cards appear in a celebration. Tap View Milestones to watch the card enter the carousel. Try Settings → Milestone Cards → Preview milestone unlock for a temporary sample.

Long-press the Milestones carousel to open a three-column binder. Scroll vertically, tap an earned card or empty spot to inspect it, and use Back to return to the same spot. Long-press a slot to return to the carousel.

## Backups

Let your workout history load before opening Settings → Backups → Save ZIP. Wait for “Saved and verified” and the file size before relying on the backup. Keep the unencrypted ZIP private. It includes plans and schedule changes, race records with workout links and photos, local distance corrections, earned cards and daily streak history. Runtastic cannot verify Samsung account identity. Use only your own files.

To restore, save a current backup first. Choose Restore, select the ZIP, uncheck anything you want to keep as is, then review and confirm. Selected stores are replaced. Live workouts can still earn milestones and streaks. The app does not write to Samsung Health or back up the full Samsung workout database. Use Import an older backup for single-category ZIPs.

## Install

Download the APK from [GitHub Releases](https://github.com/raysayantan07/runtastic/releases). Choose the highest published version and open it on Android 10 or newer. Confirm the Android update prompt. If Android reports a signing conflict, stop and check the certificate. Uninstalling removes app data.

The migration baseline is 0.141. Install 0.142 manually once. Then open Settings → Software Update → Check for Updates. Review the notes, tap Download and Install, and approve in Android. Allow installation from Runtastic only if you trust the release. You can revoke this permission afterward. Automatic checks run at launch at most every 12 hours and can be switched off. GitHub receives ordinary public API requests with no workout information. Availability of Samsung Health depends on the device, SDK access and permissions. Workout exports and backups may contain health information. Store them privately. No real workout screenshots are included.

## Build

Use Ubuntu x86-64, JDK 21, Python 3, curl, zip and the Android SDK. Set ANDROID_HOME, install platforms;android-35 and build-tools;35.0.0 with sdkmanager and accept the SDK licences. The wrapper downloads Gradle 8.12. Kotlin 2.0.21 comes from that distribution. Apktool 2.11.1 repackages the recovered Compose application.

```sh
export GRADLE_USER_HOME=/tmp/gradle
export GRADLE_HOME="$(./gradlew -q compilerHome | tail -1)"
bash tools/test.sh
bash weekly/compile.sh
bash tools/package.sh --unsigned
python3 weekly/verify.py build/outputs/apk/unsigned.apk
```

An unsigned APK is for validation only. The [release workflow](.github/workflows/release.yml) signs approved builds with the existing key. See [development instructions](AGENTS.md), [release setup](docs/SIGNING.md), [project context](PROJECT_CONTEXT.md), [history](CHANGELOG.md) and [priorities](ROADMAP.md). The original project was recovered from an APK. Compiled libraries and some original functionality remain binary. Third-party components retain their own licence terms.

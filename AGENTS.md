# Continuing Runtastic

Read PROJECT_CONTEXT.md and the most recent CHANGELOG.md entries. Check git status, log, tags and published releases. Tags and local files alone do not establish publication. Work from the GitHub checkout and keep unrelated edits intact.

## Architecture

- app/apktool.yml defines version and SDK. The manifest, resources and assets live in app. Preserve package dev.running.explorer.beta, SDK permissions, resource IDs and Samsung signing identity.
- The app is reconstructed. app/smali_classes2 contains workout models. Classes 4 contain MainActivity, Samsung access, dashboard and plan editing. Classes 6 contain YearKt and the TicketBridge adapter. Original binary DEX 1, 3 and 5 are necessary dependencies. reference is read-only JADX guidance and can be stale.
- weekly/*.kt builds DEX 7 using weekly/compile.sh. Exclude compile-only model classes and TicketBridge stubs. Validate exact JVM method descriptors and register types. Keep app/classes7.dex regenerated when Kotlin changes until the binary is retired. See docs/RECOVERY.md for historical implementation notes.
- Keep black backgrounds, condensed display typography, gold controls outside Settings, orange Settings actions, high-contrast activity colours, tactile gestures, shared spring motion and accessible targets. Preserve the existing return animation. Avoid unrelated redesigns.

- Keep schema 2 ZIP selection and older category imports compatible. Validate all 31 restore combinations with synthetic data. Streak evidence feeds consistency only. Never synthesize Samsung records.

## Safe changes and releases

Use git diff and targeted file searches. Test affected pure Kotlin logic and relevant adapters. Run bash tools/test.sh, weekly/compile.sh as needed and weekly/verify.py against a matching APK. Use GitHub Actions for packaging. Do not create source ZIPs per version. Set GRADLE_USER_HOME=/tmp/gradle. Remove obsolete APK outputs after successful packaging and keep workspace usage below 50%.

Never commit secrets, signing material, personal screenshots, health records or backups. Use synthetic fixtures. Never replace the original signing key or clear stored data. Keep plan, race, completion, progression, cache, distance and preferences schemas compatible. Get owner approval before irreversible architecture, security, signing or public distribution changes. Do not claim device success without owner confirmation.

Commit and push meaningful checkpoints to the authorised remote. Do not force-push. Increment versionCode once per release and use versionName 0.N matching code N. Update CHANGELOG.md under an exact second-level version heading, PROJECT_CONTEXT.md, ROADMAP.md and affected instructions. Push main, then annotated tag v0.N. Wait for the workflow, check the published APK, digest, certificate and release URL. Report any blocked or pending step. Manual workflow runs produce artifacts only. Never sign untrusted PR code.

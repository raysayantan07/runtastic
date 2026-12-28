#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
lib=/tmp/gradle-8.12/lib
tmp=$(mktemp -d)
java -cp "$lib/*" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -no-stdlib -no-reflect -classpath "$lib/kotlin-stdlib-2.0.21.jar:/tmp/android-35/android.jar" -Xlambdas=class -Xsam-conversions=class weekly/*.kt -d "$tmp/bin"
(cd "$tmp/bin"; zip -q "$tmp/classes.jar" explorer/*.class -x explorer/TicketBridge.class explorer/SessionRef.class explorer/DayRuns.class explorer/Effort.class explorer/Run.class explorer/Sample.class)
java -cp /tmp/android-15/lib/d8.jar com.android.tools.r8.D8 --min-api 29 --lib /tmp/android-35/android.jar --classpath "$lib/kotlin-stdlib-2.0.21.jar" --output "$tmp" "$tmp/classes.jar"
cp "$tmp/classes.dex" app/classes7.dex

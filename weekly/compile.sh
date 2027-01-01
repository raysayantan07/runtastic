#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
source tools/env.sh
[[ -f "$android" && -f "$d8" ]]
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
java -cp "$lib/*" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -no-stdlib -no-reflect -classpath "$lib/kotlin-stdlib-2.0.21.jar:$android" -Xlambdas=class -Xsam-conversions=class weekly/*.kt -d "$tmp/bin"
(cd "$tmp/bin"; zip -q "$tmp/classes.jar" explorer/*.class -x explorer/WorkoutCache.class explorer/CalendarRead.class explorer/Circuit.class explorer/Exercise.class explorer/Leg.class explorer/RepeatPair.class explorer/TicketBridge.class explorer/SessionRef.class explorer/DayRuns.class explorer/Effort.class explorer/Run.class explorer/Sample.class explorer/BreakDays.class explorer/LogDay.class explorer/WeekSession.class explorer/Finish.class explorer/RunAim.class explorer/Program.class)
java -cp "$d8" com.android.tools.r8.D8 --min-api 29 --lib "$android" --classpath "$lib/kotlin-stdlib-2.0.21.jar" --output "$tmp" "$tmp/classes.jar"
cp "$tmp/classes.dex" app/classes7.dex

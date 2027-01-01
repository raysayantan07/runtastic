#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
source tools/env.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
json=${JSON_JAR:-$GRADLE_USER_HOME/json-20240303.jar}
digest=3cf6cd6892e32e2b4c1c39e0f52f5248a2f5b37646fdfbb79a66b46b618414ed
valid_jar() {
  [[ -f $1 ]] && echo "$digest  $1" | sha256sum --check --status
}
if ! valid_jar "$json"; then
  mkdir -p "$GRADLE_USER_HOME"
  for base in https://repo.maven.apache.org/maven2 https://maven-central.storage-download.googleapis.com/maven2; do
    if curl --fail --silent --show-error --max-time 30 -o "$tmp/json.jar" "$base/org/json/json/20240303/json-20240303.jar" && valid_jar "$tmp/json.jar"; then
      mv "$tmp/json.jar" "$json"
      break
    fi
  done
fi
valid_jar "$json" || { echo 'Unable to obtain verified org.json 20240303' >&2; exit 1; }
cp="$lib/kotlin-stdlib-2.0.21.jar:$json"
sources=(weekly/{Backup,Restore,BibColor,CoachModels,CoachReport,DistanceMath,Corrections,YearData,RaceWindow,FoilMotion,Awards,DayMotion,WorkoutIdentity,PlanMatching,StrengthSteps,DayWorkouts}.kt)
if [[ -f weekly/ReleaseInfo.kt ]]; then sources+=(weekly/ReleaseInfo.kt); fi
java -cp "$lib/*" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -no-stdlib -no-reflect -classpath "$cp" "${sources[@]}" weekly/tests/*.kt -d "$tmp"
for file in weekly/tests/*Test.kt; do
  java -cp "$tmp:$cp" "explorer.$(basename "$file" .kt)Kt"
done
python3 weekly/tests/card_layout.py
python3 weekly/tests/archive_positions.py
python3 weekly/tests/race_shelf.py

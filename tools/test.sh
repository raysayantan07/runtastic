#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
source tools/env.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
json=${JSON_JAR:-$GRADLE_USER_HOME/json-20240303.jar}
if [[ ! -f $json ]]; then
  mkdir -p "$GRADLE_USER_HOME"
  curl --fail --retry 3 -o "$json" https://repo.maven.apache.org/maven2/org/json/json/20240303/json-20240303.jar
fi
echo "3cf6cd6892e32e2b4c1c39e0f52f5248a2f5b37646fdfbb79a66b46b618414ed  $json" | sha256sum -c -
cp="$lib/kotlin-stdlib-2.0.21.jar:$json"
sources=(weekly/{Backup,Restore,BibColor,CoachModels,CoachReport,DistanceMath,Corrections,YearData,RaceWindow,DayMotion}.kt)
if [[ -f weekly/ReleaseInfo.kt ]]; then sources+=(weekly/ReleaseInfo.kt); fi
java -cp "$lib/*" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -no-stdlib -no-reflect -classpath "$cp" "${sources[@]}" weekly/tests/*.kt -d "$tmp"
for file in weekly/tests/*Test.kt; do
  java -cp "$tmp:$cp" "explorer.$(basename "$file" .kt)Kt"
done
python3 weekly/tests/card_layout.py

export GRADLE_USER_HOME=/tmp/gradle
if [[ -z ${GRADLE_HOME:-} ]]; then
  GRADLE_HOME=$(./gradlew -q compilerHome | tail -1)
fi
lib="$GRADLE_HOME/lib"
sdk=${ANDROID_SDK_ROOT:-${ANDROID_HOME:-}}
android=${ANDROID_JAR:-$sdk/platforms/android-35/android.jar}
d8=${D8_JAR:-$sdk/build-tools/35.0.0/lib/d8.jar}
test -f "$lib/kotlin-stdlib-2.0.21.jar"

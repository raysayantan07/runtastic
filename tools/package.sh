#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export GRADLE_USER_HOME=/tmp/gradle
export LD_LIBRARY_PATH="$PWD/tools/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
version=$(awk '/^  versionName:/ {print $2}' app/apktool.yml)
out=build/outputs/apk
mkdir -p "$out"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
java -jar tools/apktool.jar b -f -p "$GRADLE_USER_HOME/apktool" -o "$work/raw.apk" app
tools/zipalign -P 16 -f 4 "$work/raw.apk" "$work/aligned.apk"
apk="$out/Runtastic-v$version.apk"
if [[ ${1:-} == --unsigned ]]; then
  mv "$work/aligned.apk" "$out/unsigned.apk"
  exit
fi
: "${KEYSTORE:?Path to existing signing key required}" "${KEY_PASSWORD:?Original key password required}"
java -jar tools/apksigner.jar sign --ks "$KEYSTORE" --ks-pass env:KEY_PASSWORD --v4-signing-enabled false --out "$work/signed.apk" "$work/aligned.apk"
tools/zipalign -c -P 16 4 "$work/signed.apk"
java -jar tools/apksigner.jar verify --print-certs "$work/signed.apk" | grep -F 'certificate SHA-256 digest: 0f5185d85be0176b0fb69609e36d1d923b43a06564dd672a155206480a102d63'
mv "$work/signed.apk" "$apk"
find "$out" -maxdepth 1 -name 'Runtastic-v*.apk' ! -name "${apk##*/}" -delete

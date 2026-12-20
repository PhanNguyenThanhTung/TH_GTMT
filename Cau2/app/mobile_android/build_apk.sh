#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SDK_DIR="${ANDROID_SDK_ROOT:-$HOME/Android/Sdk}"
BUILD_TOOLS="$(ls -d "${SDK_DIR}"/build-tools/* 2>/dev/null | sort -V | tail -n 1)"
ANDROID_JAR="${SDK_DIR}/platforms/android-34/android.jar"

if [ -z "${JAVA_HOME:-}" ]; then
  if [ -x "/home/artorius/SimplicityStudio_v5/jre21/bin/javac" ]; then
    export JAVA_HOME="/home/artorius/SimplicityStudio_v5/jre21"
  fi
fi
export PATH="${JAVA_HOME:+$JAVA_HOME/bin:}$PATH"

for req in "$ANDROID_JAR" "$BUILD_TOOLS/aapt2" "$BUILD_TOOLS/d8" "$BUILD_TOOLS/zipalign" "$BUILD_TOOLS/apksigner"; do
  if [ ! -e "$req" ]; then
    echo "Missing Android SDK tool/jar: $req" >&2
    exit 1
  fi
done

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

RES_DIR="$SCRIPT_DIR/app/src/main/res"
JAVA_SRC="$SCRIPT_DIR/app/src/main/java"
MANIFEST="$SCRIPT_DIR/app/src/main/AndroidManifest.xml"
DIST_DIR="$SCRIPT_DIR/dist"
mkdir -p "$DIST_DIR" "$WORK_DIR/res_flat" "$WORK_DIR/gen" "$WORK_DIR/classes" "$WORK_DIR/dex"

# 1. Compile resources with aapt2
"$BUILD_TOOLS/aapt2" compile --dir "$RES_DIR" -o "$WORK_DIR/res_flat/resources.zip"

# 2. Link resources + generate R.java + base APK
"$BUILD_TOOLS/aapt2" link \
  -I "$ANDROID_JAR" \
  --manifest "$MANIFEST" \
  --java "$WORK_DIR/gen" \
  --min-sdk-version 26 \
  --target-sdk-version 34 \
  -o "$WORK_DIR/unaligned.apk" \
  "$WORK_DIR/res_flat/resources.zip"

# 3. Compile Java sources (target Java 11 bytecode for Android API 26+)
find "$JAVA_SRC" "$WORK_DIR/gen" -name "*.java" > "$WORK_DIR/sources.txt"
javac --release 11 \
  -encoding UTF-8 \
  -Xlint:all,-serial \
  -Werror \
  -classpath "$ANDROID_JAR" \
  -d "$WORK_DIR/classes" \
  @"$WORK_DIR/sources.txt"

# 4. Convert .class files to Dalvik Executable (classes.dex)
mapfile -t CLASS_FILES < <(find "$WORK_DIR/classes" -name "*.class" | sort)
"$BUILD_TOOLS/d8" \
  --min-api 26 \
  --lib "$ANDROID_JAR" \
  --output "$WORK_DIR/dex" \
  "${CLASS_FILES[@]}"

# 5. Package classes.dex into APK
python3 - "$WORK_DIR/unaligned.apk" "$WORK_DIR/dex/classes.dex" <<'PY'
import sys, zipfile
with zipfile.ZipFile(sys.argv[1], "a", compression=zipfile.ZIP_DEFLATED) as zf:
    zf.write(sys.argv[2], "classes.dex")
PY

# 6. Zipalign APK
"$BUILD_TOOLS/zipalign" -f -p 4 "$WORK_DIR/unaligned.apk" "$WORK_DIR/aligned.apk"

# 7. Sign with standard Android debug keystore (create if missing)
KEYSTORE="$HOME/.android/debug.keystore"
mkdir -p "$(dirname "$KEYSTORE")"
if [ ! -f "$KEYSTORE" ]; then
  keytool -genkeypair -v \
    -keystore "$KEYSTORE" \
    -storepass android \
    -alias androiddebugkey \
    -keypass android \
    -keyalg RSA \
    -keysize 2048 \
    -validity 10000 \
    -dname "CN=Android Debug,O=DoAn2026,C=VN" >/dev/null 2>&1
fi

OUT_APK="$DIST_DIR/DoAn2026_Cau2_IPS.apk"
"$BUILD_TOOLS/apksigner" sign \
  --ks "$KEYSTORE" \
  --ks-key-alias androiddebugkey \
  --ks-pass pass:android \
  --key-pass pass:android \
  --out "$OUT_APK" \
  "$WORK_DIR/aligned.apk"

"$BUILD_TOOLS/apksigner" verify --verbose "$OUT_APK" >/dev/null
echo "BUILD SUCCESS: $OUT_APK ($(stat -c%s "$OUT_APK") bytes)"

#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -z "${JAVA_HOME:-}" ] && [ -x "/home/artorius/SimplicityStudio_v5/jre21/bin/javac" ]; then
  export JAVA_HOME="/home/artorius/SimplicityStudio_v5/jre21"
fi
export PATH="${JAVA_HOME:+$JAVA_HOME/bin:}$PATH"

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

javac --release 11 -encoding UTF-8 -Werror \
  -d "$WORK_DIR" \
  "$SCRIPT_DIR/app/src/main/java/com/doan2026/ips/BeaconDecoder.java" \
  "$SCRIPT_DIR/app/src/main/java/com/doan2026/ips/IpsEngine.java" \
  "$SCRIPT_DIR/tests/IpsEngineTest.java"

java -cp "$WORK_DIR" IpsEngineTest

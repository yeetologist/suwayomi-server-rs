#!/usr/bin/env bash
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SERVER_JAR="${SERVER_JAR:-D:/Documents/Github/Suwayomi-Server/server/build/Suwayomi-Server-v2.4.2512.jar}"
BUILD_DIR="$HERE/build"
OUT="$BUILD_DIR/extension-host.jar"

if [ ! -f "$SERVER_JAR" ]; then
    echo "error: server jar not found: $SERVER_JAR" >&2
    echo "set SERVER_JAR to the Suwayomi server fat jar" >&2
    exit 1
fi

mkdir -p "$BUILD_DIR"

mapfile -t SOURCES < <(find "$HERE/src" -name '*.kt' -print | sort)
if [ "${#SOURCES[@]}" -eq 0 ]; then
    echo "error: no Kotlin sources under $HERE/src" >&2
    exit 1
fi

kotlinc -jvm-target 21 -cp "$SERVER_JAR" -d "$OUT" "${SOURCES[@]}"
echo "built $OUT"
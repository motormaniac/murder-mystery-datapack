#!/usr/bin/env bash
# Runs the automated tests in Minecraft's GameTest runner, in a temporary world with no players.
# Usage: SERVER_JAR=path/to/server.jar tests/run.sh
# Needs the 26.3 server jar. Set JAVA if Java 25 isn't the one from the Modrinth App.
set -u
repo="$(cd "$(dirname "$0")/.." && pwd)"
: "${SERVER_JAR:?Set SERVER_JAR to the 26.3 server.jar}"
JAVA="${JAVA:-$(ls -d "$APPDATA"/ModrinthApp/meta/java_versions/zulu25*/bin/java.exe 2>/dev/null | head -1)}"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir "$work/packs"
cp -r "$repo/datapacks/murder-mystery" "$repo/tests/pack" "$work/packs/"
# Run next to the jar, so it can reuse the libraries it unpacked.
cd "$(dirname "$SERVER_JAR")" || exit 1
"$JAVA" -DbundlerMainClass=net.minecraft.gametest.Main -jar "$(basename "$SERVER_JAR")" \
  --packs "$work/packs" --universe "$work/world" --tests 'mtest:*' > "$work/log.txt" 2>&1

[ -n "${VERBOSE:-}" ] && cat "$work/log.txt"
grep -oE '(PASS|FAIL) .*' "$work/log.txt"
# Loading problems show up in the log even when the tests pass.
errors="$(grep -E '/ERROR\]|Failed to load|Couldn.t (load|parse)|Exception' "$work/log.txt")"
if [ -n "$errors" ]; then echo "$errors" | head -40; echo "RESULT: loading or running errors"; exit 1; fi
if grep -q 'FAIL ' "$work/log.txt"; then echo "RESULT: failed"; exit 1; fi
if ! grep -q 'DONE' "$work/log.txt"; then tail -30 "$work/log.txt"; echo "RESULT: did not finish"; exit 1; fi
echo "RESULT: all passed"

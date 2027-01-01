#!/usr/bin/env bash
# Runs the automated tests in Minecraft's GameTest runner, in temporary worlds with no players.
# Usage: SERVER_JAR=path/to/server.jar tests/run.sh [murder-mystery] [freezetag]
# Runs every datapack's tests at the same time, each in its own world, unless some are named.
# Needs the 26.3 server jar. Set JAVA if Java 25 isn't the one from the Modrinth App.
set -u
repo="$(cd "$(dirname "$0")/.." && pwd)"
: "${SERVER_JAR:?Set SERVER_JAR to the 26.3 server.jar}"
JAVA="${JAVA:-$(ls -d "$APPDATA"/ModrinthApp/meta/java_versions/zulu25*/bin/java.exe 2>/dev/null | head -1)}"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
jar_dir="$(cd "$(dirname "$SERVER_JAR")" && (pwd -W 2>/dev/null || pwd))" || exit 1
jar="$jar_dir/$(basename "$SERVER_JAR")"

# Takes the datapack, the folder in tests/ with its tests, and their namespace.
run_pack() {
  local dir="$work/$1" errors
  mkdir -p "$dir/packs"
  cp -r "$repo/datapacks/$1" "$dir/packs/$1"
  cp -r "$repo/tests/$2" "$dir/packs/$1-tests"
  # Run each in its own folder, so they don't share a log file. Reuse the libraries unpacked next to the jar.
  cd "$dir" || return 1
  "$JAVA" -DbundlerMainClass=net.minecraft.gametest.Main -DbundlerRepoDir="$jar_dir" -jar "$jar" \
    --packs "$dir/packs" --universe "$dir/world" --tests "$3:*" > "$dir/log.txt" 2>&1

  echo "== $1"
  [ -n "${VERBOSE:-}" ] && cat "$dir/log.txt"
  grep -oE '(PASS|FAIL) .*' "$dir/log.txt"
  # Loading problems show up in the log even when the tests pass.
  errors="$(grep -E '/ERROR\]|Failed to load|Couldn.t (load|parse)|Exception' "$dir/log.txt")"
  if [ -n "$errors" ]; then echo "$errors" | head -40; echo "RESULT: loading or running errors"; return 1; fi
  if grep -q 'FAIL ' "$dir/log.txt"; then echo "RESULT: failed"; return 1; fi
  if ! grep -q 'DONE' "$dir/log.txt"; then tail -30 "$dir/log.txt"; echo "RESULT: did not finish"; return 1; fi
  echo "RESULT: all passed"
}

[ $# -eq 0 ] && set -- murder-mystery freezetag
pids=()
for pack in "$@"; do
  case "$pack" in
    murder-mystery) tests=pack; namespace=mtest ;;
    freezetag) tests=freezetag-pack; namespace=ftest ;;
    *) echo "Unknown datapack: $pack"; exit 1 ;;
  esac
  run_pack "$pack" "$tests" "$namespace" > "$work/$pack.out" 2>&1 &
  pids+=($!)
done
status=0
for pid in "${pids[@]}"; do wait "$pid" || status=1; done
for pack in "$@"; do cat "$work/$pack.out"; done
exit $status

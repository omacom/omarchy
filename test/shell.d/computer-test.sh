#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/core.sh"
use_core omarchy-computer --tests

export OMARCHY_PATH="$ROOT" OMARCHY_COMPUTER_TEST="$ROOT/cmd/omarchy-computer/build/omarchy-computer.test" PYTHONDONTWRITEBYTECODE=1

TMP_ROOT=$(mktemp -d)
trap 'rm -rf -- "$TMP_ROOT"' EXIT

# Bad arguments are refused with status 2 before anything touches the desktop.
refuses() {
  local status=0
  omarchy-agent-computer "$@" >/dev/null 2>"$TMP_ROOT/err" || status=$?
  (( status == 2 )) || fail "omarchy agent computer $* should exit 2, got $status" "$(<"$TMP_ROOT/err")"
}
refuses click left 10
refuses key "ctrl+"
refuses scroll 100000
refuses controls --limit -5
refuses controls --no-changes
refuses type $'a\vb'
refuses sequence '[["type","ok"],["press","Save","--enter"]]' # all of it is checked before any of it is done
grep -q "^Step 2:" "$TMP_ROOT/err" || fail "a sequence should say which step is wrong" "$(<"$TMP_ROOT/err")"
pass "omarchy agent computer refuses what it cannot do"

# One process answers every request with a line of its own, a bad one included, and ends with its input.
printf '%s\n' 'nonsense' '{"id":1,"verb":"watch"}' '{"id":2,"verb":"click","args":["left","10"]}' '{"id":3,"verb":"type","args":["-"]}' \
  '{"id":4,"verb":"windows","args":["--fore"]}' '{"id":5,"verb":"press","args":["Notes","--text",null]}' '{"id":6,"verb":"point","args":["--follow","{}"]}' |
  omarchy-agent-computer serve --foreground >"$TMP_ROOT/served"
jq -se 'length == 8 and .[0].ready and all(.[1:][]; .ok == false and .code == 2) and ([.[2:][].id] == [1, 2, 3, 4, 5, 6])' "$TMP_ROOT/served" >/dev/null ||
  fail "serve should answer each request in order" "$(<"$TMP_ROOT/served")"
pass "omarchy agent computer serve answers each request"

# Small tasks in a real GTK app, each with a model that knows the steps: the app is what says whether they were done.
require_compositor "omarchy agent computer do works an app"
# Accessibility listens at one path in the runtime folder, which any other test that starts it takes over: have a folder of
# its own. And in a systemd unit it would pick dbus-broker, which needs a systemd that this private bus has not got.
mkdir -m 700 "$TMP_ROOT/run"
ln -s "$XDG_RUNTIME_DIR/hypr" "$XDG_RUNTIME_DIR/$WAYLAND_DISPLAY" "$TMP_ROOT/run"
XDG_RUNTIME_DIR="$TMP_ROOT/run" GVFS_DISABLE_FUSE=1 ATSPI_DBUS_IMPLEMENTATION=dbus-daemon \
  dbus-run-session -- python3 "$ROOT/test/computer-bench/run.py" --set all >"$TMP_ROOT/tasks" 2>&1 || fail "every task in the app should go right" "$(<"$TMP_ROOT/tasks")"
pass "omarchy agent computer do works an app"

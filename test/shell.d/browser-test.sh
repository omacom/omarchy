#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/core.sh"
use_core omarchy-computer --tests

export OMARCHY_PATH="$ROOT" OMARCHY_COMPUTER_TEST="$ROOT/cmd/omarchy-computer/build/omarchy-computer.test"

TMP_ROOT=$(mktemp -d)

# What a part of the test has of its own. The Hyprland is none: the helper must not read the events or monitors of the
# desktop running the test.
apart() {
  export XDG_RUNTIME_DIR="$TMP_ROOT/$1/run" XDG_STATE_HOME="$TMP_ROOT/$1/state" XDG_DOWNLOAD_DIR="$TMP_ROOT/$1/downloads" HYPRLAND_INSTANCE_SIGNATURE=omarchy-browser-test
  mkdir -p "$XDG_STATE_HOME"
  mkdir -m 700 "$XDG_RUNTIME_DIR"
}

cleanup() {
  local part
  for part in "$TMP_ROOT"/*/run; do
    XDG_RUNTIME_DIR="$part" omarchy-agent-browser quit >/dev/null 2>&1 || true
  done
  rm -rf -- "$TMP_ROOT"
}
trap cleanup EXIT

# Bad arguments are refused with status 2, and only open starts a browser.
apart arguments
status=0
omarchy-agent-browser key "ctrl+" >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "an incomplete combo should exit 2, got $status"
status=0
omarchy-agent-browser open "two words" >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "a URL with a space should exit 2, got $status"
status=0
omarchy-agent-browser close "" >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "an empty tab number should exit 2, got $status"
status=0
omarchy-agent-browser controls >/dev/null 2>"$TMP_ROOT/err" || status=$?
(( status == 1 )) && grep -q "not running" "$TMP_ROOT/err" || fail "controls with no browser should say it is not running"
pass "omarchy agent browser refuses what it cannot do"

# Where CI builds, there is no psl to tell sites apart by.
omarchy-computer.test -test.run '^(TestConfirming|TestWaitMail)$' >"$TMP_ROOT/mail" 2>&1 || fail "the mail tests should pass" "$(<"$TMP_ROOT/mail")"
pass "omarchy agent email finds the code or link that a site sent"

# With a Chromium installed, the whole path runs against a headless one: the page script lists, presses, fills and refuses
# as it does on the agent's workspace. Each part has a browser of its own.
CHROMIUM=${CHROMIUM:-$(command -v google-chrome-stable || command -v chromium || true)}
if [[ -z $CHROMIUM ]]; then
  echo "ok - no Chromium installed; skipping the live browser test # SKIP"
  exit 0
fi

# Give the preview command the same browser as the rest of the suite.
ln -s "$(realpath -- "$(command -v -- "$CHROMIUM")")" "$TMP_ROOT/google-chrome-stable"
echo '<script>if (location.hash !== "#demo") console.error("missing fragment")</script>' >"$TMP_ROOT/demo%20page.html"
touch "$TMP_ROOT/pathlib.py"
(cd "$TMP_ROOT" && PATH="$TMP_ROOT:$PATH" omarchy-agent-look-page "demo%20page.html#demo" --after 100 --out page.png) >"$TMP_ROOT/look.log" 2>&1 ||
  fail "page previews preserve literal percent escapes and fragments" "$(<"$TMP_ROOT/look.log")"

SPEED_PERCENT=$(process_speed_percent)
export CHROMIUM SPEED_PERCENT PYTHONDONTWRITEBYTECODE=1

parts=()
for part in "$SHELL_TEST_DIR"/browser/*.py; do
  name=$(basename "$part" .py)
  [[ $name == "common" ]] && continue
  while (( $(jobs -rp | wc -l) >= ($(nproc) + 1) / 2 )); do
    wait -n || true
  done
  parts+=("$name")
  (
    apart "$name"
    python3 "$part" >"$TMP_ROOT/$name.log" 2>&1 && touch "$TMP_ROOT/$name.passed"
  ) &
done
wait || true

for name in "${parts[@]}"; do
  if [[ ! -e $TMP_ROOT/$name.passed ]]; then
    cat "$TMP_ROOT/$name.log" >&2
    fail "omarchy agent browser in a headless Chromium: $name"
  fi
  pass "omarchy agent browser in a headless Chromium: $name"
done

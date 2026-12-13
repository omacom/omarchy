#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# default/splash/caps-lock reports whether a keyboard caps-lock LED is lit.
# The login screen polls it (ui/CapsLock.qml).

probe=$ROOT/default/splash/caps-lock
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

led() {
  local name=$1 value=$2
  mkdir -p "$test_tmp/$name::capslock"
  printf '%s\n' "$value" >"$test_tmp/$name::capslock/brightness"
}

if "$probe" "$test_tmp"; then
  fail "no keyboards is caps lock off"
fi
pass "no keyboards is caps lock off"

led input3 0
if "$probe" "$test_tmp"; then
  fail "a dark LED is caps lock off"
fi
pass "a dark LED is caps lock off"

led input3 1
"$probe" "$test_tmp" || fail "a lit LED is caps lock on"
pass "a lit LED is caps lock on"

led input3 0
led input8 1
"$probe" "$test_tmp" || fail "any lit LED is caps lock on"
pass "any lit LED is caps lock on"

led input8 0
printf '255\n' >"$test_tmp/input3::capslock/brightness"
"$probe" "$test_tmp" || fail "a brightness above 1 is caps lock on"
pass "a brightness above 1 is caps lock on"

printf 'nope\n' >"$test_tmp/input3::capslock/brightness"
if "$probe" "$test_tmp"; then
  fail "a non-numeric brightness is caps lock off"
fi
pass "a non-numeric brightness is caps lock off"

# greeter.qml creates CapsLock at startup. A bare child of its QtObject is
# rejected with "Cannot assign to non-existent default property" and the
# login screen never opens.
if ! command -v quickshell >/dev/null 2>&1; then
  skip "quickshell unavailable; skipping the caps lock object load"
else
  load=$test_tmp/load
  mkdir -p "$load/home" "$load/runtime"
  chmod 700 "$load/runtime"
  cat >"$load/shell.qml" <<QML
import QtQuick
import Quickshell
import "file://$ROOT/default/splash/ui" as SplashUi

ShellRoot {
  SplashUi.CapsLock {
    id: caps
    active: false
  }

  Component.onCompleted: console.log("CAPS_LOCK_LOADED", caps.on)

  // Qt.quit() during completion has no receiver yet, so the shell stays up.
  Timer {
    interval: 0
    running: true
    onTriggered: Qt.quit()
  }
}
QML

  if ! HOME="$load/home" XDG_RUNTIME_DIR="$load/runtime" \
    QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_STYLE_OVERRIDE= QT_QUICK_BACKEND=software \
    timeout 15 quickshell -p "$load" --no-color >"$load/log" 2>&1 \
    || ! grep -q 'CAPS_LOCK_LOADED' "$load/log"; then
    fail "the caps lock object loads" "$(cat "$load/log")"
  fi
  pass "the caps lock object loads"
fi

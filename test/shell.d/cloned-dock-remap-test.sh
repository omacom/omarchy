#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

clone="$test_tmp/home/.config/omarchy/plugins/tester.dock"
mkdir -p "$clone"
cat >"$clone/manifest.json" <<'JSON'
{
  "id": "tester.dock",
  "omarchy": { "clonedFrom": "omarchy.dock" }
}
JSON
cat >"$clone/DockWindow.qml" <<'QML'
PanelWindow {
  id: window
  visible: !remapGuard.remapping

  ScreenMoveRemap {
    id: remapGuard
    window: window
  }
}
QML
printf 'Item {}\n' >"$clone/ScreenMoveRemap.qml"

HOME="$test_tmp/home" XDG_CONFIG_HOME="$test_tmp/home/.config" OMARCHY_PATH="$ROOT" \
  bash -euo pipefail "$ROOT/migrations/1797758324.sh" >/dev/null

grep -q 'ScreenMoveRemap' "$clone/DockWindow.qml" &&
  fail "the cloned dock still references ScreenMoveRemap" "$(cat "$clone/DockWindow.qml")"
grep -qx '  visible: window.present' "$clone/DockWindow.qml" ||
  fail "the cloned dock does not restore the current visibility binding" "$(cat "$clone/DockWindow.qml")"
[[ ! -e $clone/ScreenMoveRemap.qml ]] || fail "the cloned dock still ships ScreenMoveRemap.qml"
pass "a cloned dock that still references ScreenMoveRemap is repaired"

# A clone that already matches current DockWindow.qml is left alone.
cp "$ROOT/shell/plugins/dock/DockWindow.qml" "$clone/DockWindow.qml"
before=$(cksum "$clone/DockWindow.qml")
HOME="$test_tmp/home" XDG_CONFIG_HOME="$test_tmp/home/.config" OMARCHY_PATH="$ROOT" \
  bash -euo pipefail "$ROOT/migrations/1797758324.sh" >/dev/null
[[ $(cksum "$clone/DockWindow.qml") == "$before" ]] ||
  fail "a current dock clone was rewritten"
pass "a current dock clone is left alone"

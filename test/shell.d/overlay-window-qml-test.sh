#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "OverlayWindow QML binding test"
if [[ -z ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
  skip "no Hyprland session; skipping OverlayWindow QML binding test"
  exit 0
fi

run_qml_fixture overlay-window "OverlayWindow reveals and closes cleanly across reopen" Ui Commons

if grep -q 'Binding loop detected' "$QML_FIXTURE_LOG"; then
  sed -n '1,200p' "$QML_FIXTURE_LOG" >&2
  fail "OverlayWindow opens without QML binding loops"
fi
pass "OverlayWindow opens without QML binding loops"

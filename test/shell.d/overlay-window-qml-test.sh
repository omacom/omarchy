#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "shell surface QML tests"

run_qml_fixture surface-gradients "surfaces take a theme's gradient and fall back to its first color" Ui Commons
run_qml_fixture surface-shadows "surfaces follow the theme's shadow, which is off by default" Ui Commons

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

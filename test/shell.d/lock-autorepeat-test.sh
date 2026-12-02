#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock autorepeat test"

run_qml_fixture lock-autorepeat "lock password field drops auto-repeat except Backspace/Delete" Ui Commons

qml_fixture_scratch
mkdir -m 700 "$QML_FIXTURE_TMP/runtime"
mkdir -p "$QML_FIXTURE_TMP/home/.config/omarchy"
touch "$QML_FIXTURE_TMP/home/.config/omarchy/lock-touch-keyboard"
XDG_RUNTIME_DIR="$QML_FIXTURE_TMP/runtime" DBUS_SESSION_BUS_ADDRESS="unix:path=$QML_FIXTURE_TMP/no-bus" \
  QT_QPA_PLATFORMTHEME='' QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software QT_IM_MODULE=fcitx \
  run_qml_fixture lock-touch-keyboard "touch edits and submits the lock password with the session input method" Ui Commons plugins

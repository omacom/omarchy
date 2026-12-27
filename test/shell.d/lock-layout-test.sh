#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock layout test"

qml_fixture_scratch
theme="$QML_FIXTURE_TMP/home/.local/state/omarchy/current/theme"
mkdir -p "$theme"
cp "$ROOT/default/plymouth/logo.png" "$theme/lock-screen.png"

run_qml_fixture lock-layout "a theme's lock screen layout never covers or loses the password field" Ui Commons

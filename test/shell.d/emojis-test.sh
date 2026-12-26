#!/bin/bash
# omarchy:exclusive
# QtTest sends key clicks to the focused window.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "emoji picker scroll, pointer and keyboard test"

run_qml_fixture emojis-scroll "emoji picker scrolls by rows, gates hover and keeps the selection on leaving search" Ui Commons

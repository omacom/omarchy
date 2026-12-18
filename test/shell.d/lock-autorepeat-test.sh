#!/bin/bash
# omarchy:exclusive
# QtTest sends key clicks to the focused window.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock autorepeat test"

run_qml_fixture lock-autorepeat "lock field filters auto-repeat and submits empty Enter only for passwordless accounts" Ui Commons

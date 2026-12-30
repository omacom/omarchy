#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock reveal test"

# A password field that can show its text would otherwise read the clipboard
# out of a locked session: paste, then show it.
run_qml_fixture lock-reveal "lock password shows on Tab or the eye, starts hidden, and never takes the clipboard" Ui Commons

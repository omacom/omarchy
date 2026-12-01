#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock autorepeat test"

run_qml_fixture lock-autorepeat "lock password field drops auto-repeat except Backspace/Delete" Ui Commons

run_qml_fixture lock-power "lock power buttons act only on a second click of the same button" Ui Commons

#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock password input test"

run_qml_fixture lock-autorepeat "lock password field filters auto-repeat and regains focus after authentication" Ui Commons

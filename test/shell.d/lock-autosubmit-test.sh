#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock autosubmit test"

run_qml_fixture lock-autosubmit "lock password field checks a paused password once, and stops after three rejections" Ui Commons

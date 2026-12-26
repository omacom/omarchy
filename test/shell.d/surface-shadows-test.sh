#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "theme shadows on shell surfaces"
run_qml_fixture surface-shadows "surfaces follow the theme's shadow, which is off by default" Ui Commons

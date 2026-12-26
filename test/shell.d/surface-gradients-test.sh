#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "theme gradients on shell surfaces"
run_qml_fixture surface-gradients "surfaces draw theme gradients and go back to solid fills" Ui Commons

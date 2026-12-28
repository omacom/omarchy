#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "tooltip click passthrough test"

run_qml_fixture tooltip-click-passthrough "tooltips dismiss on press and never swallow button clicks" Ui Commons

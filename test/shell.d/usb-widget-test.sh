#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "usb widget test"

run_qml_fixture usb-panel "usb widget drives its real write-completion and status paths" Ui Commons

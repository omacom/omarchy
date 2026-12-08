#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

require_quickshell "Circle service status test"
run_qml_fixture circle-service-status "late status cannot restore an inactive Circle service warning" Commons plugins

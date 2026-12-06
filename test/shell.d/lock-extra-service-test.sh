#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock extra unlock service test"

run_qml_fixture lock-extra-service "extra unlock method settles once, backs off, waits for a wake, and keeps errors quiet" Ui Commons

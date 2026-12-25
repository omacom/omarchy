#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock stalled retry test"

run_qml_fixture lock-stalled-retry "a new lock request retries a lock Quickshell declined" Ui Commons

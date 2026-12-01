#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock service test"

run_qml_fixture lock-fingerprint-service "lock service handles fingerprint enrollment, failures and recovery, and the blank delay" Ui Commons

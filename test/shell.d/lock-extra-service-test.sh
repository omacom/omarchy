#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock extra unlock service test"

run_qml_fixture lock-extra-service "extra unlock method settles once, backs off, and waits for a wake" Ui Commons

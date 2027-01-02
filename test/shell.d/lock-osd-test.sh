#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "lock OSD test"

run_qml_fixture lock-osd "OSD renders on the lock surface while locked, sanitizes payloads, and clears on lock transitions" Ui Commons

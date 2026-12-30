#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "media marquee power test"

qml_fixture_scratch

run_qml_fixture media-marquee-power "omarchy.media pauses marquee on battery, power-saver, and screen off" Ui Commons

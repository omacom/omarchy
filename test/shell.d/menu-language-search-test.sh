#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "language search"

run_qml_fixture menu-language-search "language choices stay out of root search" plugins Ui Commons

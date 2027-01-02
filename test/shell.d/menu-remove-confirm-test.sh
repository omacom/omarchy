#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "menu remove confirmation test"

run_qml_fixture menu-remove-confirm "a Remove row in the menu asks before it runs" Ui Commons

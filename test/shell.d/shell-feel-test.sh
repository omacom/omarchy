#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "shell feel test"

run_qml_fixture shell-feel "themes set the shell's motion and label voice within its budgets" Commons

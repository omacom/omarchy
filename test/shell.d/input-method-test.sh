#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

OMARCHY_PATH="$ROOT" python "$ROOT/test/shell.d/input-method-checks.py"
OMARCHY_PATH="$ROOT" python "$ROOT/test/shell.d/typing-setup-checks.py"

# Cloud runs the same updates without the desktop Python packages.
home=$(mktemp -d)
trap 'rm -rf "$home"' EXIT
HOME="$home" FCITX_CONFIG_HOME="$home/fcitx5" OMARCHY_PATH="$ROOT" python -S "$ROOT/default/input-methods/configure.py" mode-keys

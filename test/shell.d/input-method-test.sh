#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

OMARCHY_PATH="$ROOT" python "$ROOT/test/shell.d/input-method-checks.py"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/platform" "$tmp/install/provisioning"
ln -s "$ROOT/default" "$tmp/default"
echo 'uk apple-uk gb mac' >"$tmp/platform/keymaps"
platform_root_copy "$ROOT/install/provisioning/setup-form.sh" "$tmp/install/provisioning/setup-form.sh" "$tmp/platform"
labels=$(OMARCHY_PATH="$tmp" PYTHONPATH="$ROOT/default/input-methods" PYTHONDONTWRITEBYTECODE=1 python -c '
import typing_setup
catalog = typing_setup.keyboard_catalog()
print(catalog["gb"], catalog["gb:mac"], sep="\n")')
[[ $labels == $'English (UK)\nEnglish (UK)' ]] || fail "Setup > Keyboard names the platform's layout" "$labels"
pass "Setup > Keyboard lists a platform's layout beside the PC one"

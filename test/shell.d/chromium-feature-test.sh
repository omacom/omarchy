#!/bin/bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export HOME="$work/home" PATH="$work/bin:$ROOT/bin:$PATH"
mkdir -p "$HOME" "$work/bin"

conf="$HOME/.config/chromium-flags.conf"
mkdir -p "$HOME/.config"
echo '--app=https://example.org/#page --enable-features=Old # --enable-features=Ignored' >"$conf"
omarchy-chromium-add-feature New
omarchy-chromium-add-feature New
[[ $(<"$conf") == "--app=https://example.org/#page --enable-features=Old,New # --enable-features=Ignored" ]] ||
  fail "extend the active feature list once after a URL fragment" "$(<"$conf")"
pass "a URL fragment does not start a flags comment"

#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export HOME="$work/home" OMARCHY_PATH="$ROOT" PATH="$work/bin:$ROOT/bin:$PATH"
mkdir -p "$HOME/.config/omarchy" "$work/bin"
ln -s /usr/bin/true "$work/bin/omarchy-shell"
config="$HOME/.config/omarchy/shell.json"
echo '{"plugins":[],"other":{"keep":true}}' >"$config"
[[ $(omarchy-desktop-icons visibility) == "floating" ]]
[[ $(omarchy-desktop-icons size) == 40 && $(omarchy-desktop-icons spacing) == 8 ]]
omarchy-desktop-icons size 32
omarchy-desktop-icons spacing 16
jq -e '.desktopIcons == {"iconSize":32,"spacing":16} and .other.keep' "$config" >/dev/null
snapshot=$(cat "$config")
if omarchy-desktop-icons spacing invalid 2>/dev/null; then fail "invalid spacing is rejected"; fi
[[ $(cat "$config") == "$snapshot" ]]
jq '.disabledPlugins = ["omarchy.desktop-icons"]' "$config" >"$work/disabled"
mv "$work/disabled" "$config"
[[ $(omarchy-desktop-icons visibility) == "off" ]]
pass "Desktop icon settings preserve unrelated preferences and follow the plugin switch"

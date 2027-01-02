#!/bin/bash

set -euo pipefail
source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT
export HOME="$test_dir/Games & Media"
mkdir -p "$test_dir/bin" "$HOME/.config/retroarch"
for command in omarchy-hw-x86 omarchy-pkg-add-curated hyprctl omarchy-theme-set-retroarch omarchy-install-note setsid; do
  ln -s /usr/bin/true "$test_dir/bin/$command"
done

config="$HOME/.config/retroarch/retroarch.cfg"
printf 'system_directory = "old"\naudio_volume = "-3"' >"$config"
PATH="$test_dir/bin:$PATH" "$ROOT/bin/omarchy-install-gaming-retroarch" >/dev/null
grep -Fxq 'audio_volume = "-3"' "$config" || fail "the last user setting stays on its own line"
grep -Fxq "rgui_browser_directory = \"$HOME/Games/roms\"" "$config" || fail "the ROM directory starts a new line"
grep -Fxq "system_directory = \"$HOME/Games/bios\"" "$config" || fail "the BIOS directory uses the literal home path"
pass "RetroArch setup preserves existing settings and writes literal game paths"

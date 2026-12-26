#!/bin/bash

# omarchy-theme-set-retroarch draws RetroArch's menu from the theme. RGUI drops
# a wallpaper that is not exactly its framebuffer size, without a word, so the
# sizes are held here; and a machine without RetroArch must be left alone.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

theme_dir="$test_dir/.local/state/omarchy/current/theme"
mkdir -p "$theme_dir"
cat >"$theme_dir/colors.toml" <<'TOML'
accent = "#8bc9eb"
background = "#16242d"
foreground = "#d6e2ee"
TOML

run() {
  HOME="$test_dir" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-set-retroarch"
}

run
[[ ! -e $test_dir/.config/retroarch ]] || fail "theme sync creates no RetroArch config where RetroArch is not set up"
pass "theme sync leaves a machine without RetroArch alone"

mkdir -p "$test_dir/.config/retroarch"
run
out="$test_dir/.config/retroarch/omarchy"

# width and height sit big-endian at bytes 16-23 of a PNG
png_size() {
  od -An -tu1 -j16 -N8 "$1" | awk '{ print $1 * 16777216 + $2 * 65536 + $3 * 256 + $4 "x" $5 * 16777216 + $6 * 65536 + $7 * 256 + $8 }'
}

while read -r key size; do
  wallpaper=$(sed -n "s/^$key = \"\(.*\)\"$/\1/p" "$out/rgui-theme.cfg")
  [[ -n $wallpaper && -f $out/$wallpaper ]] || fail "preset names a wallpaper for $key" "$(cat "$out/rgui-theme.cfg")"
  [[ $(png_size "$out/$wallpaper") == "$size" ]] || fail "$key wallpaper is $size" "$(png_size "$out/$wallpaper")"
done <<'SIZES'
rgui_wallpaper 320x240
rgui_wallpaper_16_9 426x240
rgui_wallpaper_16_10 384x240
rgui_wallpaper_21_9 560x240
SIZES
pass "each menu aspect ratio gets a wallpaper at RGUI's framebuffer size"

grep -q '^rgui_entry_hover_color = "0xFFd6e2ee"$' "$out/rgui-theme.cfg" || fail "selected entry takes the theme foreground" "$(cat "$out/rgui-theme.cfg")"
pass "menu text takes the theme's colors"

# A palette may write a color with alpha or as rgb(); the menu must still follow it.
cat >"$theme_dir/colors.toml" <<'TOML'
accent = "rgb(139, 201, 235)"
background = "#16242dff"
foreground = "rgba(d6e2eeff)"
TOML
rm "$out/rgui-theme.cfg"
run
grep -q '^rgui_entry_hover_color = "0xFFd6e2ee"$' "$out/rgui-theme.cfg" || fail "colors written with alpha or as rgb() are read" "$(cat "$out/rgui-theme.cfg" 2>&1)"
pass "colors written with alpha or as rgb() are read"

# Reinstalling must not replace a shader the player picked.
mkdir -p "$test_dir/bin" "$test_dir/.config/retroarch/config"
for cmd in omarchy-hw-x86 omarchy-pkg-add-curated omarchy-theme-set-retroarch omarchy-install-note hyprctl setsid; do
  ln -s /usr/bin/true "$test_dir/bin/$cmd"
done
preset="$test_dir/.config/retroarch/config/global.slangp"
echo '#reference "custom.slangp"' >"$preset"
HOME="$test_dir" PATH="$test_dir/bin:$PATH" "$ROOT/bin/omarchy-install-gaming-retroarch" >/dev/null
[[ $(<"$preset") == '#reference "custom.slangp"' ]] || fail "RetroArch reinstall preserves the global shader"

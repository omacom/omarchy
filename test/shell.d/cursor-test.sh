#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
test_home="$test_tmp/home"
log_file="$test_tmp/cursor.log"
checksum_file="$test_tmp/checksum"
mkdir -p "$stub_bin" "$test_home"

write_stub() {
  local name="$1"
  local body="$2"

  printf '%s\n' "$body" >"$stub_bin/$name"
  chmod +x "$stub_bin/$name"
}

write_stub curl '#!/bin/bash
printf "curl" >>"$CURSOR_TEST_LOG"
output=""
while (( $# )); do
  printf "\t%s" "$1" >>"$CURSOR_TEST_LOG"
  if [[ $1 == "-o" ]]; then
    output="$2"
    shift
    printf "\t%s" "$1" >>"$CURSOR_TEST_LOG"
  fi
  shift
done
printf "\n" >>"$CURSOR_TEST_LOG"
if [[ -n ${CURSOR_TEST_CURL_FAIL:-} ]]; then
  exit 6
fi
: >"$output"
'

write_stub sha256sum '#!/bin/bash
[[ ${1:-} == "--check" ]] || exec /usr/bin/sha256sum "$@"
cat >"$CURSOR_TEST_CHECKSUM"
'

write_stub tar '#!/bin/bash
printf "tar" >>"$CURSOR_TEST_LOG"
destination=""
while (( $# )); do
  printf "\t%s" "$1" >>"$CURSOR_TEST_LOG"
  if [[ $1 == "-C" ]]; then
    destination="$2"
    shift
    printf "\t%s" "$1" >>"$CURSOR_TEST_LOG"
  fi
  shift
done
printf "\n" >>"$CURSOR_TEST_LOG"
mkdir -p "$destination/macOS/cursors"
: >"$destination/macOS/cursors/left_ptr"
if [[ -n ${CURSOR_TEST_TAR_FAIL:-} ]]; then
  exit 1
fi
'

write_stub gsettings '#!/bin/bash
printf "gsettings\t%s\n" "$*" >>"$CURSOR_TEST_LOG"
'

write_stub hyprctl '#!/bin/bash
printf "hyprctl\t%s\n" "$*" >>"$CURSOR_TEST_LOG"
'

write_stub omarchy-restart-hyprctl '#!/bin/bash
printf "hyprctl\treload\n" >>"$CURSOR_TEST_LOG"
'

write_stub omarchy-restart-shell '#!/bin/bash
printf "restart-shell\n" >>"$CURSOR_TEST_LOG"
'

write_stub omarchy-i18n '#!/bin/bash
printf "%s\n" "$*"
'

write_stub omarchy-notification-send '#!/bin/bash
printf "notify\t%s\n" "$*" >>"$CURSOR_TEST_LOG"
'

write_stub omarchy-hook '#!/bin/bash
printf "hook\t%s\n" "$*" >>"$CURSOR_TEST_LOG"
'

run_cursor_set() {
  CURSOR_TEST_LOG="$log_file" \
  CURSOR_TEST_CHECKSUM="$checksum_file" \
  DBUS_SESSION_BUS_ADDRESS=test \
  HYPRLAND_INSTANCE_SIGNATURE=test \
  OMARCHY_PATH="${CURSOR_TEST_OMARCHY:-$test_tmp/no-omarchy}" \
  HOME="$test_home" \
  XDG_DATA_HOME="$test_home/.local/share" \
  PATH="$stub_bin:$ROOT/bin:/usr/bin" \
    "$ROOT/bin/omarchy-cursor-set" "$@"
}

icons_dir="$test_home/.local/share/icons"

if CURSOR_TEST_CURL_FAIL=1 run_cursor_set macOS >/dev/null 2>&1; then
  fail "macOS cursor fails when the download fails"
fi
grep -q $'^notify\t.*cursor.downloadFailed macOS' "$log_file" ||
  fail "a failed download tells the user" "$(cat "$log_file")"
[[ ! -e $icons_dir/macOS && ! -e $test_home/.local/state/omarchy/current/cursor.name ]] ||
  fail "a failed download changes nothing" "$(find "$test_home")"
pass "a failed download notifies and leaves the cursor unchanged"
: >"$log_file"

if CURSOR_TEST_TAR_FAIL=1 run_cursor_set macOS >/dev/null 2>&1; then
  fail "macOS cursor fails when extraction fails"
fi
[[ ! -e $icons_dir/macOS ]] ||
  fail "a failed extraction leaves no partial theme behind" "$(find "$icons_dir")"
[[ -z $(find "$icons_dir" -mindepth 1 -maxdepth 1 -name '.omarchy-cursor.*') ]] ||
  fail "a failed extraction cleans up its staging directory" "$(find "$icons_dir")"
pass "a failed extraction leaves no partial theme to block a retry"
: >"$log_file"

run_cursor_set macOS

grep -Fq 'https://github.com/ful1e5/apple_cursor/releases/download/v2.0.1/macOS.tar.xz' "$log_file" ||
  fail "macOS cursor downloads the pinned release asset" "$(cat "$log_file")"
pass "macOS cursor downloads the pinned release asset"

grep -Fq '9c6e5e13b068ce51a9e90a9abd6ce232ec7d25d4ceb05aa8ac76efbb99c76762' "$checksum_file" ||
  fail "macOS cursor verifies the release checksum" "$(cat "$checksum_file")"
pass "macOS cursor verifies the release checksum"

[[ $(<"$test_home/.local/state/omarchy/current/cursor.name") == "macOS" ]] ||
  fail "macOS cursor writes the active theme state"
grep -Fq 'hl.env("XCURSOR_THEME", "macOS")' "$test_home/.local/state/omarchy/current/cursor.lua" ||
  fail "macOS cursor persists the XCursor theme"
grep -Fq 'hl.env("XCURSOR_SIZE", "24")' "$test_home/.local/state/omarchy/current/cursor.lua" ||
  fail "macOS cursor persists the XCursor size"
grep -Fq 'enable_hyprcursor = false' "$test_home/.local/state/omarchy/current/cursor.lua" ||
  fail "macOS cursor enables Hyprland's XCursor fallback"
if grep -Fq 'HYPRCURSOR_THEME' "$test_home/.local/state/omarchy/current/cursor.lua"; then
  fail "macOS cursor does not masquerade as a Hyprcursor theme"
fi
pass "macOS cursor persists its managed XCursor state"

grep -Fxq $'hyprctl\treload' "$log_file" ||
  fail "macOS cursor reloads Hyprland" "$(cat "$log_file")"
grep -Fxq $'hyprctl\tsetcursor macOS 24' "$log_file" ||
  fail "macOS cursor reloads Hyprland's XCursor manager" "$(cat "$log_file")"
[[ $(grep -n $'hyprctl\t' "$log_file") == *$'reload\n'*$'setcursor macOS 24'* ]] ||
  fail "macOS cursor enables XCursor mode before changing the live theme" "$(cat "$log_file")"
grep -Fxq $'gsettings\tset org.gnome.desktop.interface cursor-theme macOS' "$log_file" ||
  fail "macOS cursor applies to GTK" "$(cat "$log_file")"
pass "macOS cursor applies to the running desktop"

[[ -d $icons_dir/macOS/cursors && ! -e $icons_dir/macOS/macOS ]] ||
  fail "macOS cursor moves the finished theme into place" "$(find "$icons_dir")"
pass "macOS cursor installs after a failed attempt"

grep -Fxq $'hyprctl\teval hl.env("XCURSOR_THEME", "macOS", true)' "$log_file" ||
  fail "macOS cursor hands the theme to the session environment" "$(cat "$log_file")"
[[ $(grep -n -e $'hyprctl\teval' -e 'restart-shell' "$log_file") == *XCURSOR_THEME*$'\n'*restart-shell* ]] ||
  fail "macOS cursor respawns the shell after updating the session environment" "$(cat "$log_file")"
pass "macOS cursor reaches apps opened from the launcher"

list_home="$test_tmp/list-home"
mkdir -p "$list_home/.local/share/icons/Breeze/cursors" "$list_home/.icons/Breeze/cursors" \
  "$list_home/.icons/Empty/cursors" "$list_home/.local/share/icons/default/cursors"
: >"$list_home/.local/share/icons/Breeze/cursors/left_ptr"
: >"$list_home/.icons/Breeze/cursors/left_ptr"
: >"$list_home/.local/share/icons/default/cursors/left_ptr"

installed=$(HOME="$list_home" "$ROOT/bin/omarchy-cursor-list" --installed)
[[ $(grep -cx 'Breeze' <<<"$installed") == 1 ]] ||
  fail "cursor list finds a theme installed in two places once" "$installed"
if grep -qx -e 'Empty' -e 'default' -e 'macOS' <<<"$installed"; then
  fail "cursor list skips empty themes, the default shim, and themes not on disk" "$installed"
fi
pass "cursor list scans installed themes"

grep -qx 'macOS' <<<"$(HOME="$list_home" "$ROOT/bin/omarchy-cursor-list")" ||
  fail "cursor list offers downloadable themes that are not installed yet"
pass "cursor list offers downloadable themes"

# A two-size Xcursor file: a 4x4 arrow at nominal size 24 with a transparent
# margin, and a 2x2 one at size 8. Pixels are premultiplied ARGB.
preview_home="$test_tmp/preview-home"
mkdir -p "$preview_home/.local/share/icons/Tiny/cursors"
python3 -I - "$preview_home/.local/share/icons/Tiny/cursors/left_ptr" <<'PY'
import struct, sys
def image(size, w, h, pixels):
  return struct.pack("<9I", 36, 0xFFFD0002, size, 1, w, h, 0, 0, 0) + b"".join(struct.pack("<I", p) for p in pixels)
# Half-transparent red (premultiplied 0x80800000) in the middle two columns of
# the top two rows; the rest of the 4x4 is clear.
big = image(24, 4, 4, [0, 0x80800000, 0x80800000, 0] * 2 + [0] * 8)
small = image(8, 2, 2, [0xFF0000FF] * 4)
toc_end = 16 + 12 * 2
data = b"Xcur" + struct.pack("<III", 16, 0x10000, 2)
data += struct.pack("<III", 0xFFFD0002, 8, toc_end) + struct.pack("<III", 0xFFFD0002, 24, toc_end + len(small))
open(sys.argv[1], "wb").write(data + small + big)
PY
ln -s left_ptr "$preview_home/.local/share/icons/Tiny/cursors/default"

run_preview() {
  HOME="$preview_home" XDG_CACHE_HOME="$preview_home/.cache" "$ROOT/bin/omarchy-cursor-preview" "$@"
}

preview=$(run_preview Tiny)
[[ $preview == "$preview_home/.cache/omarchy/cursor-previews/Tiny.png" && -s $preview ]] ||
  fail "cursor preview prints the cached PNG it drew" "$preview"
pixels=$(python3 -I - "$preview" <<'PY'
import struct, sys, zlib
data = open(sys.argv[1], "rb").read()
assert data[:8] == b"\x89PNG\r\n\x1a\n"
w, h = struct.unpack(">II", data[16:24])
idat, pos = b"", 8
while pos < len(data):
  n, tag = struct.unpack(">I4s", data[pos:pos + 8])
  if tag == b"IDAT": idat += data[pos + 8:pos + 8 + n]
  pos += 12 + n
raw = zlib.decompress(idat)
print(w, h, raw[1:5].hex())
PY
)
[[ $pixels == "2 2 ff000080" ]] ||
  fail "cursor preview draws the largest size cropped to its ink, unpremultiplied" "$pixels"
pass "cursor preview draws a theme's arrow as a PNG"

touch -d '1 hour ago' "$preview_home/.local/share/icons/Tiny/cursors/left_ptr"
printf 'kept' >"$preview"
[[ $(run_preview Tiny) == "$preview" && $(<"$preview") == "kept" ]] ||
  fail "cursor preview reuses a cache newer than the theme"
pass "cursor preview reuses its cache"

if run_preview Missing >/dev/null 2>&1; then
  fail "cursor preview fails for a theme not on disk"
fi
pass "cursor preview skips themes not on disk"

# The themed Bibata cursors are Bibata-Modern-Classic redrawn in theme colors.
themed_home="$test_tmp/themed-home"
classic="$themed_home/.local/share/icons/Bibata-Modern-Classic/cursors"
mkdir -p "$classic" "$themed_home/.local/state/omarchy/current/theme"
# Classic's black fill, white outline and the red of its busy wheel, opaque.
python3 -I - "$classic/left_ptr" <<'PY'
import struct, sys
pixels = [0xFF000000, 0xFFFFFFFF, 0xFFC0401D]
image = struct.pack("<9I", 36, 0xFFFD0002, 24, 1, 3, 1, 0, 0, 0) + b"".join(struct.pack("<I", p) for p in pixels)
open(sys.argv[1], "wb").write(b"Xcur" + struct.pack("<III", 16, 0x10000, 1) + struct.pack("<III", 0xFFFD0002, 24, 28) + image)
PY
ln -s left_ptr "$classic/default"
theme_colors="$themed_home/.local/state/omarchy/current/theme/colors.toml"
cat >"$theme_colors" <<'EOF2'
accent = "#7aa2f7"
background = "#1a1b26"
bright_foreground = "#c0caf5"
red = "#f7768e"
EOF2

run_themed() {
  local command="$1"
  shift
  env -u HYPRLAND_INSTANCE_SIGNATURE HOME="$themed_home" XDG_DATA_HOME="$themed_home/.local/share" \
    OMARCHY_PATH="$themed_home/omarchy" PATH="$ROOT/bin:/usr/bin" "$ROOT/bin/$command" "$@"
}

run_themed omarchy-theme-set-cursor
[[ ! -e $themed_home/.local/share/icons/Bibata-Omarchy ]] ||
  fail "the theme-following cursor is not drawn while another cursor is in use"
pass "the theme-following cursor waits until it is picked"

run_themed omarchy-cursor-draw Bibata-Tokyo-Night "$theme_colors"
themed="$themed_home/.local/share/icons/Bibata-Tokyo-Night"
pixels=$(python3 -I - "$themed/cursors/left_ptr" <<'PY'
import struct, sys
data = open(sys.argv[1], "rb").read()
pos = struct.unpack_from("<I", data, 16 + 8)[0]
print(" ".join("#%02x%02x%02x" % (r, g, b) for b, g, r, a in struct.iter_unpack("<4B", data[pos + 36:pos + 48])))
PY
)
[[ $pixels == "#7aa2f7 #1a1b26 #f7768e" ]] ||
  fail "a themed cursor fills with the accent, outlines in the contrasting end, and paints red in the theme's red" "$pixels"
[[ $(readlink "$themed/cursors/default") == "left_ptr" ]] ||
  fail "a themed cursor keeps Bibata's aliases"
pass "a themed cursor redraws Bibata Classic in the theme's colors"

# A theme written with the older palette names omarchy-theme-color still
# resolves draws too, in the colors that resolver gives it.
old_colors="$themed_home/old-colors.toml"
printf 'bg = "#101010"\nfg = "#e0e0e0"\ncolor1 = "#ff0000"\ncolor4 = "#3366ff"\n' >"$old_colors"
run_themed omarchy-cursor-draw Bibata-Old "$old_colors" ||
  fail "a theme with the older palette names can draw a cursor"
fill=$(python3 -I - "$themed_home/.local/share/icons/Bibata-Old/cursors/left_ptr" <<'PY2'
import struct, sys
data = open(sys.argv[1], "rb").read()
pos = struct.unpack_from("<I", data, 16 + 8)[0]
b, g, r, a = data[pos + 36:pos + 40]
print("#%02x%02x%02x" % (r, g, b))
PY2
)
[[ $fill == "$(run_themed omarchy-theme-color --file "$old_colors" accent)" ]] ||
  fail "an older palette's cursor is filled with its resolved accent" "$fill"
pass "themes with older palette names get themed cursors"

mkdir -p "$themed_home/omarchy/themes/rose-pine" "$themed_home/omarchy/themes/modern-ice" "$themed_home/omarchy/themes/no-colors"
cp "$theme_colors" "$themed_home/omarchy/themes/rose-pine/"
cp "$theme_colors" "$themed_home/omarchy/themes/modern-ice/"
names=$(run_themed omarchy-cursor-bibata-list | cut -f1)
[[ $names == $'Bibata-Omarchy\nBibata-Rose-Pine' ]] ||
  fail "each theme with colors gets a cursor named after it, never one of Bibata's own names" "$names"
pass "every theme gets a themed cursor"

# Picking one draws it from Bibata Classic, which is downloaded first.
mkdir -p "$test_home/.local/state/omarchy/current/theme"
cp "$theme_colors" "$test_home/.local/state/omarchy/current/theme/"
: >"$log_file"
if CURSOR_TEST_CURL_FAIL=1 OMARCHY_PATH="$themed_home/omarchy" PATH="$stub_bin:$ROOT/bin:/usr/bin" \
  CURSOR_TEST_LOG="$log_file" HOME="$test_home" XDG_DATA_HOME="$test_home/.local/share" \
  "$ROOT/bin/omarchy-cursor-set" Bibata-Omarchy >/dev/null 2>&1; then
  fail "picking a themed cursor fails when Bibata Classic cannot be downloaded"
fi
grep -Fq 'releases/download/v2.0.7/Bibata-Modern-Classic.tar.xz' "$log_file" ||
  fail "picking a themed cursor downloads Bibata Classic to draw it from" "$(cat "$log_file")"
pass "picking a themed cursor fetches its base"

# Only the themed cursor in use is kept; a theme the user installed is not touched.
mkdir -p "$icons_dir/Bibata-Nord/cursors" "$icons_dir/Bibata-Custom/cursors"
: >"$icons_dir/Bibata-Nord/.omarchy-stamp"
run_cursor_set macOS >/dev/null
[[ ! -e $icons_dir/Bibata-Nord && -d $icons_dir/Bibata-Custom ]] ||
  fail "picking another cursor removes drawn themed cursors and nothing else" "$(ls "$icons_dir")"
pass "picking another cursor clears drawn themed cursors"

# A themed cursor's preview is drawn from its colors before the cursor is, and
# follows them when they change.
preview_cache="$themed_home/.cache"
first=$(XDG_CACHE_HOME="$preview_cache" run_themed omarchy-cursor-preview Bibata-Rose-Pine "$theme_colors")
[[ -s $first && ! -e $themed_home/.local/share/icons/Bibata-Rose-Pine ]] ||
  fail "a themed cursor has a preview before it is drawn" "$first"
sed -i 's/7aa2f7/ff8800/' "$theme_colors"
second=$(XDG_CACHE_HOME="$preview_cache" run_themed omarchy-cursor-preview Bibata-Rose-Pine "$theme_colors")
[[ -s $second && $second != "$first" && ! -e $first ]] ||
  fail "a themed cursor's preview is redrawn when its colors change" "$first -> $second"
pass "themed cursors preview in their own colors"

# A theme's own cursor picked under that theme follows theme switches.
export CURSOR_TEST_OMARCHY="$themed_home/omarchy"
mkdir -p "$themed_home/omarchy/themes/tokyo-night"
cp "$theme_colors" "$themed_home/omarchy/themes/tokyo-night/"
cp -r "$themed_home/.local/share/icons/Bibata-Modern-Classic" "$icons_dir/"
state="$test_home/.local/state/omarchy/current"

run_theme_switch() {
  printf '%s\n' "$1" >"$state/theme.name"
  : >"$log_file"
  CURSOR_TEST_LOG="$log_file" HYPRLAND_INSTANCE_SIGNATURE=test OMARCHY_PATH="$CURSOR_TEST_OMARCHY" \
    HOME="$test_home" XDG_DATA_HOME="$test_home/.local/share" PATH="$stub_bin:$ROOT/bin:/usr/bin" \
    "$ROOT/bin/omarchy-theme-set-cursor"
}

printf 'rose-pine\n' >"$state/theme.name"
run_cursor_set Bibata-Rose-Pine >/dev/null
# What omarchy-launch-shell records when the restarted shell comes up.
printf 'Bibata-Rose-Pine\n' >"$state/cursor.shell"
[[ -e $state/cursor.follows-theme ]] || fail "picking the current theme's cursor marks it to follow the theme"

run_theme_switch tokyo-night
[[ $(<"$state/cursor.name") == "Bibata-Tokyo-Night" && -d $icons_dir/Bibata-Tokyo-Night/cursors ]] ||
  fail "a theme switch moves a matching cursor to the new theme's" "$(<"$state/cursor.name")"
if grep -q -e 'restart-shell' -e $'^hyprctl\treload' "$log_file"; then
  fail "following a theme switch leaves the shell and Hyprland to the switch" "$(cat "$log_file")"
fi
[[ -d $icons_dir/Bibata-Rose-Pine ]] ||
  fail "following a theme switch keeps the cursor the shell was started with"
pass "a matching themed cursor follows theme switches"

run_cursor_set Bibata-Rose-Pine >/dev/null
[[ ! -e $state/cursor.follows-theme ]] || fail "picking another theme's cursor stops following"
run_theme_switch tokyo-night
[[ $(<"$state/cursor.name") == "Bibata-Rose-Pine" ]] ||
  fail "a theme switch leaves a cursor that did not match the theme" "$(<"$state/cursor.name")"
pass "another theme's cursor stays through theme switches"
unset CURSOR_TEST_OMARCHY

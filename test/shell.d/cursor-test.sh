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
  HOME="$test_home" \
  XDG_DATA_HOME="$test_home/.local/share" \
  PATH="$stub_bin:/usr/bin" \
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

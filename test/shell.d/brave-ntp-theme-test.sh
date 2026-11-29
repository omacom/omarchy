#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

grep -q 'omarchy-theme-set-brave-ntp' "$ROOT/bin/omarchy-theme-set" || fail "theme set runs the Brave new tab color update"
pass "theme set runs the Brave new tab color update"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

home="$test_tmp/home"
theme="$home/.local/state/omarchy/current/theme"
root="$home/.config/BraveSoftware/Brave-Browser"
profile="$root/Default"
mkdir -p "$theme" "$profile"
printf 'background = "#ab12cd"\nforeground = "#eeeeee"\n' >"$theme/colors.toml"

solid='{"random": false, "selected_value": "#C0C4FF", "type": "color"}'
preferences="$profile/Preferences"
printf '{"keep":"untouched","brave":{"new_tab_page":{"show_stats":false,"background":%s,"show_background_image":true},"other":1},"tail":"zzz"}\n' "$solid" >"$preferences"
original=$(<"$preferences")

PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_ROOTS="$root" OMARCHY_BRAVE_NTP_SKIP_WAITER=1 \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"

updated=$(<"$preferences")
want='{"random":false,"selected_value":"#AB12CD","type":"color"}'
[[ $updated == "${original%%"$solid"*}$want${original#*"$solid"}" ]] || fail "solid new tab color follows the theme background" "$updated"
[[ $updated == *'"keep":"untouched"'* && $updated == *'"tail":"zzz"'* && $updated == *'"show_stats":false'* ]] || fail "new tab color edit leaves the rest of Preferences in place" "$updated"
python3 - "$preferences" <<'PY' || fail "updated Preferences is still valid JSON"
import json, sys
json.load(open(sys.argv[1]))
PY
pass "solid new tab color follows the theme background"

printf '{"brave":{"new_tab_page":{"background":{"type":"brave","random":true,"selected_value":""},"show_background_image":true}}}\n' >"$preferences"
PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_ROOTS="$root" OMARCHY_BRAVE_NTP_SKIP_WAITER=1 \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"
python3 - "$preferences" <<'PY' || fail "default Brave backgrounds switch to the theme color"
import json, sys
bg = json.load(open(sys.argv[1]))["brave"]["new_tab_page"]["background"]
assert bg == {"random": False, "selected_value": "#AB12CD", "type": "color"}
PY
pass "default Brave backgrounds switch to the theme color"

printf '{"brave":{"new_tab_page":{"show_background_image":true,"show_stats":false}}}\n' >"$preferences"
PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_ROOTS="$root" OMARCHY_BRAVE_NTP_SKIP_WAITER=1 \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"
python3 - "$preferences" <<'PY' || fail "missing background entry is created"
import json, sys
data = json.load(open(sys.argv[1]))
assert data["brave"]["new_tab_page"]["background"]["selected_value"] == "#AB12CD"
assert data["brave"]["new_tab_page"]["show_stats"] is False
PY
pass "missing background entry is created"

custom='{"brave":{"new_tab_page":{"background":{"type":"custom_image","random":false,"selected_value":"photo.png"},"show_background_image":true}}}'
printf '%s\n' "$custom" >"$preferences"
before=$(<"$preferences")
PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_ROOTS="$root" OMARCHY_BRAVE_NTP_SKIP_WAITER=1 \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"
[[ $(<"$preferences") == "$before" ]] || fail "a chosen background image stays in place"
pass "a chosen background image stays in place"

gradient='{"brave":{"new_tab_page":{"background":{"type":"color","random":false,"selected_value":"linear-gradient(90deg, #111 0%, #222 100%)"},"show_background_image":true}}}'
printf '%s\n' "$gradient" >"$preferences"
before=$(<"$preferences")
PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_ROOTS="$root" OMARCHY_BRAVE_NTP_SKIP_WAITER=1 \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"
[[ $(<"$preferences") == "$before" ]] || fail "a chosen gradient stays in place"
pass "a chosen gradient stays in place"

hidden='{"brave":{"new_tab_page":{"background":{"type":"color","random":false,"selected_value":"#C0C4FF"},"show_background_image":false}}}'
printf '%s\n' "$hidden" >"$preferences"
before=$(<"$preferences")
PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_ROOTS="$root" OMARCHY_BRAVE_NTP_SKIP_WAITER=1 \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"
[[ $(<"$preferences") == "$before" ]] || fail "a hidden new tab background stays hidden"
pass "a hidden new tab background stays hidden"

same='{"brave":{"new_tab_page":{"background":{"random": false, "selected_value": "#AB12CD", "type": "color"}}}}'
printf '%s\n' "$same" >"$preferences"
before=$(<"$preferences")
PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_ROOTS="$root" OMARCHY_BRAVE_NTP_SKIP_WAITER=1 \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"
[[ $(<"$preferences") == "$before" ]] || fail "an already matching color is left untouched"
pass "an already matching color is left untouched"

ln -s "$preferences" "$profile/Preferences-link"
# The applicator only walks */Preferences, so a sibling symlink is ignored.
# Point the real file at a symlink and confirm that path is skipped.
rm "$preferences"
ln -s "$test_tmp/elsewhere.json" "$preferences"
printf '%s\n' "$custom" >"$test_tmp/elsewhere.json"
PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_ROOTS="$root" OMARCHY_BRAVE_NTP_SKIP_WAITER=1 \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"
[[ $(<"$test_tmp/elsewhere.json") == "$custom" ]] || fail "a Preferences symlink is left alone"
pass "a Preferences symlink is left alone"
rm "$preferences"
printf '%s\n' "$custom" >"$preferences"

holder_dir="$test_tmp/fake-brave"
mkdir -p "$holder_dir"
cat >"$holder_dir/brave-holder" <<'EOF'
#!/bin/bash
sleep 60
EOF
chmod +x "$holder_dir/brave-holder"
"$holder_dir/brave-holder" &
holder_pid=$!
trap 'kill "$holder_pid" 2>/dev/null || true; rm -rf "$test_tmp"' EXIT
ln -s "host-$holder_pid" "$root/SingletonLock"
before=$(<"$preferences")
PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_ROOTS="$root" OMARCHY_BRAVE_NTP_SKIP_WAITER=1 \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"
[[ $(<"$preferences") == "$before" ]] || fail "an open Brave profile is left for after it exits"
pass "an open Brave profile is left for after it exits"
kill "$holder_pid" 2>/dev/null || true
wait "$holder_pid" 2>/dev/null || true
rm "$root/SingletonLock"

printf '%s\n' "$solid" >"$preferences"
printf '%s\n' '#AB12CD' >"$home/.local/state/omarchy/brave-ntp-color"
PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_WAIT_ROOT="$root" \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"
python3 - "$preferences" <<'PY' || fail "the exit waiter writes the theme color once Brave is closed"
import json, sys
bg = json.load(open(sys.argv[1]))["brave"]["new_tab_page"]["background"]
assert bg["selected_value"] == "#AB12CD"
assert bg["type"] == "color"
PY
pass "the exit waiter writes the theme color once Brave is closed"

printf 'background = "not-a-color"\nforeground = "#eeeeee"\n' >"$theme/colors.toml"
printf '%s\n' "$custom" >"$preferences"
before=$(<"$preferences")
PATH="$ROOT/bin:$PATH" HOME="$home" OMARCHY_BRAVE_NTP_ROOTS="$root" OMARCHY_BRAVE_NTP_SKIP_WAITER=1 \
  "$ROOT/bin/omarchy-theme-set-brave-ntp"
[[ $(<"$preferences") == "$before" ]] || fail "a non-hex theme background leaves Brave unchanged"
pass "a non-hex theme background leaves Brave unchanged"

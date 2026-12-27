#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua
require_command xkbcli
require_command jq

resolved_input_for() {
  local module="$1"
  OMARCHY_PATH="$ROOT" OMARCHY_MODULE="$module" OMARCHY_VCONSOLE="${2-}" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local vconsole = os.getenv("OMARCHY_VCONSOLE")
local real_open = io.open

io.open = function(path, mode)
  if path:match("/omarchy/keyboard%-layouts$") then
    local selected = os.getenv("TEST_KEYBOARD_SELECTION")
    if not selected then return nil end
    local file = io.tmpfile()
    file:write(selected)
    file:seek("set")
    return file
  end

  if path:match("/omarchy/keyboard%-switch$") then
    local shortcut = os.getenv("TEST_KEYBOARD_SWITCH")
    if not shortcut then return nil end
    local file = io.tmpfile()
    file:write(shortcut)
    file:seek("set")
    return file
  end

  if path:match("/fcitx5/profile$") then
    local profile = os.getenv("TEST_FCITX_PROFILE")
    if not profile then return nil end
    local file = io.tmpfile()
    file:write(profile)
    file:seek("set")
    return file
  end

  if path == "/etc/omarchy/input-method" then
    local preference = os.getenv("TEST_INPUT_PREFERENCE")
    if not preference then return nil end
    local file = io.tmpfile()
    file:write(preference)
    file:seek("set")
    return file
  end

  if path ~= "/etc/vconsole.conf" then
    return real_open(path, mode)
  end

  -- An unset OMARCHY_VCONSOLE reaches Lua as "", never nil, so the cases that
  -- ask for a missing /etc/vconsole.conf need the empty string to fail the open.
  if not vconsole or vconsole == "" then
    return nil
  end

  local file = io.tmpfile()
  file:write(vconsole)
  file:seek("set")
  return file
end

io.popen = function(cmd)
  error("unexpected io.popen during Hyprland input load: " .. tostring(cmd))
end

hl = {
  config = function(config)
    local input = config.input
    print(("[%s] [%s] [%s]"):format(input.kb_layout, input.kb_variant, input.kb_options))
  end,
  get_config = function() end,
  on = function() end,
}

o = { window = function() end }

require(os.getenv("OMARCHY_MODULE"))
LUA
}

resolved_input() {
  resolved_input_for "default.hypr.input" "${1-}"
}

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# The greeter compositor takes the layouts default/splash/greeter exports from
# default/splash/layouts, with the greeter's own export reading a fixture.
greeter_vconsole=$test_tmp/vconsole.conf
sed -n '/^while IFS=/,/^done/p' "$ROOT/default/splash/greeter" |
  sed -e "s|/etc/vconsole.conf|$greeter_vconsole|" -e "s|/usr/share/omarchy|$ROOT|" >"$test_tmp/greeter-layouts.sh"
grep -qF "$ROOT/default/splash/layouts $greeter_vconsole" "$test_tmp/greeter-layouts.sh" ||
  fail "the greeter's layouts are read from the fixture" "$(cat "$test_tmp/greeter-layouts.sh")"

resolved_greeter_input() (
  printf '%s' "${1-}" >"$greeter_vconsole"
  . "$test_tmp/greeter-layouts.sh"
  resolved_input_for "default.splash.greeter"
)

assert_resolved_input() {
  local resolver="$1"
  local description="$2"
  local expected="$3"
  local actual

  if (( $# > 3 )); then
    actual=$("$resolver" "$4") || fail "$description" "$actual"
  else
    actual=$("$resolver") || fail "$description" "$actual"
  fi

  [[ $actual == "$expected" ]] ||
    fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  pass "$description"
}

assert_input() {
  assert_resolved_input resolved_input "$@"
}

assert_greeter_input() {
  assert_resolved_input resolved_greeter_input "$@"
}

base_options="omarchy:shift_caps_compose"
toggle_options="$base_options,grp:alts_toggle"

assert_input "missing vconsole.conf falls back to us" "[us] [] [$base_options]"

assert_input "us layout passes through" "[us] [intl] [$base_options]" 'XKBLAYOUT=us
XKBVARIANT=intl
'

assert_input "latin layouts are left alone" "[de] [nodeadkeys] [$base_options]" 'XKBLAYOUT=de
XKBVARIANT=nodeadkeys
'

assert_input "non-latin layout gains us in front" "[us,ara] [,] [$toggle_options]" 'XKBLAYOUT=ara
'

assert_input "prepended us keeps variants aligned" "[us,ru] [,phonetic] [$toggle_options]" 'XKBLAYOUT=ru
XKBVARIANT=phonetic
'
assert_input "non-latin layout in front moves a trailing us to the front" "[us,il] [,] [$toggle_options]" 'XKBLAYOUT=il,us
'
assert_input "a trailing us is not duplicated, so the toggle has one stop per layout" "[us,ru] [,] [$toggle_options]" 'XKBLAYOUT=ru,us
'
assert_input "moving us keeps every layout paired with its variant" "[us,ru] [intl,phonetic] [$toggle_options]" 'XKBLAYOUT=ru,us
XKBVARIANT=phonetic,intl
'
assert_input "a third layout keeps its place and variant" "[us,ua,de] [,,nodeadkeys] [$toggle_options]" 'XKBLAYOUT=ua,us,de
XKBVARIANT=,,nodeadkeys
'
assert_input "a us variant that can't type latin still gets a plain us in front" "[us,ru,us] [,,rus] [$toggle_options]" 'XKBLAYOUT=ru,us
XKBVARIANT=,rus
'

caps=$(xkbcli compile-keymap --include "$ROOT/etc/xkb" --include-defaults --layout us,ru --options omarchy:shift_caps_compose | grep -A5 'key <CAPS>')
[[ $caps == *"Caps_Lock,"*"Multi_key ]"* && $caps == *"LockMods(modifiers=Lock),"*"NoAction() ]"* ]] ||
  fail "Shift + Caps Lock composes without toggling Caps Lock" "$caps"
pass "Shift + Caps Lock composes without toggling Caps Lock"

# The greeter takes no compose or capslock options: they're session comfort
# settings with nothing to do with typing a password. Nor a layout shortcut:
# the screen's keyboard switches (default/splash/layouts orders the layouts,
# test/shell.d/boot-splash-layouts-test.sh).
assert_greeter_input "greeter starts a non-Latin layout in US, without a layout shortcut" "[us,ru] [,phonetic] []" 'XKBLAYOUT=ru
XKBVARIANT=phonetic
XKBOPTIONS=grp:alts_toggle
'

hooks_conf="$ROOT/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
input_lua="$ROOT/default/hypr/input.lua"

hooks_layouts=$(awk -F')' '/\) ;;$/ { gsub(/[[:space:]|]+/, "\n", $1); print $1 }' "$hooks_conf" | grep '^[a-z]\+$' | sort)
lua_layouts=$(sed -n '/^local non_latin_layouts =/,+1p' "$input_lua" | grep -o '"[^"]*"' | tr -d '"' | tr ' ' '\n' | grep '^[a-z]\+$' | sort)

[[ -n $hooks_layouts ]] || fail "non-latin layout list is readable from omarchy_hooks.conf"

[[ $hooks_layouts == "$lua_layouts" ]] ||
  fail "non-latin layout lists stay in sync" "$(diff <(echo "$hooks_layouts") <(echo "$lua_layouts"))"
pass "non-latin layout lists stay in sync with the initramfs hook"

kmscon_sh="$ROOT/install/provisioning/kmscon.sh"
kmscon_layouts=$(sed -n '/^omarchy_keymap_xkb() {/,/^}/p' "$kmscon_sh" | awk -F')' '/ \| ua\)$/ { gsub(/[[:space:]|]+/, "\n", $1); print $1 }' | grep '^[a-z]\+$' | sort)

[[ $hooks_layouts == "$kmscon_layouts" ]] ||
  fail "kmscon non-latin layout list stays in sync" "$(diff <(echo "$hooks_layouts") <(echo "$kmscon_layouts"))"
pass "kmscon non-latin layout list stays in sync with the initramfs hook"

TEST_INPUT_PREFERENCE=$'INPUT_METHOD=hangul\n XKB_LAYOUT="kr" # desktop only\n' assert_input "Korean selection overrides its installer US layout" "[kr] [] [$base_options]" $'XKBLAYOUT=us\n'
TEST_INPUT_PREFERENCE=$'INPUT_METHOD=hangul\nXKB_LAYOUT=kr:kr104\n' assert_input "Korean Right Alt selection maps 한/영 and 한자 to Right Alt and Right Ctrl" "[kr] [kr104] [$base_options]" $'XKBLAYOUT=us\n'
TEST_INPUT_PREFERENCE=$'INPUT_METHOD=none\nXKB_LAYOUT=la\n' assert_input "Lao selection gets Lao behind US on the desktop" "[us,la] [,] [$toggle_options]" $'XKBLAYOUT=us\n'
TEST_INPUT_PREFERENCE=$'INPUT_METHOD=none\nXKB_LAYOUT=xx\n' assert_input "an unknown desktop override is ignored" "[us] [] [$base_options]" $'XKBLAYOUT=us\n'
TEST_INPUT_PREFERENCE=$'INPUT_METHOD=hangul\nXKB_LAYOUT=kr\n' assert_input "a later US variant overrides the Korean preference" "[us] [intl] [$base_options]" $'XKBLAYOUT=us\nXKBVARIANT=intl\n'
TEST_INPUT_PREFERENCE=$'INPUT_METHOD=hangul\nXKB_LAYOUT=kr\n' assert_input "a later layout overrides the Korean preference" "[de] [nodeadkeys] [$base_options]" $'XKBLAYOUT=de\nXKBVARIANT=nodeadkeys\n'

TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,fr\nXKBVARIANT=intl,\n' assert_input "menu selections replace installer desktop defaults" "[us,fr] [intl,] [$base_options]" $'XKBLAYOUT=jp\n'

TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,ru\nXKBVARIANT=,phonetic\n' assert_input "saved non-Latin selections retain the layout shortcut" "[us,ru] [,phonetic] [$toggle_options]" $'XKBLAYOUT=us\n'
assert_input "Serbian Latin stays native on the desktop without a forced US prefix" "[rs] [latin] [$base_options]" $'XKBLAYOUT=rs\nXKBVARIANT=latin\n'
assert_input "Serbian Latin Unicode still gets US first because Q/W/X are replaced" "[us,rs] [,latinunicode] [$toggle_options]" $'XKBLAYOUT=rs\nXKBVARIANT=latinunicode\n'
assert_input "existing US + Serbian Latin keeps the desktop toggle shortcut" "[us,rs] [,latin] [$toggle_options]" $'XKBLAYOUT=us,rs\nXKBVARIANT=,latin\n'
assert_input "Serbian Latin + US keeps the desktop toggle shortcut" "[rs,us] [latin,] [$toggle_options]" $'XKBLAYOUT=rs,us\nXKBVARIANT=latin,\n'
assert_input "Serbian Cyrillic gets US first and a layout toggle on the desktop" "[us,rs] [,] [$toggle_options]" $'XKBLAYOUT=rs\n'

altgr_calls=$(OMARCHY_PATH="$ROOT" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
local real_open = io.open
io.open = function(path, mode)
  if path:match("/omarchy/keyboard%-layouts$") then
    local f = io.tmpfile(); f:write("XKBLAYOUT=de,de\nXKBVARIANT=nodeadkeys,nodeadkeys\n"); f:seek("set"); return f
  elseif path:match("/fcitx5/profile$") then
    local f = io.tmpfile(); f:write("[Groups/0/Items/0]\nName=keyboard-de-nodeadkeys\n"); f:seek("set"); return f
  end
  return real_open(path, mode)
end
local seen_cmd
io.popen = function(cmd)
  seen_cmd = cmd
  return { read = function() return "key <RALT> { [ ISO_Level3_Shift ] };" end, close = function() end }
end
local keyboard = require("default.hypr.keyboard")
assert(keyboard.altgr(), "AltGr layout is detected")
local _, count = seen_cmd:gsub("xkbcli compile%-keymap", "")
print(count)
LUA
)
[[ $altgr_calls == "1" ]] || fail "keyboard.altgr deduplicates identical layouts across Hyprland and Fcitx" "got $altgr_calls calls"
pass "keyboard.altgr deduplicates identical layouts across Hyprland and Fcitx"

OMARCHY_PATH="$ROOT" lua - <<'LUA' || fail "Only hotkeys are shown on screen, never typing"
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
local on_key, shown, down = nil, nil, {}
hl = {
  on = function(_, handler) on_key = handler end,
  is_key_down = function(key) return down[key] == true end,
  timer = function(run) hl.later = run end,
  dispatch = function(event) shown = event end,
  dsp = { event = function(data) return data end },
}
require("default.hypr.visible-hotkeys")

local CODES = { Super_L = 133, Shift_L = 50, Control_R = 105, Alt_R = 108, Left = 113, a = 38, c = 54, p = 33, ampersand = 10 }
local function key(name, state)
  hl.later = nil
  on_key(CODES[name], 0, state)
  down[name], down[CODES[name]] = state == 1, state == 1
  if hl.later then hl.later() end
end
local function press(...)
  shown, down = nil, {}
  for _, name in ipairs({ ... }) do key(name, 1) end
  return shown
end
assert(press("Shift_L", "Super_L", "Left") == "omarchy-visible-hotkey Super Shift Left")
key("Super_L", 0)
assert(shown == "omarchy-visible-hotkey", "letting go of any of its keys is told")
assert(press("a", "Control_R", "c") == "omarchy-visible-hotkey Ctrl c")
key("a", 0)
assert(shown == "omarchy-visible-hotkey Ctrl c", "letting go of another key is not")
assert(press("Super_L", "ampersand") == "omarchy-visible-hotkey Super 1", "the number row goes by its digits")
assert(not press("p") and not press("Shift_L", "p") and not press("Alt_R", "ampersand") and not press("Super_L"))
LUA
pass "Only hotkeys are shown on screen, never typing"

# Layout switching shortcut modes apply only when multiple layouts are active.
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,fr\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'default\n' \
  assert_input "default switch mode leaves Latin pairs without a modifier toggle" "[us,fr] [,] [$base_options]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,ru\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'default\n' \
  assert_input "default switch mode keeps Both Alts for non-Latin pairs" "[us,ru] [,] [$toggle_options]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,fr\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'alt-shift\n' \
  assert_input "alt-shift switch mode emits grp:alt_shift_toggle" "[us,fr] [,] [$base_options,grp:alt_shift_toggle]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,fr\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'ctrl-shift\n' \
  assert_input "ctrl-shift switch mode emits grp:ctrl_shift_toggle" "[us,fr] [,] [$base_options,grp:ctrl_shift_toggle]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,ru\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'both-alts\n' \
  assert_input "both-alts switch mode emits grp:alts_toggle without calling io.popen" "[us,ru] [,] [$base_options,grp:alts_toggle]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=pl,ru\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'both-alts-altgr\n' \
  assert_input "both-alts-altgr switch mode emits grp:alt_altgr_toggle without calling io.popen" "[pl,ru] [,] [$base_options,grp:alt_altgr_toggle]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=de,us\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'both-alts-altgr\n' \
  assert_input "both-alts-altgr switch mode emits grp:alt_altgr_toggle on de,us" "[de,us] [,] [$base_options,grp:alt_altgr_toggle]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,ru\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'caps\n' \
  assert_input "caps switch mode uses grp:caps_toggle without shift_caps_compose" "[us,ru] [,] [grp:caps_toggle]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,ru\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'none\n' \
  assert_input "none switch mode omits grp:* even for non-Latin pairs" "[us,ru] [,] [$base_options]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,ru\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'  alt-shift  \n' \
  assert_input "switch mode trims surrounding whitespace" "[us,ru] [,] [$base_options,grp:alt_shift_toggle]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us,ru\nXKBVARIANT=,\n' TEST_KEYBOARD_SWITCH=$'bogus\n' \
  assert_input "invalid switch mode falls back to default" "[us,ru] [,] [$toggle_options]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us\nXKBVARIANT=\n' TEST_KEYBOARD_SWITCH=$'alt-shift\n' \
  assert_input "single layout ignores alt-shift switch mode" "[us] [] [$base_options]"
TEST_KEYBOARD_SELECTION=$'XKBLAYOUT=us\nXKBVARIANT=\n' TEST_KEYBOARD_SWITCH=$'caps\n' \
  assert_input "single layout keeps shift_caps_compose even when caps is saved" "[us] [] [$base_options]"

# Verify real XKB keymaps compile cleanly and preserve AltGr / Caps behavior.
for pair in "pl,ru:omarchy:shift_caps_compose,grp:alt_shift_toggle" \
            "pl,ru:omarchy:shift_caps_compose,grp:ctrl_shift_toggle" \
            "pl,ru:omarchy:shift_caps_compose,grp:alt_altgr_toggle" \
            "de,us:omarchy:shift_caps_compose,grp:alt_altgr_toggle" \
            "pl,ru:grp:caps_toggle" \
            "pl,ru:omarchy:shift_caps_compose"; do
  layout="${pair%%:*}"
  options="${pair#*:}"
  keymap=$(xkbcli compile-keymap --include "$ROOT/etc/xkb" --include-defaults --layout "$layout" --options "$options") ||
    fail "xkbcli compiles $layout with $options"
  ralt=$(grep -A5 'key <RALT>' <<<"$keymap")
  [[ $ralt == *ISO_Level3_Shift* ]] ||
    fail "AltGr stays mapped to ISO_Level3_Shift for $layout ($options)" "$ralt"
done
pass "switch modes compile cleanly and preserve AltGr on <RALT> for AltGr layouts"

alts_keymap=$(xkbcli compile-keymap --include "$ROOT/etc/xkb" --include-defaults --layout us,ru --options omarchy:shift_caps_compose,grp:alts_toggle) ||
  fail "xkbcli compiles us,ru with grp:alts_toggle"
alts_ralt=$(grep -A5 'key <RALT>' <<<"$alts_keymap")
[[ $alts_ralt == *Alt_R* && $alts_ralt == *ISO_Next_Group* ]] ||
  fail "grp:alts_toggle maps <RALT> to Alt_R / ISO_Next_Group on us,ru" "$alts_ralt"
pass "grp:alts_toggle compiles cleanly on us,ru"

caps_toggle=$(xkbcli compile-keymap --include "$ROOT/etc/xkb" --include-defaults --layout us,ru --options grp:caps_toggle | grep -A5 'key <CAPS>')
[[ $caps_toggle == *ISO_Next_Group* && $caps_toggle == *Caps_Lock* ]] ||
  fail "grp:caps_toggle without shift_caps_compose maps <CAPS> to group toggle" "$caps_toggle"
pass "grp:caps_toggle without shift_caps_compose maps <CAPS> to group toggle"

# Exercise bin/omarchy-keyboard-switch in an isolated XDG_CONFIG_HOME.
switch_home="$test_tmp/switch-home"
switch_config="$test_tmp/switch-xdg"
switch_stubs="$test_tmp/switch-stubs"
mkdir -p "$switch_home" "$switch_config/omarchy" "$switch_stubs"

cat >"$switch_stubs/hyprctl" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$HYPRCTL_LOG"
if [[ $1 == "-j" && $2 == "getoption" && $3 == "input:kb_layout" ]]; then
  [[ -n ${FAKE_KB_LAYOUT:-} ]] || exit 1
  printf '{"str":"%s"}\n' "$FAKE_KB_LAYOUT"
elif [[ $1 == "-j" && $2 == "getoption" && $3 == "input:kb_options" ]]; then
  [[ -n ${FAKE_KB_OPTIONS+x} ]] || exit 1
  printf '{"str":"%s"}\n' "$FAKE_KB_OPTIONS"
fi
STUB
cat >"$switch_stubs/omarchy-notification-send" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$NOTIFY_LOG"
STUB
chmod +x "$switch_stubs/hyprctl" "$switch_stubs/omarchy-notification-send"

run_switch() {
  HOME="$switch_home" XDG_CONFIG_HOME="$switch_config" OMARCHY_PATH="$ROOT" \
    HYPRLAND_INSTANCE_SIGNATURE="test" HYPRCTL_LOG="$test_tmp/hyprctl.log" \
    NOTIFY_LOG="$test_tmp/notify.log" PATH="$switch_stubs:$ROOT/bin:$PATH" \
    omarchy-keyboard-switch "$@"
}

alt_shift_msg=$(jq -r '."keyboardSwitch.altShift"' "$ROOT/default/i18n/en/cli.json")
override_msg=$(jq -r '."keyboardSwitch.override"' "$ROOT/default/i18n/en/cli.json")
[[ -n $alt_shift_msg && $alt_shift_msg != "null" ]] || fail "keyboardSwitch.altShift exists in en/cli.json"
[[ -n $override_msg && $override_msg != "null" ]] || fail "keyboardSwitch.override exists in en/cli.json"

[[ $(run_switch) == "default" ]] || fail "omarchy-keyboard-switch reports default when unset"
pass "omarchy-keyboard-switch reports default when unset"

: >"$test_tmp/hyprctl.log"
: >"$test_tmp/notify.log"
FAKE_KB_LAYOUT="us,ru" FAKE_KB_OPTIONS="omarchy:shift_caps_compose,grp:alt_shift_toggle" run_switch alt-shift
[[ $(run_switch) == "alt-shift" ]] || fail "omarchy-keyboard-switch saves and reads alt-shift"
[[ $(<"$switch_config/omarchy/keyboard-switch") == "alt-shift" ]] || fail "omarchy-keyboard-switch writes state under XDG_CONFIG_HOME"
grep -qx 'reload' "$test_tmp/hyprctl.log" || fail "omarchy-keyboard-switch reloads Hyprland"
grep -qF -- "$alt_shift_msg" "$test_tmp/notify.log" || fail "omarchy-keyboard-switch sends confirmation notification"
grep -q -- '-u low' "$test_tmp/notify.log" || fail "omarchy-keyboard-switch uses low urgency for confirmation notification"
! grep -qF -- "$override_msg" "$test_tmp/notify.log" || fail "omarchy-keyboard-switch does not warn when kb_options matches"
pass "omarchy-keyboard-switch saves state, reloads Hyprland, and notifies"

: >"$test_tmp/notify.log"
printf 'XKBLAYOUT=pl,ru\nXKBVARIANT=,\n' >"$switch_config/omarchy/keyboard-layouts"
FAKE_KB_LAYOUT="pl,ru" FAKE_KB_OPTIONS="omarchy:shift_caps_compose,grp:alt_altgr_toggle" run_switch both-alts
[[ $(<"$switch_config/omarchy/keyboard-switch") == "both-alts-altgr" ]] || fail "omarchy-keyboard-switch both-alts persists both-alts-altgr for AltGr layouts (pl,ru)"
[[ $(run_switch) == "both-alts" ]] || fail "omarchy-keyboard-switch getter maps both-alts-altgr back to both-alts"
! grep -qF -- "$override_msg" "$test_tmp/notify.log" || fail "omarchy-keyboard-switch does not warn when grp:alt_altgr_toggle matches both-alts-altgr"
: >"$test_tmp/notify.log"
FAKE_KB_LAYOUT="pl,ru" FAKE_KB_OPTIONS="omarchy:shift_caps_compose,grp:alts_toggle" run_switch both-alts
grep -qF -- "$override_msg" "$test_tmp/notify.log" || fail "omarchy-keyboard-switch warns when both-alts-altgr is overridden by grp:alts_toggle"
pass "omarchy-keyboard-switch resolves both-alts to both-alts-altgr on AltGr layouts"

: >"$test_tmp/notify.log"
printf 'XKBLAYOUT=us,ru\nXKBVARIANT=,\n' >"$switch_config/omarchy/keyboard-layouts"
FAKE_KB_LAYOUT="us,ru" FAKE_KB_OPTIONS="omarchy:shift_caps_compose,grp:alts_toggle" run_switch both-alts
[[ $(<"$switch_config/omarchy/keyboard-switch") == "both-alts" ]] || fail "omarchy-keyboard-switch both-alts persists both-alts for plain us,ru"
[[ $(run_switch) == "both-alts" ]] || fail "omarchy-keyboard-switch getter prints both-alts"
! grep -qF -- "$override_msg" "$test_tmp/notify.log" || fail "omarchy-keyboard-switch does not warn when grp:alts_toggle matches both-alts"
pass "omarchy-keyboard-switch resolves both-alts to both-alts on plain us,ru"

mkdir -p "$switch_config/fcitx5"
printf '[Groups/0/Items/0]\nName=keyboard-de\n' >"$switch_config/fcitx5/profile"
FAKE_KB_LAYOUT="us,ru" FAKE_KB_OPTIONS="omarchy:shift_caps_compose,grp:alt_altgr_toggle" run_switch both-alts
[[ $(<"$switch_config/omarchy/keyboard-switch") == "both-alts-altgr" ]] || fail "omarchy-keyboard-switch detects AltGr from Fcitx5 profile"
[[ $(run_switch) == "both-alts" ]] || fail "omarchy-keyboard-switch getter prints both-alts for Fcitx5 AltGr"
rm -rf "$switch_config/fcitx5"
pass "omarchy-keyboard-switch detects AltGr layouts in Fcitx5 profile"

: >"$test_tmp/notify.log"
FAKE_KB_LAYOUT="us,ru" FAKE_KB_OPTIONS="omarchy:shift_caps_compose,grp:alts_toggle" run_switch ctrl-shift
grep -qF -- "$override_msg" "$test_tmp/notify.log" || fail "omarchy-keyboard-switch warns when personal kb_options overrides the choice"
! grep -q -- '-u low' "$test_tmp/notify.log" || fail "omarchy-keyboard-switch keeps normal urgency for override warning"
pass "omarchy-keyboard-switch warns when personal kb_options overrides the choice"

run_switch default
[[ ! -e $switch_config/omarchy/keyboard-switch ]] || fail "omarchy-keyboard-switch default removes the state file"
[[ $(run_switch) == "default" ]] || fail "omarchy-keyboard-switch reads default after removal"
pass "omarchy-keyboard-switch default removes the state file"

printf 'bogus\n' >"$switch_config/omarchy/keyboard-switch"
[[ $(run_switch) == "default" ]] || fail "omarchy-keyboard-switch falls back to default for unrecognized file contents"
pass "omarchy-keyboard-switch falls back to default for unrecognized file contents"

if run_switch invalid-mode 2>/dev/null; then
  fail "omarchy-keyboard-switch rejects unknown modes"
fi
if run_switch both-alts-altgr 2>/dev/null; then
  fail "omarchy-keyboard-switch rejects internal both-alts-altgr as a CLI argument"
fi
if run_switch alt-shift extra 2>/dev/null; then
  fail "omarchy-keyboard-switch rejects extra arguments"
fi
pass "omarchy-keyboard-switch rejects unknown modes, internal values, and extra arguments"

# Verify typing_setup.py keeps both-alts in sync with AltGr when layouts change.
typing_checks_out=$(OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" python3 "$ROOT/test/shell.d/typing-setup-checks.py" 2>&1) ||
  fail "typing_setup.py unit checks pass" "$typing_checks_out"
pass "typing_setup.py unit checks pass"

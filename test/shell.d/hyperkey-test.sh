#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command lua
require_command python3
require_command xkbcli

scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT

# The keymap Hyprland builds from Omarchy's XKB data, driven through
# libxkbcommon itself: which modifiers Caps Lock holds, and what it types.
# Each step is +key (press) or -key (release), *lock: Caps Lock locked the way
# Hyprland carries it over into a new keymap, or @N: switch to layout N, which
# may name a variant as in de(neo). Prints what each step leaves.
# With ROUNDTRIP=1 the keymap first goes through the text apps receive.
xkb_check() {
  HOME="$scratch" XDG_CONFIG_HOME="$scratch" OMARCHY_XKB="$ROOT/etc/xkb" python3 - "$@" <<'PY'
import ctypes, os, sys

layout, options, *keys = sys.argv[1:]
xkb = ctypes.CDLL("libxkbcommon.so.0")
xkb.xkb_context_new.restype = ctypes.c_void_p
xkb.xkb_context_include_path_append.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
xkb.xkb_context_include_path_append_default.argtypes = [ctypes.c_void_p]
xkb.xkb_keymap_new_from_names.restype = ctypes.c_void_p
xkb.xkb_keymap_new_from_names.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_int]
xkb.xkb_keymap_get_as_string.restype = ctypes.c_char_p
xkb.xkb_keymap_get_as_string.argtypes = [ctypes.c_void_p, ctypes.c_int]
xkb.xkb_keymap_new_from_string.restype = ctypes.c_void_p
xkb.xkb_keymap_new_from_string.argtypes = [ctypes.c_void_p, ctypes.c_char_p, ctypes.c_int, ctypes.c_int]
xkb.xkb_keymap_mod_get_index.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
xkb.xkb_state_new.restype = ctypes.c_void_p
xkb.xkb_state_new.argtypes = [ctypes.c_void_p]
xkb.xkb_state_update_key.argtypes = [ctypes.c_void_p, ctypes.c_uint32, ctypes.c_int]
xkb.xkb_state_update_mask.argtypes = [ctypes.c_void_p] + [ctypes.c_uint32] * 6
xkb.xkb_state_serialize_mods.restype = ctypes.c_uint32
xkb.xkb_state_serialize_mods.argtypes = [ctypes.c_void_p, ctypes.c_int]
xkb.xkb_state_key_get_one_sym.restype = ctypes.c_uint32
xkb.xkb_state_key_get_one_sym.argtypes = [ctypes.c_void_p, ctypes.c_uint32]
xkb.xkb_keysym_get_name.argtypes = [ctypes.c_uint32, ctypes.c_char_p, ctypes.c_size_t]

class RuleNames(ctypes.Structure):
  _fields_ = [(name, ctypes.c_char_p) for name in ("rules", "model", "layout", "variant", "options")]

# This checkout's XKB data first, then the system's. HOME and XDG_CONFIG_HOME
# are a scratch directory and the XKB_DEFAULT_* names are ignored, so neither a
# user's ~/.config/xkb nor the environment can change what is being tested.
context = xkb.xkb_context_new(1 | 2)
xkb.xkb_context_include_path_append(context, os.environ["OMARCHY_XKB"].encode())
xkb.xkb_context_include_path_append_default(context)
parts = [part.rstrip(")").split("(") + [""] for part in layout.split(",")]
names = RuleNames(b"evdev", b"pc105", ",".join(p[0] for p in parts).encode(), ",".join(p[1] for p in parts).encode(), options.encode())
keymap = xkb.xkb_keymap_new_from_names(context, ctypes.byref(names), 0)
if not keymap:
  sys.exit(f"keymap did not compile for {layout} with {options}")
if os.environ.get("ROUNDTRIP"):
  keymap = xkb.xkb_keymap_new_from_string(context, xkb.xkb_keymap_get_as_string(keymap, 1), 1, 0)
  if not keymap:
    sys.exit("the keymap apps receive did not compile")
state = xkb.xkb_state_new(keymap)

codes = {"caps": 66, "shift": 50, "t": 28, "altgr": 108}
bits = {name: 1 << xkb.xkb_keymap_mod_get_index(keymap, name.encode()) for name in ("Shift", "Lock", "Control", "Mod1", "Mod4", "Mod5")}

def held():
  mask = xkb.xkb_state_serialize_mods(state, 1 << 3)
  return "+".join(name for name, bit in bits.items() if mask & bit) or "none"

def sym(key):
  buffer = ctypes.create_string_buffer(64)
  xkb.xkb_keysym_get_name(xkb.xkb_state_key_get_one_sym(state, codes[key]), buffer, 64)
  return buffer.value.decode()

out = []
for step in keys:
  if step == "*lock":
    xkb.xkb_state_update_mask(state, 0, 0, bits["Lock"], 0, 0, 0)
  elif step[0] == "@":
    xkb.xkb_state_update_mask(state, 0, 0, 0, 0, 0, int(step[1:]) - 1)
  else:
    key = step[1:]
    if step[0] == "+":
      out.append(sym(key))
    xkb.xkb_state_update_key(state, codes[key], 1 if step[0] == "+" else 0)
  out.append(held())
print(" ".join(out))
PY
}

assert_xkb() {
  local description="$1" expected="$2" actual
  shift 2
  actual=$(xkb_check "$@") || fail "$description" "$actual"
  [[ $actual == "$expected" ]] || fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  pass "$description"
}

hyper="Shift+Control+Mod1+Mod4"

assert_xkb "Caps Lock holds all four modifiers and lets go of them all" \
  "Hyper_L $hyper none" us omarchy:caps_hyper +caps -caps
assert_xkb "a key pressed with Caps Lock held carries the Hyper modifiers" \
  "Hyper_L $hyper T $hyper $hyper none" us omarchy:caps_hyper +caps +t -t -caps
assert_xkb "Shift + Caps Lock is still the compose key, without locking anything" \
  "Shift_L Shift Multi_key Shift Shift none" us omarchy:caps_hyper +shift +caps -caps -shift
assert_xkb "the Hyper key wins over the default compose option listed before it" \
  "Hyper_L $hyper none" us omarchy:shift_caps_compose,omarchy:caps_hyper +caps -caps
assert_xkb "the Hyper key works with a second, non-Latin layout" \
  "Hyper_L $hyper none" us,ru omarchy:shift_caps_compose,grp:alts_toggle,omarchy:caps_hyper +caps -caps
assert_xkb "the Hyper key works on every later layout, even one that sets Caps Lock itself" \
  "none Hyper_L $hyper none none Hyper_L $hyper none none Hyper_L $hyper none none Shift_L Shift Multi_key Shift Shift none" \
  "us,jp,de(neo),us(colemak)" omarchy:shift_caps_compose,grp:alts_toggle,omarchy:caps_hyper \
  @2 +caps -caps @3 +caps -caps @4 +caps -caps @2 +shift +caps -caps -shift
assert_xkb "the Hyper key works on a German layout, with AltGr held too" \
  "Hyper_L $hyper none ISO_Level3_Shift Mod5 Hyper_L $hyper+Mod5 Mod5 none" \
  de omarchy:shift_caps_compose,omarchy:caps_hyper +caps -caps +altgr +caps -caps -altgr
assert_xkb "a Caps Lock left on when the Hyper key comes on goes off with one press" \
  "Lock Caps_Lock Lock none Hyper_L $hyper none" \
  us omarchy:shift_caps_compose,omarchy:caps_hyper '*lock' +caps -caps +caps -caps
assert_xkb "Shift + Caps Lock still composes while a Caps Lock left on waits" \
  "Lock Shift_L Shift+Lock Multi_key Shift+Lock Shift+Lock Lock" \
  us omarchy:shift_caps_compose,omarchy:caps_hyper '*lock' +shift +caps -caps -shift
ROUNDTRIP=1 assert_xkb "apps get the same keymap: Hyper, compose and the way out of Caps Lock" \
  "Hyper_L $hyper none Shift_L Shift Multi_key Shift Shift none Lock Caps_Lock Lock none" \
  de omarchy:shift_caps_compose,omarchy:caps_hyper +caps -caps +shift +caps -caps -shift '*lock' +caps -caps
assert_xkb "without the option Caps Lock still locks" \
  "Caps_Lock Lock Lock Caps_Lock Lock none" us omarchy:shift_caps_compose +caps -caps +caps -caps

caps=$(HOME="$scratch" XDG_CONFIG_HOME="$scratch" xkbcli compile-keymap --include "$ROOT/etc/xkb" --include-defaults --layout us --options omarchy:caps_hyper | grep -A5 'key <CAPS>')
[[ $caps == *"Hyper_L,"*"Multi_key,"*"Caps_Lock ]"* ]] || fail "xkbcli compiles the Hyper key option" "$caps"
pass "xkbcli compiles the Hyper key option"

# The toggle file, loaded after the user's input.lua as default/hypr/toggles.lua
# loads it, with the kb_options in effect at that point.
toggle_load() {
  OMARCHY_PATH="$ROOT" KB_OPTIONS="$1" ESCAPE="${2:-}" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local set, handlers = nil, {}
hl = {
  get_config = function(key)
    assert(key == "input.kb_options", "reads kb_options")
    return os.getenv("KB_OPTIONS")
  end,
  config = function(config) set = config.input.kb_options end,
  on = function(event, fn) handlers[event] = fn end,
}

if os.getenv("ESCAPE") == "false" then
  omarchy_hyperkey_escape = false
end

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/toggles/hyperkey.lua")
print(("[%s] [%s]"):format(set or "unchanged", handlers["input.keyboard.key"] and "tap" or "no tap"))
LUA
}

assert_toggle() {
  local description="$1" expected="$2" actual
  shift 2
  actual=$(toggle_load "$@") || fail "$description" "$actual"
  [[ $actual == "$expected" ]] || fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  pass "$description"
}

assert_toggle "the option joins Omarchy's default kb_options" \
  "[omarchy:shift_caps_compose,omarchy:caps_hyper] [tap]" "omarchy:shift_caps_compose"
assert_toggle "the option joins kb_options set under Setup > Input" \
  "[omarchy:shift_caps_compose,grp:alts_toggle,omarchy:caps_hyper] [tap]" "omarchy:shift_caps_compose,grp:alts_toggle"
assert_toggle "the option stands alone when kb_options are empty" \
  "[omarchy:caps_hyper] [tap]" ""
assert_toggle "the option is not added twice" \
  "[unchanged] [tap]" "grp:alts_toggle,omarchy:caps_hyper"
assert_toggle "omarchy_hyperkey_escape = false leaves taps alone" \
  "[omarchy:caps_hyper] [no tap]" "" false

# Feed key events to the tap handler. Each step is "<keycode> <time_ms> <state>";
# the output lists the Escape key states sent. CAPS_LOCK=on has a keyboard
# report a Caps Lock left on from before.
tap_events() {
  OMARCHY_PATH="$ROOT" EVENTS="$1" CAPS_LOCK="${2:-off}" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local handler, sent = nil, {}
-- No hl.timer: Escape has to go down and up while the Caps Lock release is
-- being handled, before Hyprland sends the window the modifiers for it.
hl = {
  get_config = function() return "" end,
  config = function() end,
  on = function(_, fn) handler = fn end,
  dsp = { send_key_state = function(args) return args end },
  dispatch = function(args)
    assert(args.mods == "" and args.key == "Escape", "sends a plain Escape")
    table.insert(sent, args.state)
  end,
  get_devices = function()
    return { { name = "keyboard", caps_lock = os.getenv("CAPS_LOCK") == "on" }, { name = "mouse" } }
  end,
}

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/toggles/hyperkey.lua")
for keycode, time, state in os.getenv("EVENTS"):gmatch("(%d+) (%d+) (%d+)") do
  local before = #sent
  handler(tonumber(keycode), tonumber(time), tonumber(state))
  assert((#sent - before) % 2 == 0, "Escape goes down and up within one key event")
end
print(#sent == 0 and "nothing" or table.concat(sent, " "))
LUA
}

assert_tap() {
  local description="$1" expected="$2" events="$3" caps_lock="${4:-off}" actual
  actual=$(tap_events "$events" "$caps_lock") || fail "$description" "$actual"
  [[ $actual == "$expected" ]] || fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  pass "$description"
}

caps=66 shift=50 t=28 escape="down up"

assert_tap "a quick tap on Caps Lock is Escape" "$escape" "$caps 1000 1 $caps 1120 0"
assert_tap "a key pressed during the hold makes it Hyper, not a tap" "nothing" "$caps 1000 1 $t 1050 1 $t 1080 0 $caps 1120 0"
assert_tap "a key still held from before makes it a chord, not a tap" "nothing" "$t 900 1 $caps 1000 1 $caps 1120 0"
assert_tap "Shift + Caps Lock composes without sending Escape" "nothing" "$shift 900 1 $caps 1000 1 $caps 1100 0 $shift 1150 0"
assert_tap "holding Caps Lock and letting go is not a tap" "nothing" "$caps 1000 1 $caps 1400 0"
assert_tap "key repeat does not end a tap" "$escape" "$caps 1000 1 $caps 1100 2 $caps 1200 0"
assert_tap "a key released before Caps Lock goes down doesn't count" "$escape" "$t 900 1 $t 950 0 $caps 1000 1 $caps 1100 0"
assert_tap "a key whose release was missed stops counting as held" "$escape" "$t 1000 1 $caps 20000 1 $caps 20100 0"
assert_tap "each tap is its own" "$escape $escape" "$caps 1000 1 $caps 1100 0 $caps 2000 1 $caps 2100 0"
assert_tap "an input method handing the keys back is no second tap" "$escape" \
  "$caps 1000 1 $caps 1000 1 $caps 1100 0 $caps 1100 0"
assert_tap "...not even when its copy comes after the tap" "$escape" \
  "$caps 1000 1 $caps 1100 0 $caps 1000 1 $caps 1100 0"
assert_tap "the press that turns off a Caps Lock left on is not a tap" "nothing" \
  "$caps 1000 1 $caps 1100 0" on

# HYPER in bindings, as written under Setup > Keyboard > Keybindings.
HOME="$scratch" OMARCHY_PATH="$ROOT" lua - <<'LUA' || fail "HYPER in a binding stands for all four modifiers"
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local bound, unbound = {}, {}
hl = setmetatable({
  dsp = setmetatable({}, {
    __index = function(_, name)
      return function(arg) return { dsp = name, arg = arg } end
    end,
  }),
  bind = function(keys) table.insert(bound, keys) end,
  unbind = function(keys) table.insert(unbound, keys) end,
}, {
  __index = function()
    return function() return {} end
  end,
})

require("default.hypr.helpers")

o.bind("HYPER + T", "Terminal", "terminal")
o.rebind("HYPER + code:56", "Browser", "browser")
o.bind("SUPER + H", "Not hyper", "h")
o.bind("HYPERDRIVE", "A keysym that merely starts with HYPER", "x")

assert(bound[1] == "SUPER + CTRL + ALT + SHIFT + T", bound[1])
assert(unbound[1] == "SUPER + CTRL + ALT + SHIFT + code:56", unbound[1])
assert(bound[2] == "SUPER + CTRL + ALT + SHIFT + code:56", bound[2])
assert(bound[3] == "SUPER + H", bound[3])
assert(bound[4] == "HYPERDRIVE", bound[4])
LUA
pass "HYPER in a binding stands for all four modifiers"

# The command flips the toggle file through omarchy-hyprland-toggle and says
# what Caps Lock does now.
mkdir -p "$scratch/bin" "$scratch/home"
for stub in omarchy-hyprland-toggle omarchy-notification-send; do
  cat >"$scratch/bin/$stub" <<STUB
#!/bin/bash
echo "$stub \$*" >>"$scratch/calls"
STUB
  chmod +x "$scratch/bin/$stub"
done

toggle_command() {
  rm -f "$scratch/calls"
  HOME="$scratch/home" PATH="$scratch/bin:$ROOT/bin:$PATH" omarchy-toggle-hyperkey "$@"
}

flag="$scratch/home/.local/state/omarchy/toggles/hypr/hyperkey.lua"
catalog=$ROOT/default/i18n/en/cli.json
enabled=$(jq -er '."input.hyperkeyEnabled"' "$catalog") || fail "the catalog has the Hyper key on message"
enabled_body=$(jq -er '."input.hyperkeyEnabledBody"' "$catalog") || fail "the catalog has the Hyper key on body"
disabled=$(jq -er '."input.hyperkeyDisabled"' "$catalog") || fail "the catalog has the Hyper key off message"

notification() {
  grep '^omarchy-notification-send ' "$scratch/calls"
}

toggle_command on
grep -qx "omarchy-hyprland-toggle hyperkey on" "$scratch/calls" || fail "on turns the Hyper key on" "$(cat "$scratch/calls")"
[[ $(notification) == *" $enabled $enabled_body" ]] || fail "on says what Caps Lock does now" "$(cat "$scratch/calls")"
pass "on turns the Hyper key on"

toggle_command off
grep -qx "omarchy-hyprland-toggle hyperkey off" "$scratch/calls" || fail "off turns the Hyper key off" "$(cat "$scratch/calls")"
[[ $(notification) == *" $disabled" ]] || fail "off says Caps Lock is back" "$(cat "$scratch/calls")"
pass "off turns the Hyper key off"

toggle_command
grep -qx "omarchy-hyprland-toggle hyperkey on" "$scratch/calls" || fail "toggle turns an off Hyper key on" "$(cat "$scratch/calls")"
mkdir -p "${flag%/*}" && touch "$flag"
toggle_command toggle
grep -qx "omarchy-hyprland-toggle hyperkey off" "$scratch/calls" || fail "toggle turns an on Hyper key off" "$(cat "$scratch/calls")"
pass "toggle flips the Hyper key"

if toggle_command sideways 2>/dev/null; then
  fail "an unknown argument is refused"
fi
[[ ! -e $scratch/calls ]] || fail "an unknown argument changes nothing" "$(cat "$scratch/calls")"
pass "an unknown argument is refused"

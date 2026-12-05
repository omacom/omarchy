#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin=$test_tmp/bin
log=$test_tmp/log
state=$test_tmp/state/omarchy
mkdir -p "$mock_bin" "$test_tmp/run"
for cmd in omarchy-system systemctl sudo; do
  printf '#!/bin/bash\necho "%s $*" >>"$LOG"\n' "$cmd" >"$mock_bin/$cmd"
done
chmod +x "$mock_bin"/*
echo "root=/dev/mapper/root" >"$test_tmp/cmdline"

tiny() {
  LOG=$log XDG_CONFIG_HOME=$test_tmp/config XDG_STATE_HOME=$test_tmp/state XDG_RUNTIME_DIR=$test_tmp/run OMARCHY_TINY_CMDLINE=$test_tmp/cmdline \
    PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-system-tiny" "$@"
}

# Off, a login is the desktop, and bare status doesn't arm or reboot.
: >"$log"
! tiny take || fail "take fails when Tiny is off"
[[ ! -e $test_tmp/run/omarchy-tiny ]] || fail "a desktop login isn't marked Tiny"
[[ $(tiny) == "This session is the desktop" ]] || fail "bare command prints desktop status"
[[ ! -e $state/tiny ]] || fail "bare command does not arm Tiny"
! grep -q "reboot" "$log" || fail "bare command does not reboot"
pass "a login is the desktop while Tiny is off, and bare status is non-destructive"

# Turning it on reboots into it, and every login is then Tiny, with the
# services it keeps off checking this boot's marker.
: >"$log"
tiny on
[[ -f $state/tiny ]] || fail "Tiny turns on"
grep -qx "omarchy-system reboot" "$log" || fail "Tiny reboots into itself"
mkdir -p "$test_tmp/config/systemd/user/graphical-session.target.wants"
touch "$test_tmp/config/systemd/user/graphical-session.target.wants/omarchy-speaker-tuning.service"
tiny take || fail "take succeeds while Tiny is on"
for unit in app-@autostart.service bt-agent.service omarchy-clock-resync.timer omarchy-crash-watch.service omarchy-fcitx5.service omarchy-migrate-notify.service; do
  grep -qx 'ConditionPathExists=!%t/omarchy-tiny' "$test_tmp/run/systemd/user/$unit.d/omarchy-tiny.conf" ||
    fail "Tiny keeps $unit off"
done
[[ ! -e $test_tmp/run/systemd/user/omarchy-sleep-lock.service.d/omarchy-tiny.conf ]] ||
  fail "Tiny keeps omarchy-sleep-lock.service enabled so suspend signs out before sleep"
grep -qx 'Requisite=pipewire.service' "$test_tmp/run/systemd/user/omarchy-speaker-tuning.service.d/omarchy-tiny.conf" ||
  fail "Tiny defers speaker tuning so graphical-session.target does not wake PipeWire"
grep -qx 'Wants=omarchy-speaker-tuning.service' "$test_tmp/run/systemd/user/pipewire.service.d/omarchy-tiny-speaker-tuning.conf" ||
  fail "Tiny starts speaker tuning when PipeWire wakes on first audio use"
grep -qx "systemctl --user stop pipewire-pulse.service wireplumber.service pipewire.service" "$log" ||
  fail "Tiny stops PipeWire services while leaving sockets active" "$(cat "$log")"
! grep -q "pipewire.*\.socket" "$log" ||
  fail "Tiny leaves PipeWire sockets listening for on-demand audio" "$(cat "$log")"
grep -qx "sudo -n /usr/bin/systemctl stop bluetooth.service" "$log" ||
  fail "Tiny stops bluetooth.service at login" "$(cat "$log")"
pass "Tiny lasts across logins, keeps shell/autostart units off, parks audio on its sockets, and stops Bluetooth"

# off from Tiny reboots into the desktop; from the desktop it doesn't.
: >"$log"
tiny off
[[ ! -e $state/tiny && ! -e $test_tmp/run/omarchy-tiny ]] || fail "off turns Tiny off"
grep -qx "omarchy-system reboot" "$log" || fail "off reboots out of Tiny"
: >"$log"
tiny off
! grep -q "reboot" "$log" || fail "off from the desktop doesn't reboot"
pass "off reboots out of Tiny, and only out of it"

# omarchy.tiny on the kernel command line makes that boot Tiny alone.
echo "root=/dev/mapper/root quiet omarchy.tiny" >"$test_tmp/cmdline"
tiny take || fail "a boot with omarchy.tiny is Tiny"
[[ ! -e $state/tiny ]] || fail "omarchy.tiny doesn't turn Tiny on for later boots"
echo "root=/dev/mapper/root omarchy.tinyfoo x=omarchy.tiny" >"$test_tmp/cmdline"
rm -f "$test_tmp/run/omarchy-tiny"
! tiny take || fail "only omarchy.tiny itself counts"
pass "omarchy.tiny at the boot menu makes one boot Tiny"

# Locking in Tiny signs out, which the login screen then guards.
: >"$log"
LOG=$log OMARCHY_TINY=1 PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-system-lock"
grep -qx "omarchy-system logout" "$log" || fail "locking in Tiny signs out" "$(cat "$log")"
pass "locking in Tiny signs out to the login screen"

# Tiny's Hyprland config disables animations, Xwayland, startup_hold_layer,
# shell shortcuts, dictation and user start-ups, and starts only Tiny's own
# commands. A chosen dictation backend is installed here, so only Tiny keeps
# its keys and its own Hyprland integration out.
require_command lua
mkdir -p "$test_tmp/home/.config/omarchy/defaults" "$test_tmp/home/.config/fakedict"
echo fakedict >"$test_tmp/home/.config/omarchy/defaults/dictation"
echo 'dictation_backend_loaded = true' >"$test_tmp/home/.config/fakedict/shortcuts.lua"
for cmd in fakedict omarchy-dictation-fakedict; do
  printf '#!/bin/bash\n' >"$mock_bin/$cmd"
done
chmod +x "$mock_bin"/*
OMARCHY_TINY=1 OMARCHY_TINY_BATTERY= OMARCHY_PATH="$ROOT" HOME="$test_tmp/home" XDG_CONFIG_HOME="$test_tmp/home/.config" PATH="$mock_bin:$PATH" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
local configs, start_fns, ran, binds = {}, {}, {}, {}
local function proxy()
  return setmetatable({}, {
    __index = function(self, k) local v = proxy(); rawset(self, k, v); return v end,
    __call = function() return {} end,
  })
end
local dsp = proxy()
rawset(dsp, "global", function(n) return { global = n } end)
rawset(dsp, "exec_cmd", function(c) return { exec = c } end)
hl = setmetatable({
  dsp = dsp,
  config = function(t) table.insert(configs, t) end,
  on = function(ev, fn) if ev == "hyprland.start" then table.insert(start_fns, fn) end end,
  exec_cmd = function(c) ran[c] = true end,
  bind = function(k, d) table.insert(binds, { k = k, d = d }) end,
  get_config = function(k) if k == "misc.startup_hold_layer" then return "" end end,
  get_active_window = function() return nil end,
}, { __index = function() return function() return {} end end })

require("default.hypr.omarchy")
o.exec_on_start("user-startup")
for _, fn in ipairs(start_fns) do fn() end

assert(not ran["omarchy-launch-shell"], "Tiny does not launch the shell")
assert(not ran["user-startup"], "Tiny skips user start-ups")
assert(not ran["omarchy-launch-terminal"], "Tiny does not launch a terminal")
assert(ran["omarchy-provision-next-boot"], "Tiny runs queued next-boot work")
for cmd in pairs(ran) do
  assert(not cmd:find("omarchy-drive-automount", 1, true), "Tiny does not run drive automount: " .. cmd)
  assert(not cmd:find("uwsm-app", 1, true), "Tiny does not launch via uwsm-app: " .. cmd)
end
assert(o.launch("foot"):find("^systemd%-run "), "Tiny launches via systemd-run instead of uwsm-app")

local anim, xwayland, hold, sync_gsettings
for _, cfg in ipairs(configs) do
  if cfg.animations and cfg.animations.enabled ~= nil then anim = cfg.animations.enabled end
  if cfg.xwayland and cfg.xwayland.enabled ~= nil then xwayland = cfg.xwayland.enabled end
  if cfg.misc and cfg.misc.startup_hold_layer ~= nil then hold = cfg.misc.startup_hold_layer end
  if cfg.cursor and cfg.cursor.sync_gsettings_theme ~= nil then sync_gsettings = cfg.cursor.sync_gsettings_theme end
end
assert(anim == false, "Tiny disables animations after looknfeel")
assert(xwayland == false, "Tiny disables Xwayland")
assert(hold == "", "Tiny clears startup_hold_layer")
assert(sync_gsettings == false, "Tiny disables GSettings cursor theme sync")

for _, b in ipairs(binds) do
  assert(not (type(b.d) == "table" and b.d.global), "Tiny binds no shell global shortcuts")
  assert(not (type(b.d) == "table" and tostring(b.d.exec):find("omarchy-dictation", 1, true)), "Tiny binds no dictation keys")
end
assert(not o.dictation_installed(), "Tiny has no dictation to bind keys to")
assert(not dictation_backend_loaded, "Tiny does not load the dictation backend's Hyprland integration")
LUA
pass "Tiny's Hyprland config disables shell shortcuts, dictation, animations, Xwayland, and startup hold"

# On a laptop, Tiny turns the display off after ten minutes without a key or a
# pointer move, unless a window inhibits idle or Stay Awake is on. Login asks
# omarchy-battery-present, so Hyprland's config never waits on a command, and
# a machine whose only battery is a wireless mouse's runs no timer.
mkdir -p "$test_tmp/power/BAT0" "$test_tmp/power/hidpp_battery_0"
echo 1 >"$test_tmp/power/BAT0/present"
echo Battery >"$test_tmp/power/BAT0/type"
echo 1 >"$test_tmp/power/hidpp_battery_0/present"
echo Battery >"$test_tmp/power/hidpp_battery_0/type"
echo Device >"$test_tmp/power/hidpp_battery_0/scope"
echo "root=/dev/mapper/root omarchy.tiny" >"$test_tmp/tiny-cmdline"
printf '#!/bin/bash\nexit 1\n' >"$mock_bin/omarchy-hibernation-encrypted"
chmod +x "$mock_bin/omarchy-hibernation-encrypted"
login_env() {
  env -i HOME="$test_tmp/home" OMARCHY_POWER_SUPPLY_PATH="$test_tmp/power" XDG_STATE_HOME="$test_tmp/state" XDG_RUNTIME_DIR="$test_tmp/run" \
    OMARCHY_TINY_CMDLINE="$1" OMARCHY_TINY_BATTERY="${2:-}" PATH="$mock_bin:$ROOT/bin:$PATH" LOG="$log" \
    bash -c 'source "$1"; echo "${OMARCHY_TINY:-}:${OMARCHY_TINY_BATTERY:-}"' _ "$ROOT/default/uwsm/default"
}
[[ $(login_env "$test_tmp/tiny-cmdline") == "1:1" ]] || fail "a Tiny login on a laptop is marked as having a battery"
[[ $(login_env "$test_tmp/cmdline") == ":" ]] || fail "a desktop login is neither Tiny nor marked as having a battery"
rm -rf "$test_tmp/power/BAT0"
[[ $(login_env "$test_tmp/tiny-cmdline" 1) == "1:" ]] || fail "a Tiny login whose only battery is a mouse's is not, even after one that was"
pass "a Tiny login says whether the machine has a battery of its own"

screen_off() {
  OMARCHY_TINY=1 OMARCHY_TINY_BATTERY=$1 OMARCHY_PATH="$ROOT" HOME="$test_tmp/home" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
local world = { cursor = { x = 0, y = 0 }, windows = {}, lit = true, dispatched = 0, handlers = {}, submap = "", submaps = {} }
local defining
hl = setmetatable({
  dsp = {
    dpms = function(opts) return { dpms = opts.action } end,
    submap = function(name) return { submap = name } end,
    no_op = function() return { no_op = true } end,
  },
  dispatch = function(d)
    if d.dpms == "disable" then world.dispatched, world.lit = world.dispatched + 1, false end
    if d.submap then world.submap = d.submap == "reset" and "" or d.submap end
  end,
  define_submap = function(name, reset, fn)
    world.submaps[name], defining = { reset = reset, binds = {} }, name
    fn()
    defining = nil
  end,
  bind = function(keys, d, opts)
    if defining then world.submaps[defining].binds[keys] = { d = d, opts = opts or {} } end
  end,
  get_current_submap = function() return world.submap end,
  on = function(event, fn) world.handlers[event] = fn end,
  timer = function(fn, opts) world.tick, world.timer = fn, opts end,
  get_cursor_pos = function() return { x = world.cursor.x, y = world.cursor.y } end,
  get_windows = function() return world.windows end,
  get_monitors = function() return { { dpms_status = world.lit } } end,
}, { __index = function() return function() return {} end end })
require("default.hypr.helpers")
require("default.hypr.tiny")

if not world.tick then
  print("no timer")
  return
end
assert(world.timer.type == "repeat" and world.timer.timeout == 60000, "the idle tick runs once a minute")

local screen_off = world.submaps["screen-off"]
assert(screen_off and screen_off.reset == "reset", "the screen-off submap resets after its bind")
local catchall = screen_off.binds.catchall
assert(catchall and catchall.d.no_op, "the screen-off submap swallows any key")
assert(catchall.opts.ignore_mods, "the screen-off submap swallows a key pressed with a modifier, or the modifier itself")
assert(catchall.opts.locked and catchall.opts.dont_inhibit, "the screen-off submap swallows the key under a lock screen too")

local function minutes(n) for _ = 1, n do world.tick() end end
-- In Hyprland's order: the Lua event, then the keybinds (the catchall, which
-- resets the submap), then key_press_enables_dpms lighting the display.
local function key()
  world.handlers["input.keyboard.key"]()
  local swallowed = world.submap == "screen-off"
  if swallowed then world.submap = "" end
  world.lit = true
  return swallowed
end

minutes(9)
assert(world.dispatched == 0, "the display stays on for nine idle minutes")
minutes(1)
assert(world.dispatched == 1, "the display turns off at ten idle minutes")
assert(world.submap == "screen-off", "turning the display off holds the key that wakes it")
minutes(20)
assert(world.dispatched == 1, "the display is turned off once, not every minute after")

assert(key(), "the key that wakes the display goes to no window")
assert(not key(), "the next key goes to the window")
minutes(5)
key()
minutes(10)
assert(world.dispatched == 1, "a key press starts at least ten minutes over")
minutes(1)
assert(world.dispatched == 2, "the display turns off again once ten whole minutes pass without a key")

-- The pointer wakes the display (mouse_move_enables_dpms) without a key.
world.lit, world.cursor.x = true, 5
assert(not key(), "a key after the pointer woke the display goes to the window")
minutes(9)
world.cursor.x = 10
minutes(10)
assert(world.dispatched == 2, "moving the pointer starts the ten minutes over")
minutes(1)
assert(world.dispatched == 3, "the display turns off ten whole minutes after the pointer stops")
world.lit, world.cursor.x = true, 15
minutes(1)
assert(world.submap == "", "a display woken by the pointer gives keys back by the next minute")

minutes(10)
assert(world.dispatched == 4)
world.lit = true
minutes(10)
assert(world.dispatched == 4, "a display lit again without input, such as a monitor plugged in, gets ten minutes")
minutes(1)
assert(world.dispatched == 5, "and then turns off again")

key()
world.windows = { { inhibiting_idle = true } }
minutes(30)
assert(world.dispatched == 5, "a window inhibiting idle keeps the display on")
world.windows = {}

local indicators = os.getenv("HOME") .. "/.local/state/omarchy/indicators"
os.execute("mkdir -p '" .. indicators .. "' && touch '" .. indicators .. "/stay-awake'")
minutes(30)
assert(world.dispatched == 5, "Stay Awake keeps the display on")
os.remove(indicators .. "/stay-awake")
minutes(10)
assert(world.dispatched == 6, "without Stay Awake the display turns off again")
print("timer")
LUA
}

[[ $(screen_off 1) == "timer" ]] || fail "Tiny on a laptop turns the display off after ten idle minutes"
pass "Tiny on a laptop turns the display off after ten idle minutes, held by input, idle inhibitors and Stay Awake"
[[ $(screen_off "") == "no timer" ]] || fail "Tiny without a battery runs no idle timer"
pass "Tiny without a battery of its own runs no idle timer"

# Tiny's background: the screen takes the top-left pixel, so that is the theme's
# background; the logo's top and bottom rows take the shutdown icon's first and
# last bands, and TINY the foreground.
PATH="$ROOT/bin:$PATH" python3 -I - "$ROOT/bin/omarchy-theme-set-tiny" "$ROOT/default/hypr/tiny.pam" <<'PY' || fail "Tiny's background draws the logo in the shutdown icon's bands on the theme"
import sys
from importlib.machinery import SourceFileLoader
from importlib.util import module_from_spec, spec_from_loader

loader = SourceFileLoader("tiny", sys.argv[1])
tiny = module_from_spec(spec_from_loader("tiny", loader))
loader.exec_module(tiny)

header, _, pixels = tiny.render(sys.argv[2], "#e68e0d", "#102030", "#c0c0c0").partition(b"ENDHDR\n")
fields = dict(line.split(None, 1) for line in header.decode().splitlines()[1:])
width, height = int(fields["WIDTH"]), int(fields["HEIGHT"])
assert fields["DEPTH"] == "3" and len(pixels) == width * height * 3
rows = [{pixels[(y * width + x) * 3:(y * width + x) * 3 + 3] for x in range(width)} for y in range(height)]

colors = tiny.subprocess.run(["omarchy-theme-logo-colors", "e68e0d"], capture_output=True, text=True).stdout.split()
first, last = bytes.fromhex(colors[0][1:]), bytes.fromhex(colors[-1][1:])
assert first != last and pixels[:3] == bytes.fromhex("102030")
logo = [y for y in range(height) if first in rows[y] or last in rows[y]]
assert first in rows[logo[0]] and last in rows[logo[-1]], (logo[0], logo[-1])
assert any(bytes.fromhex("c0c0c0") in row for row in rows[logo[-1] + 1:]), "TINY isn't in the foreground"
PY
pass "Tiny's background draws the logo in the shutdown icon's bands on the theme"

# Tiny runs no notification server, so a notification is dropped quietly
# instead of failing the command that sent it.
printf '#!/bin/bash\necho "busctl $*" >>"$LOG"\nexit 1\n' >"$mock_bin/busctl"
chmod +x "$mock_bin/busctl"
touch "$test_tmp/run/omarchy-tiny"
: >"$log"
LOG=$log XDG_RUNTIME_DIR=$test_tmp/run PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-notification-send" "Animations enabled" ||
  fail "a notification in Tiny succeeds"
! grep -q busctl "$log" || fail "a notification in Tiny calls no notification server"
pass "Tiny drops notifications quietly"

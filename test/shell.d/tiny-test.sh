#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin=$test_tmp/bin
log=$test_tmp/log
state=$test_tmp/state/omarchy
mkdir -p "$mock_bin" "$test_tmp/run"
for cmd in omarchy-system systemctl; do
  printf '#!/bin/bash\necho "%s $*" >>"$LOG"\n' "$cmd" >"$mock_bin/$cmd"
done
chmod +x "$mock_bin"/*
echo "root=/dev/mapper/root" >"$test_tmp/cmdline"

tiny() {
  LOG=$log XDG_STATE_HOME=$test_tmp/state XDG_RUNTIME_DIR=$test_tmp/run OMARCHY_TINY_CMDLINE=$test_tmp/cmdline \
    PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-system-reboot-tiny" "$@"
}

# Off, a login is the desktop.
: >"$log"
! tiny take || fail "take fails when Tiny is off"
[[ ! -e $test_tmp/run/omarchy-tiny ]] || fail "a desktop login isn't marked Tiny"
pass "a login is the desktop while Tiny is off"

# Turning it on reboots into it, and every login is then Tiny, with the
# services it keeps off checking this boot's marker.
: >"$log"
tiny
[[ -f $state/tiny ]] || fail "Tiny turns on"
grep -qx "omarchy-system reboot" "$log" || fail "Tiny reboots into itself"
tiny take || fail "take succeeds while Tiny is on"
for unit in app-@autostart omarchy-fcitx5 omarchy-sleep-lock; do
  grep -qx 'ConditionPathExists=!%t/omarchy-tiny' "$test_tmp/run/systemd/user/$unit.service.d/omarchy-tiny.conf" ||
    fail "Tiny keeps $unit off"
done
pass "Tiny lasts across logins and keeps autostarts and lock-on-sleep off"

# off from Tiny reboots into the desktop; from the desktop it doesn't.
: >"$log"
tiny off
[[ ! -e $state/tiny && ! -e $test_tmp/run/omarchy-tiny ]] || fail "off turns Tiny off"
grep -qx "omarchy-system reboot" "$log" || fail "off reboots out of Tiny"
: >"$log"
tiny off
! grep -q "reboot" "$log" || fail "off from the desktop doesn't reboot"
pass "off reboots out of Tiny, and only out of it"

# Agent takeover is Tiny and more, so Tiny's own off points at agent takeover's.
tiny >/dev/null
touch "$state/agent-takeover"
! tiny off 2>/dev/null || fail "off refuses while agent takeover is on"
[[ -f $state/tiny ]] || fail "a refused off leaves Tiny on"
[[ $(tiny status) == *"omarchy system reboot agent off"* ]] || fail "status points at agent takeover's off"
rm -f "$state/agent-takeover" "$state/tiny" "$test_tmp/run/omarchy-tiny"
pass "Tiny under agent takeover is turned off with agent takeover"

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
# shell shortcuts and user start-ups, and starts only Tiny's own commands.
require_command lua
OMARCHY_TINY=1 OMARCHY_PATH="$ROOT" HOME="$test_tmp/home" lua - <<'LUA'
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
assert(ran["omarchy-launch-terminal"], "Tiny launches a terminal")
assert(ran["omarchy-provision-next-boot"], "Tiny runs queued next-boot work")

local anim, xwayland, hold
for _, cfg in ipairs(configs) do
  if cfg.animations and cfg.animations.enabled ~= nil then anim = cfg.animations.enabled end
  if cfg.xwayland and cfg.xwayland.enabled ~= nil then xwayland = cfg.xwayland.enabled end
  if cfg.misc and cfg.misc.startup_hold_layer ~= nil then hold = cfg.misc.startup_hold_layer end
end
assert(anim == false, "Tiny disables animations after looknfeel")
assert(xwayland == false, "Tiny disables Xwayland")
assert(hold == "", "Tiny clears startup_hold_layer")

for _, b in ipairs(binds) do
  assert(not (type(b.d) == "table" and b.d.global), "Tiny binds no shell global shortcuts")
end
LUA
pass "Tiny's Hyprland config disables shell shortcuts, animations, Xwayland, and startup hold"

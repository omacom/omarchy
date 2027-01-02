#!/bin/bash

# The login screen runs its monitors as the desktop used last did. This takes
# them all the way there: from default/hypr/monitor-login.lua in a desktop,
# through omarchy-login-monitors, to default/splash/greeter.lua. Hyprland is a
# fake hl, and changing user is left out.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mkdir -p "$tmpdir"/{bin,alice/.local/state/omarchy,bob/.local/state/omarchy}
kept=.local/state/omarchy/login-monitors

cat >"$tmpdir/hl.lua" <<'LUA'
package.path = os.getenv("ROOT") .. "/?.lua;" .. package.path

monitors, handlers = {}, {}

hl = {
  get_monitors = function(options)
    local found = {}
    for _, monitor in ipairs(monitors) do
      if options and options.all or monitor.enabled ~= false and not monitor.is_mirror then
        found[#found + 1] = monitor
      end
    end
    return found
  end,
  on = function(name, handler) handlers[name] = handler end,
  config = function() end,
  get_config = function() end,
  monitor = function(rule)
    print(rule.output, rule.mode, rule.position, rule.scale, rule.transform)
  end,
}
require("default.hypr.helpers")

-- A monitor at a mode it lists, unless the fields say otherwise.
function plug(name, description, fields)
  local monitor = {
    name = name, description = description, width = 2560, height = 1440, refresh_rate = 59.951,
    x = 0, y = 0, scale = 1, transform = 0, hardware_details = { backend = "drm" }, enabled = true, is_mirror = false,
    available_modes = {
      { width = 2560, height = 1440, refresh_rate = 59.951 },
      { width = 2880, height = 1800, refresh_rate = 120 },
    },
  }
  for field, value in pairs(fields) do monitor[field] = value end
  monitors[#monitors + 1] = monitor
  return monitor
end
LUA

# desktop NAME TIME LUA: their desktop starts at TIME, with the monitors LUA plugs in.
desktop() {
  ROOT="$ROOT" HOME="$tmpdir/$1" XDG_STATE_HOME="$tmpdir/state" lua -e "dofile('$tmpdir/hl.lua') $3
    require('default.hypr.monitor-login')
    handlers['hyprland.start']()
    if rearrange then rearrange() handlers['monitor.layout_changed']() end"
  touch -d "@$2" "$tmpdir/$1/$kept"
}

cat >"$tmpdir/bin/omarchy-user-list" <<'SH'
#!/bin/bash
printf '%s\n' alice bob
SH
cat >"$tmpdir/bin/getent" <<SH
#!/bin/bash
for name in "\${@:2}"; do echo "\$name:x:$UID:$(id -g)::$tmpdir/\$name:/bin/bash"; done
SH
cat >"$tmpdir/bin/setpriv" <<'SH'
#!/bin/bash
while [[ $1 == --* ]]; do shift; done
exec "$@"
SH
chmod +x "$tmpdir"/bin/*
sed -e "s|^export PATH=.*|export PATH=$tmpdir/bin:/usr/bin|" -e 's/ && EUID == 0//' \
  -e "s|/var/lib/omarchy/login|$tmpdir/login|" "$ROOT/bin/omarchy-login-monitors" >"$tmpdir/login-monitors"
sed "s|/var/lib/omarchy/login|$tmpdir/login|" "$ROOT/default/splash/greeter.lua" >"$tmpdir/greeter.lua"

# The rules of a login screen that starts now: output, mode, position, scale
# and transform.
login_screen() {
  bash "$tmpdir/login-monitors" 2>/dev/null
  ROOT="$ROOT" lua -e "dofile('$tmpdir/hl.lua') dofile('$tmpdir/greeter.lua')"
}

assert_login_screen() {
  local description=$1 expected=$2 actual
  actual=$(login_screen)
  [[ $actual == "$expected" ]] || fail "$description" "expected:"$'\n'"$expected"$'\n'"got:"$'\n'"$actual"
  pass "$description"
}

assert_login_screen "before the first desktop, the login screen leaves the monitors to Hyprland" ""

laptop='plug("eDP-1", "BOE 0x0BC9", { width = 2880, height = 1800, refresh_rate = 120, scale = 1.6, x = 1440, y = 760 })'
upright='plug("DP-2", "Dell Inc. U2723QE 5KC0", { transform = 1 })'
television='plug("HDMI-A-1", "Sony TV", { x = 3240, scale = 2 })'
desktop alice 1000 "$laptop $upright $television"
assert_login_screen "the login screen runs each monitor as the desktop did" \
  "desc:Sony TV	2560x1440@59.951	3240x0	2.0	0
desc:BOE 0x0BC9	2880x1800@120.000	1440x760	1.6	0
desc:Dell Inc. U2723QE 5KC0	2560x1440@59.951	0x0	1.0	1"

# The place they had can be another monitor's by now.
desktop alice 2000 "$laptop $upright $television
  function rearrange() monitors[3].enabled = false table.remove(monitors, 2) monitors[1].x, monitors[1].y = 0, 0 end"
assert_login_screen "a monitor unplugged or turned off has its scale and rotation, and finds a new place" \
  "desc:Sony TV	2560x1440@59.951	auto	2.0	0
desc:BOE 0x0BC9	2880x1800@120.000	0x0	1.6	0
desc:Dell Inc. U2723QE 5KC0	2560x1440@59.951	auto	1.0	1"

# A later rule wins, and a name also fits a longer one it starts. The line from
# before its twin came would fit both.
printf '\t\t2.000000\t1\tdesc:Acer 24 B2\n' >"$tmpdir/alice/$kept"
desktop alice 3000 '
  plug("DP-1", "Acer 24 A1", { transform = 3 })
  plug("DP-2", "Acer 24", { x = 1440 })
  plug("DP-3", "Acer 24 B2", { enabled = false })
  plug("DP-4", "Acer 24 B2", { x = 4000, transform = 2 })
  plug("DP-5", "Modeline", { width = 2561, x = 6560, scale = 1.25 })
  plug("DP-6", "Magnified", { x = 8609, scale = 6 })
  plug("HDMI-A-1", "Projector", { is_mirror = true })
  plug("sunshine", "Remote", { hardware_details = { backend = "headless" } })'
assert_login_screen "monitors are told apart, and only what the login screen can show is taken over" \
  "desc:Acer 24	2560x1440@59.951	1440x0	1.0	0
desc:Modeline	preferred	auto	1.25	0
desc:Magnified	2560x1440@59.951	auto	auto	0
desc:Acer 24 A1	2560x1440@59.951	0x0	1.0	3
DP-4	2560x1440@59.951	4000x0	1.0	2"

desktop bob 4000 'plug("eDP-1", "BOE 0x0BC9", { scale = 2 })'
last="desc:BOE 0x0BC9	2560x1440@59.951	0x0	2.0	0"
assert_login_screen "with several people, the desktop used last counts" "$last"

desktop alice 7258118400 'plug("eDP-1", "BOE 0x0BC9", {})'
assert_login_screen "a clock that ran ahead doesn't make a desktop the last" "$last"

# Root reads files anyone here can write, and Hyprland shows an error over the
# login screen for a rule it can't take.
desktop bob 5000 'plug("eDP-1", "BOE 0x0BC9", { scale = 1.5 })'
{
  printf '%s\t%s\t%s\t%s\t%s\n' highres 0x0 1.000000 0 A "" left 1.000000 0 B "" "" 0.100000 0 C "" "" 2.000000 8 D
  printf '\t\t1.500000\t0\tE\033[2J\n\0\377\n'
} >"$tmpdir/alice/$kept"
touch -d @6000 "$tmpdir/alice/$kept"
assert_login_screen "a file without a monitor in it counts for nothing" \
  "desc:BOE 0x0BC9	2560x1440@59.951	0x0	1.5	0"

printf '\t\t1.250000\t0\tdesc:Good\n' >>"$tmpdir/alice/$kept"
touch -d @6000 "$tmpdir/alice/$kept"
good="desc:Good	preferred	auto	1.25	0"
assert_login_screen "only what is a monitor is taken from a file" "$good"

rm "$tmpdir/alice/$kept"
assert_login_screen "an older desktop doesn't count while the last one's home can't be read" "$good"

# Hyprland 0.56 leaves hardware_details and enabled nil. Keep real displays and
# skip nested and headless outputs.
desktop alice 7000 '
  local function plug056(name, description, fields)
    local monitor = plug(name, description, fields)
    monitor.hardware_details = nil
    monitor.enabled = nil
  end
  plug056("eDP-1", "BOE 0x0BC9", { transform = 1 })
  plug056("DP-1", "", { x = 1440, physical_width = 600, physical_height = 340 })
  plug056("WL-1", "Wayland Nested", {})
  plug056("X11-1", "X11 Nested", {})
  plug056("HEADLESS-2", "Virtual", {})
  plug056("sunshine", "", {})'
assert_login_screen "Hyprland 0.56 saves real displays without hardware_details or enabled and skips virtual ones" \
  "desc:BOE 0x0BC9	2560x1440@59.951	0x0	1.0	1
DP-1	2560x1440@59.951	1440x0	1.0	0"

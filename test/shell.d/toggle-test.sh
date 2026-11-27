#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=""

export PATH="$ROOT/bin:$PATH"

cleanup() {
  if [[ -n $TMPDIR && -d $TMPDIR ]]; then
    rm -rf "$TMPDIR"
  fi
}
trap cleanup EXIT

TMPDIR=$(mktemp -d)
test_home="$TMPDIR/home"
flag="$test_home/.local/state/omarchy/toggles/example"
bar_flag="$test_home/.local/state/omarchy/toggles/bar-off"

HOME="$test_home" omarchy-toggle example on
[[ -f $flag ]] || fail "generic toggle enables explicit on state"
pass "generic toggle enables explicit on state"

HOME="$test_home" omarchy-toggle example on
[[ -f $flag ]] || fail "generic toggle on is idempotent"
pass "generic toggle on is idempotent"

HOME="$test_home" omarchy-toggle example off
[[ ! -f $flag ]] || fail "generic toggle disables explicit off state"
pass "generic toggle disables explicit off state"

HOME="$test_home" omarchy-toggle example
[[ -f $flag ]] || fail "generic toggle flips disabled state on"
pass "generic toggle flips disabled state on"

HOME="$test_home" omarchy-toggle example toggle
[[ ! -f $flag ]] || fail "generic toggle flips enabled state off"
pass "generic toggle flips enabled state off"

HOME="$test_home" omarchy-toggle-bar on
[[ -f $bar_flag ]] || fail "bar on enables bar-off toggle"
pass "bar on enables bar-off toggle"

HOME="$test_home" omarchy-toggle-bar on
[[ -f $bar_flag ]] || fail "bar on is idempotent"
pass "bar on is idempotent"

HOME="$test_home" omarchy-toggle-bar off
[[ ! -f $bar_flag ]] || fail "bar off disables bar-off toggle"
pass "bar off disables bar-off toggle"

# The gaps half of full screen copies a flag file in and reloads Hyprland, so
# give it this checkout to copy from and a hyprctl that answers without a
# compositor.
export OMARCHY_PATH="$ROOT"
stub_bin="$TMPDIR/bin"
mkdir -p "$stub_bin"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/hyprctl"
chmod +x "$stub_bin/hyprctl"
export PATH="$stub_bin:$PATH"

gaps_flag="$test_home/.local/state/omarchy/toggles/hypr/window-no-gaps.lua"

# Names that ship as Hyprland toggles go to the sourced directory, not an inert flat flag.
rounded_flag="$test_home/.local/state/omarchy/toggles/hypr/corners-rounded.lua"
HOME="$test_home" omarchy-toggle corners-rounded on >/dev/null
[[ -f $rounded_flag && ! -e $test_home/.local/state/omarchy/toggles/corners-rounded ]] || fail "generic toggle routes a Hyprland toggle name to the sourced directory"
HOME="$test_home" omarchy-toggle corners-rounded off >/dev/null
[[ ! -f $rounded_flag ]] || fail "generic toggle turns a Hyprland toggle name off"
pass "generic toggle routes Hyprland toggle names through omarchy-hyprland-toggle"

HOME="$test_home" omarchy-toggle-fullscreen-desktop
[[ -f $bar_flag && -f $gaps_flag ]] || fail "fullscreen toggle hides the bar and the gaps together"
pass "fullscreen toggle hides the bar and the gaps together"

HOME="$test_home" omarchy-toggle-fullscreen-desktop
[[ ! -f $bar_flag && ! -f $gaps_flag ]] || fail "fullscreen toggle restores the bar and the gaps together"
pass "fullscreen toggle restores the bar and the gaps together"

HOME="$test_home" omarchy-toggle-bar on
HOME="$test_home" omarchy-toggle-fullscreen-desktop
[[ -f $bar_flag && -f $gaps_flag ]] || fail "fullscreen toggle pulls a half-hidden desktop into full screen"
pass "fullscreen toggle pulls a half-hidden desktop into full screen"

HOME="$test_home" omarchy-toggle-fullscreen-desktop off
[[ ! -f $bar_flag && ! -f $gaps_flag ]] || fail "fullscreen off leaves full screen"
pass "fullscreen off leaves full screen"

HOME="$test_home" omarchy-toggle-fullscreen-desktop on
[[ -f $bar_flag && -f $gaps_flag ]] || fail "fullscreen on enters full screen"
pass "fullscreen on enters full screen"

# Hyprland must reload for the gaps before the bar's flag changes: a reload in
# the middle of the resize the bar starts leaves windows drawn at a stale size.
reload_log="$TMPDIR/reload-log"
printf '#!/bin/bash\n[[ -f %q ]] && echo bar-off >>%q || echo bar-on >>%q\n' "$bar_flag" "$reload_log" "$reload_log" >"$stub_bin/hyprctl"
HOME="$test_home" omarchy-toggle-fullscreen-desktop off
HOME="$test_home" omarchy-toggle-fullscreen-desktop on
[[ $(cat "$reload_log") == $'bar-off\nbar-on' ]] || fail "fullscreen reloads Hyprland before the bar moves"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/hyprctl"
pass "fullscreen reloads Hyprland before the bar moves"

# A missing gaps flag still fails the toggle, though the bar moves after it.
rm -f "$bar_flag" "$gaps_flag"
if HOME="$test_home" OMARCHY_PATH="$TMPDIR/no-omarchy" omarchy-toggle-fullscreen-desktop on 2>/dev/null; then
  fail "fullscreen on fails when the gaps flag is missing"
fi
[[ -f $bar_flag && ! -f $gaps_flag ]] || fail "fullscreen on still hides the bar when the gaps flag is missing"
pass "fullscreen on fails when the gaps flag is missing"

# The flag records animations being off, so on and off are the other way round.
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/omarchy-notification-send"
chmod +x "$stub_bin/omarchy-notification-send"
animations_flag="$test_home/.local/state/omarchy/toggles/hypr/no-animations.lua"

HOME="$test_home" omarchy-toggle-animations off
[[ -f $animations_flag ]] || fail "animations off places the no-animations flag"
HOME="$test_home" omarchy-toggle-animations on
[[ ! -f $animations_flag ]] || fail "animations on removes the no-animations flag"
HOME="$test_home" omarchy-toggle-animations
[[ -f $animations_flag ]] || fail "toggling animations flips the flag"
pass "animations toggle turns the no-animations flag the right way round"

# A session that renders on the CPU has animations off without the flag;
# turning them on there is remembered, and turning them off forgets it.
cpu_runtime="$TMPDIR/run"
mkdir -p "$cpu_runtime/hypr/cpu"
touch "$cpu_runtime/hypr/cpu/omarchy-software-rendering"
without_gpu="$test_home/.local/state/omarchy/toggles/animations-without-gpu"
cpu_session() {
  HOME="$test_home" XDG_RUNTIME_DIR="$cpu_runtime" HYPRLAND_INSTANCE_SIGNATURE=cpu "$@"
}
rm -f "$animations_flag"
cpu_session omarchy-hyprland-animations-off || fail "a CPU session counts animations as off without the flag"
cpu_session omarchy-toggle-animations
[[ -f $without_gpu && ! -f $animations_flag ]] || fail "turning animations on in a CPU session is remembered"
! cpu_session omarchy-hyprland-animations-off || fail "animations turned on in a CPU session count as on"
cpu_session omarchy-toggle-animations
[[ ! -f $without_gpu && -f $animations_flag ]] || fail "turning animations off again forgets the choice"
rm -f "$animations_flag"
printf '#!/bin/bash\necho %s\n' "'{\"bool\": true}'" >"$stub_bin/hyprctl"
! cpu_session omarchy-hyprland-animations-off || fail "animations the user's looknfeel.lua kept on in a CPU session count as on"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/hyprctl"
pass "the animations toggle works in a session that renders on the CPU"

# A VM install starts without animations; other machines keep them.
for virt in vm none; do
  rm -rf "$test_home/.local/state/omarchy/toggles/hypr"
  printf '#!/bin/bash\n[[ %s == vm ]]\n' "$virt" >"$stub_bin/omarchy-hw-vm"
  chmod +x "$stub_bin/omarchy-hw-vm"
  HOME="$test_home" OMARCHY_PATH="$ROOT" bash "$ROOT/install/user/hardware/vm-no-animations.sh" >/dev/null
  if [[ $virt == "vm" ]]; then
    [[ -f $animations_flag ]] || fail "a VM install turns animations off"
    [[ -f ${animations_flag%/*}/window-opaque.lua ]] || fail "a VM install starts with opaque windows"
  else
    [[ ! -f $animations_flag ]] || fail "a machine that is not a VM keeps its animations"
    [[ ! -f ${animations_flag%/*}/window-opaque.lua ]] || fail "a machine that is not a VM keeps transparent windows"
  fi
done
pass "a VM install starts without animations and with opaque windows"

# A shipped Hyprland toggle name routes to the hypr/ flag directory the config
# sources, not to an inert flat flag beside it.
corners_flag="$test_home/.local/state/omarchy/toggles/hypr/corners-rounded.lua"
flat_corners="$test_home/.local/state/omarchy/toggles/corners-rounded"

HOME="$test_home" omarchy-toggle corners-rounded
[[ -f $corners_flag && ! -f $flat_corners ]] || fail "a shipped toggle name lands in the hypr flag directory"
HOME="$test_home" omarchy-toggle corners-rounded
[[ ! -f $corners_flag ]] || fail "a shipped toggle name flips off again"
HOME="$test_home" omarchy-toggle corners-rounded on
[[ -f $corners_flag ]] || fail "a shipped toggle name accepts an explicit on"
HOME="$test_home" omarchy-toggle-enabled corners-rounded || fail "toggle-enabled sees an enabled shipped toggle"
HOME="$test_home" omarchy-toggle corners-rounded off
[[ ! -f $corners_flag ]] || fail "a shipped toggle name accepts an explicit off"
! HOME="$test_home" omarchy-toggle-enabled corners-rounded || fail "toggle-enabled sees a disabled shipped toggle"
pass "a shipped toggle name routes to the hypr flag directory"

# The shipped placeholder is not a Hyprland toggle; a plain flag named flags stays independent.
placeholder="$test_home/.local/state/omarchy/toggles/hypr/flags.lua"
cp "$ROOT/default/hypr/toggles/flags.lua" "$placeholder"
! HOME="$test_home" omarchy-toggle-enabled flags || fail "the Hyprland placeholder does not enable the plain flags flag"
HOME="$test_home" omarchy-toggle flags on
[[ -f $test_home/.local/state/omarchy/toggles/flags && -f $placeholder ]] || fail "flags on creates a plain flag without changing the placeholder"
HOME="$test_home" omarchy-toggle flags off
[[ ! -f $test_home/.local/state/omarchy/toggles/flags && -f $placeholder ]] || fail "flags off preserves the Hyprland placeholder"
pass "the Hyprland placeholder stays separate from plain flags"

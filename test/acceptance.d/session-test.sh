#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The compositor reports at least one monitor
monitors=$(hyprctl -j monitors | jq 'length')
(( monitors >= 1 )) || fail "compositor reports a monitor"
pass "compositor reports a monitor"

# The Omarchy shell is running and responsive
wait_until "omarchy-shell responds to ping" 60 omarchy-shell shell ping

# Core shell plugins are loaded
plugins=$(omarchy-shell shell listPlugins)
for plugin in \
  omarchy.audio omarchy.background omarchy.bar omarchy.bluetooth \
  omarchy.clipboard omarchy.emojis omarchy.menu \
  omarchy.monitor omarchy.network omarchy.notifications omarchy.power \
  omarchy.reminders omarchy.weather; do
  [[ $plugins == *"$plugin"* ]] || fail "shell plugin is loaded: $plugin" "loaded plugins: $plugins"
  pass "shell plugin is loaded: $plugin"
done

# The bar and background are actually on screen
wait_until "bar layer is on screen" 30 layer_fully_on_screen "omarchy-bar"
wait_until "background layer is on screen" 30 layer_on_screen "omarchy-background"

# Hiding parks the bar off-screen without unmapping its layer surface, and
# revealing brings that same surface back on-screen.
original_autohide=$(omarchy-bar autohide)
original_position=$(omarchy-bar position)
restore_bar_visibility() {
  omarchy-toggle-bar off >/dev/null 2>&1 || true
  omarchy-bar autohide "$original_autohide" >/dev/null 2>&1 || true
  omarchy-bar position "$original_position" >/dev/null 2>&1 || true
}
trap restore_bar_visibility EXIT

omarchy-toggle-bar on
wait_until "hidden bar layer stays mapped" 15 layer_present "omarchy-bar"
wait_until "hidden bar layer parks off screen" 15 layer_bar_parked "omarchy-bar"
screenshot "success-bar-hidden"

omarchy-toggle-bar off
wait_until "revealed bar layer returns on screen" 15 layer_fully_on_screen "omarchy-bar"
screenshot "success-bar-revealed"

# Auto-hide keeps the mapped surface parked, reveals it at the screen edge,
# and tucks it again after the pointer leaves. Capture both visual states in
# the disposable VM so the animation is reviewed without touching a live user
# session.
omarchy-bar autohide on
wait_until "auto-hidden bar layer parks off screen" 15 layer_bar_parked "omarchy-bar"
screenshot "success-bar-autohide-tucked"

monitor=$(hyprctl -j monitors | jq '.[0]')
monitor_x=$(jq -r '.x' <<<"$monitor")
monitor_y=$(jq -r '.y' <<<"$monitor")
monitor_width=$(jq -r '(.width / .scale) | floor' <<<"$monitor")
monitor_height=$(jq -r '(.height / .scale) | floor' <<<"$monitor")
bar_position=$(omarchy-bar position)
if [[ $bar_position == "left" ]]; then
  cursor_x=$((monitor_x + 1))
  cursor_y=$((monitor_y + monitor_height / 2))
elif [[ $bar_position == "right" ]]; then
  cursor_x=$((monitor_x + monitor_width - 1))
  cursor_y=$((monitor_y + monitor_height / 2))
elif [[ $bar_position == "bottom" ]]; then
  cursor_x=$((monitor_x + monitor_width / 2))
  cursor_y=$((monitor_y + monitor_height - 1))
else
  cursor_x=$((monitor_x + monitor_width / 2))
  cursor_y=$((monitor_y + 1))
fi
hyprctl eval "hl.dispatch(hl.dsp.cursor.move({ x = $cursor_x, y = $cursor_y }))" >/dev/null
wait_until "auto-hidden bar reveals at the screen edge" 15 layer_fully_on_screen "omarchy-bar"
screenshot "success-bar-autohide-revealed"

hyprctl eval "hl.dispatch(hl.dsp.cursor.move({ x = $((monitor_x + monitor_width / 2)), y = $((monitor_y + monitor_height / 2)) }))" >/dev/null
wait_until "auto-hidden bar tucks after the pointer leaves" 15 layer_bar_parked "omarchy-bar"
omarchy-bar autohide off
wait_until "always-on bar returns after auto-hide" 15 layer_fully_on_screen "omarchy-bar"
trap - EXIT
restore_bar_visibility

# Audio stack is up
wait_until "pipewire is running" 30 wpctl status

# Root filesystem is btrfs as installed
[[ $(findmnt -no FSTYPE /) == "btrfs" ]] || fail "root filesystem is btrfs"
pass "root filesystem is btrfs"

# Omarchy reports its version
omarchy-version >/dev/null || fail "omarchy-version works"
pass "omarchy-version works"

# No failed units, system or user. OMARCHY_ACCEPTANCE_IGNORE_UNITS can hold a
# regex of units to overlook (useful on dev machines; a fresh VM should be clean).
failed_units() {
  systemctl "$@" --failed --no-legend --plain | awk '{print $1}' |
    grep -Ev "${OMARCHY_ACCEPTANCE_IGNORE_UNITS:-^$}" || true
}

failed_system=$(failed_units --system)
if [[ -n $failed_system ]]; then
  fail "no failed system units" "failed units: $failed_system"
fi
pass "no failed system units"

failed_user=$(failed_units --user)
if [[ -n $failed_user ]]; then
  fail "no failed user units" "failed units: $failed_user"
fi
pass "no failed user units"

screenshot "success-desktop"

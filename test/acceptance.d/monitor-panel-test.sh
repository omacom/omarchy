#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The display panel's layout map from the keyboard alone: a temporary second
# monitor gives it something to arrange, then the hint shows, ctrl+j/k/l place
# the shown display below, above and right of the other, and r opens the
# rotate menu.
original_monitors=$(hyprctl -j monitors)
primary=$(jq -r 'map(select(.focused))[0].name // .[0].name' <<<"$original_monitors")
other_physical=$(jq -r --arg primary "$primary" '
  [.[] | select(.name != $primary and .hardwareDetails.backend == "drm" and .width > 0 and .height > 0)][0].name // ""
' <<<"$original_monitors")
primary_position=$(jq -r --arg name "$primary" '.[] | select(.name == $name) | "\(.x)x\(.y)"' <<<"$original_monitors")
primary_degrees=$(jq -r --arg name "$primary" '.[] | select(.name == $name) | (.transform // 0) % 4 * 90' <<<"$original_monitors")
virtual_monitor=""
restore_primary=false
restore_layout=false

# The layout and rotate commands save what they set for the next config load,
# so put the saved settings back too, not just the live arrangement.
settings="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/monitors/settings"
settings_backup=""
if [[ -f $settings ]]; then
  settings_backup=$(mktemp)
  cp "$settings" "$settings_backup"
fi

cleanup() {
  omarchy-shell shell hide omarchy.monitor >/dev/null 2>&1 || true
  if [[ $restore_primary == "true" ]]; then
    omarchy-hyprland-monitor-power on "$primary" >/dev/null 2>&1 || true
  fi
  if [[ -n $virtual_monitor ]]; then
    hyprctl output remove "$virtual_monitor" >/dev/null 2>&1 || true
  fi
  if [[ $restore_layout == "true" ]]; then
    omarchy-hyprland-monitor-rotate --monitor "$primary" "$primary_degrees" >/dev/null 2>&1 || true
    hyprctl eval "hl.monitor({ output = \"$primary\", position = \"$primary_position\" })" >/dev/null 2>&1 || true
  fi
  # Last, since the rotate above saves settings of its own.
  if [[ -n $settings_backup ]]; then
    cp "$settings_backup" "$settings"
    rm -f "$settings_backup"
  else
    rm -f "$settings"
  fi
  hyprctl dispatch "hl.dsp.focus({ monitor = \"$primary\" })" >/dev/null 2>&1 || true
}
trap cleanup EXIT

find_virtual_monitor() {
  virtual_monitor=$(hyprctl -j monitors | jq -r --argjson previous "$original_monitors" '[.[].name | select(. as $name | $previous | map(.name) | index($name) == null)][0] // empty')
  [[ -n $virtual_monitor ]]
}

# Logical rectangles, as the layout map draws them.
primary_is() {
  hyprctl -j monitors | jq -e --arg p "$primary" --arg v "$virtual_monitor" --arg side "$1" '
    def rect: {x, y,
      w: (if (.transform % 2) == 1 then .height else .width end) / .scale,
      h: (if (.transform % 2) == 1 then .width else .height end) / .scale};
    (map(select(.name == $p))[0] | rect) as $a
    | (map(select(.name == $v))[0] | rect) as $b
    | if $side == "below" then $a.y >= $b.y + $b.h
      elif $side == "right" then $a.x >= $b.x + $b.w
      else $a.y + $a.h <= $b.y end'
}

primary_turned() {
  hyprctl -j monitors | jq -e --arg p "$primary" --argjson turn "${1:-1}" \
    'any(.[]; .name == $p and .transform == $turn)'
}

primary_disabled() {
  hyprctl -j monitors all | jq -e --arg p "$primary" 'any(.[]; .name == $p and .disabled == true)'
}

primary_settings() {
  hyprctl -j monitors | jq -c --arg p "$primary" '.[] | select(.name == $p) | {width,height,refreshRate,scale,transform,x,y}'
}

primary_restored() {
  [[ $(primary_settings) == "$before_disable" ]]
}

output_contains() {
  local output=$1 text=$2
  timeout 5 grim -o "$output" -s 2 - 2>/dev/null |
    timeout 5 tesseract stdin stdout --psm 11 2>/dev/null |
    grep -Fi -- "$text" >/dev/null
}

focus_picker() {
  for _ in {1..10}; do wtype k; done
}

panel_on_output() {
  hyprctl -j layers | jq -e --arg output "$1" 'any(.[$output] | .. | objects; .namespace? == "omarchy-keyboard-panel")'
}

off_display_index() {
  omarchy-shell omarchy.monitor state | jq -er --arg name "$primary" '
    select(any(.displays[]; .name == $name and .physical and (.enabled | not)))
    | [.displays[] | select(if .enabled then .width > 0 else .physical end) | .name] | index($name)
  '
}

# The power round trip uses two DRM outputs. Run it before adding the headless
# output used for the last-display guard and layout keyboard tests.
if [[ -n $other_physical ]]; then
  omarchy-shell shell summon omarchy.monitor >/dev/null
  wait_until "display panel opens on the focused output" 15 panel_on_output "$primary"
  wait_until "the display panel is ready for input" 15 output_contains "$primary" "Layout"
  before_disable=$(primary_settings)
  restore_primary=true
  focus_picker
  wtype j
  screenshot "success-monitor-panel-01-enabled-switch"
  wtype -k Return
  wait_until "turning off the switch removes the display from the layout" 20 primary_disabled
  wait_until "disabling the host closes the panel" 15 layer_absent "omarchy-keyboard-panel"
  hyprctl dispatch "hl.dsp.focus({ monitor = \"$other_physical\" })" >/dev/null
  omarchy-shell shell summon omarchy.monitor >/dev/null
  wait_until "display panel reopens on the remaining output" 15 panel_on_output "$other_physical"
  wait_until "the remaining display panel sees the disabled connector" 15 off_display_index
  focus_picker
  pick_index=$(off_display_index)
  for _ in {1..10}; do wtype h; done
  for (( step = 0; step < pick_index; step++ )); do wtype l; done
  wait_until "the picker can select an off display" 15 output_contains "$other_physical" "Off"
  if output_contains "$other_physical" "Text size"; then
    fail "the off display view hides text size"
  fi
  wtype j
  screenshot "success-monitor-panel-02-off-display-switch"
  wtype -k Return
  wait_until "enabling a display from the picker restores its mode and layout" 20 primary_restored
  wait_until "text size returns for the enabled display" 15 output_contains "$other_physical" "Text size"
  screenshot "success-monitor-panel-03-restored"
  restore_primary=false
  exit 0
fi

hyprctl output create headless >/dev/null
wait_until "temporary second monitor appears" 15 find_virtual_monitor
restore_layout=true
hyprctl eval "hl.monitor({ output = \"$virtual_monitor\", mode = \"1920x1080@60\", position = \"auto\", scale = 1 })" >/dev/null
hyprctl dispatch "hl.dsp.focus({ monitor = \"$primary\" })" >/dev/null

omarchy-shell shell summon omarchy.monitor >/dev/null
wait_until "display panel opens" 15 layer_present "omarchy-keyboard-panel"
sleep 1

# j stops at the last row, the layout map, however many rows sit above it.
for _ in 1 2 3 4 5 6 7 8 9 10; do
  wtype j
  sleep 0.15
done
wait_until "the layout map shows its keys" 15 output_contains "$primary" "to arrange"
screenshot "success-monitor-panel-01-layout-hint"
pass "the layout map shows its keys when the keyboard reaches it"

wtype -M ctrl j -m ctrl
wait_until "ctrl+j places the shown display below the other" 15 primary_is below
screenshot "success-monitor-panel-02-below"
pass "ctrl+j places the shown display below the other"

wtype -M ctrl k -m ctrl
wait_until "ctrl+k places the shown display above the other" 15 primary_is above
screenshot "success-monitor-panel-03-above"
pass "ctrl+k places the shown display above the other"

wtype -M ctrl l -m ctrl
wait_until "ctrl+l places the shown display right of the other" 15 primary_is right
screenshot "success-monitor-panel-03b-right"
pass "ctrl+l places the shown display right of the other"

wtype r
wait_until "r opens the rotate menu" 15 output_contains "$primary" "Normal"
screenshot "success-monitor-panel-04-rotate-menu"
wtype j
sleep 0.3
wtype -k Return
wait_until "j and Enter in the rotate menu turn the display" 20 primary_turned
screenshot "success-monitor-panel-05-rotated"
wtype r
wait_until "the rotated display's menu opens" 15 output_contains "$primary" "Normal"
wtype j
wtype -k Return
wait_until "the rotate menu starts on the current rotation" 20 primary_turned 2

# Both the compositor and the switch must reject the action beside a headless output.
hyprctl eval "
  local test_hl = { get_monitors = hl.get_monitors, monitor = function() error('Unexpected monitor rule') end }
  local scope = setmetatable({ hl = test_hl }, { __index = _ENV })
  local disable = assert(loadfile(os.getenv('OMARCHY_PATH') .. '/default/hypr/monitor-power.lua', 't', scope))()
  assert(not disable(\"$primary\"), 'A headless output cannot stand in for the last physical display')
" >/dev/null || fail "the compositor guard protects the last physical display"

focus_picker
wtype j
screenshot "success-monitor-panel-06-last-display-switch"
wtype -k Return
primary_turned 2 || fail "keyboard activation leaves the last physical display enabled"
printf 'ok - display power round trip # SKIP requires two DRM outputs\n'

wtype -k Escape
wait_until "Escape closes the display panel" 15 layer_absent "omarchy-keyboard-panel"
pass "the display panel's layout and rotation are reachable from the keyboard"

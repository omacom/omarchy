#!/bin/bash

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  echo "source test/acceptance.d/base-test.sh from an acceptance test; do not run it directly" >&2
  exit 1
fi

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
ARTIFACTS="${OMARCHY_ACCEPTANCE_DIR:-/tmp/omarchy-acceptance}"

mkdir -p "$ARTIFACTS"

pass() {
  printf 'ok - %s\n' "$1"
}

fail() {
  local description="$1"
  local detail="${2:-}"
  local step=${description,,}

  step=${step// /-}
  step=${step//[^a-z0-9-]/}

  [[ -n $detail ]] && printf '%s\n' "$detail" >&2
  screenshot "failure-$step"
  printf 'not ok - %s\n' "$description" >&2
  exit 1
}

screenshot() {
  timeout 10 grim "$ARTIFACTS/$1.png" 2>/dev/null || true
}

_screen_ocr_matches() {
  local text="$1" deadline="$2" scale="$3"
  shift 3

  local remaining=$((deadline - SECONDS))
  if ((remaining <= 0)); then
    return 1
  fi
  if ((remaining > 5)); then
    remaining=5
  fi

  timeout "$remaining" grim -s "$scale" - 2>/dev/null |
    timeout "$remaining" tesseract stdin stdout --psm 11 "$@" 2>/dev/null |
    grep -Fi -- "$text" >/dev/null
}

screen_contains() {
  local text="$1"
  local deadline=${OMARCHY_ACCEPTANCE_WAIT_DEADLINE:-$((SECONDS + 10))}

  # Capture at 2x scale first: tesseract routinely drops small caption text at
  # native resolution (the weather panel's detail labels, for one). Fall back
  # to 1x (for upscaled toasts) and 2x Sauvola local thresholding (for dim
  # placeholder text over bright wallpapers).
  _screen_ocr_matches "$text" "$deadline" 2 ||
    _screen_ocr_matches "$text" "$deadline" 1 ||
    _screen_ocr_matches "$text" "$deadline" 2 -c thresholding_method=2
}

# Poll a command until it succeeds; screenshot and fail on timeout.
wait_until() {
  local description="$1" timeout="$2"
  shift 2

  local deadline=$((SECONDS + timeout))
  local OMARCHY_ACCEPTANCE_WAIT_DEADLINE=$deadline

  until "$@" >/dev/null 2>&1; do
    if ((SECONDS >= deadline)); then
      fail "$description" "timed out after ${timeout}s waiting for: $*"
    fi
    sleep 1
  done

  pass "$description"
}

window_present() {
  hyprctl -j clients | jq -e --arg class "$1" '[.[] | select(.class | test($class))] | length > 0'
}

window_absent() {
  ! window_present "$1"
}

layer_present() {
  hyprctl -j layers | jq -e --arg ns "$1" '[.. | objects | select(.namespace? == $ns)] | length > 0'
}

layer_absent() {
  ! layer_present "$1"
}

# Fullscreen overlays map on the overlay layer and unmap when closed.
layer_on_overlay() {
  hyprctl -j layers | jq -e --arg ns "$1" '[.[].levels["3"][]? | select(.namespace == $ns)] | length > 0'
}

# A layer can be mapped but parked off the monitor: the bar hides that way so
# revealing it does not have to rebuild the surface. Assert on geometry when
# what matters is that the user can actually see it. Layer boxes are local to
# their monitor and in logical coordinates, so compare them with local bounds
# derived from the monitor's scaled pixel size.
layer_on_screen() {
  local monitors
  monitors=$(hyprctl -j monitors) || return 1

  hyprctl -j layers | jq -e --arg ns "$1" --argjson monitors "$monitors" '
    to_entries[]
    | .key as $name
    | .value as $levels
    | ($monitors[] | select(.name == $name)) as $m
    | (if ($m.transform // 0) % 2 == 1 then $m.height else $m.width end) / $m.scale | round as $width
    | (if ($m.transform // 0) % 2 == 1 then $m.width else $m.height end) / $m.scale | round as $height
    | [$levels | .. | objects | select(.namespace? == $ns)][]
    | select(
        .x + .w > 0 and .x < $width and
        .y + .h > 0 and .y < $height
      )
  ' >/dev/null
}

# The bar reveals by moving its full layer surface back over the monitor. A
# positive overlap alone also matches the two-pixel edge left while it is
# tucked, so bar visibility checks need to cover nearly the full surface.
layer_fully_on_screen() {
  local monitors
  monitors=$(hyprctl -j monitors) || return 1

  hyprctl -j layers | jq -e --arg ns "$1" --argjson monitors "$monitors" '
    to_entries[]
    | .key as $name
    | .value as $levels
    | ($monitors[] | select(.name == $name)) as $m
    | (if ($m.transform // 0) % 2 == 1 then $m.height else $m.width end) / $m.scale | round as $width
    | (if ($m.transform // 0) % 2 == 1 then $m.width else $m.height end) / $m.scale | round as $height
    | [$levels | .. | objects | select(.namespace? == $ns)][] as $box
    | [
        ([0, ([($box.x + $box.w), $width] | min) - ([$box.x, 0] | max)] | max),
        ([0, ([($box.y + $box.h), $height] | min) - ([$box.y, 0] | max)] | max)
      ] as $overlap
    | select($overlap[0] >= ($box.w - 2) and $overlap[1] >= ($box.h - 2))
  ' >/dev/null
}

layer_off_screen() {
  ! layer_on_screen "$1"
}

layer_bar_parked() {
  local monitors
  monitors=$(hyprctl -j monitors) || return 1

  hyprctl -j layers | jq -e --arg ns "$1" --argjson monitors "$monitors" '
    to_entries[]
    | .key as $name
    | .value as $levels
    | ($monitors[] | select(.name == $name)) as $m
    | (if ($m.transform // 0) % 2 == 1 then $m.height else $m.width end) / $m.scale | round as $width
    | (if ($m.transform // 0) % 2 == 1 then $m.width else $m.height end) / $m.scale | round as $height
    | [$levels | .. | objects | select(.namespace? == $ns)][]
    | [
        ([0, ([.x + .w, $width] | min) - ([.x, 0] | max)] | max),
        ([0, ([.y + .h, $height] | min) - ([.y, 0] | max)] | max)
      ] as $overlap
    | select($overlap[0] <= 2 or $overlap[1] <= 2)
  ' >/dev/null
}

# Close every window matching a class regex, by address so multi-window apps
# are fully closed. Tries the quattro Lua dispatcher first, then classic.
close_windows() {
  local class="$1"
  local addr

  while read -r addr; do
    hyprctl dispatch "hl.dsp.window.close({ window = \"address:$addr\" })" >/dev/null 2>&1 ||
      hyprctl dispatch closewindow "address:$addr" >/dev/null 2>&1 || true
  done < <(hyprctl -j clients | jq -r --arg class "$class" '.[] | select(.class | test($class)) | .address')
}

launch_app() {
  setsid -f bash -c "$1" >/dev/null 2>&1
}

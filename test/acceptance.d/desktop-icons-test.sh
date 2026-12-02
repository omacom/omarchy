#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

monitor=$(hyprctl -j monitors | jq -r '.[] | select(.focused).name')
original=$(hyprctl -j activeworkspace | jq -r '.id')
visibility=$(omarchy-desktop-icons visibility)
# Exercise otherwise unused workspaces without changing the saved layout of any workspace.
first=$(hyprctl -j workspaces | jq '([.[].id] | max) + 2')
second=$((first + 1))

focus_workspace() {
  hyprctl dispatch "hl.dsp.focus({ workspace = \"$1\" })" >/dev/null
}

set_layout() {
  hyprctl eval "o.workspace_mode({ workspace = \"$1\", mode = \"$2\" })" >/dev/null
}

icon_layer_is() {
  hyprctl -j layers | jq -e --arg output "$monitor" --argjson expected "$1" '
    any(.[$output] | .. | objects; .namespace? == "omarchy-desktop-icons") == $expected'
}

cleanup() {
  focus_workspace "$original" || true
  hyprctl reload >/dev/null || true
  omarchy-desktop-icons visibility "$visibility" >/dev/null || true
}
trap cleanup EXIT

omarchy-desktop-icons visibility floating >/dev/null
focus_workspace "$first"
set_layout "$first" floating
wait_until "floating workspace shows desktop icons" 8 icon_layer_is true
set_layout "$first" dwindle
wait_until "tiling workspace clears desktop icons" 8 icon_layer_is false
set_layout "$first" floating
wait_until "switching back restores desktop icons" 8 icon_layer_is true

focus_workspace "$second"
set_layout "$second" scrolling
wait_until "scrolling workspace clears desktop icons" 8 icon_layer_is false
focus_workspace "$first"
wait_until "returning to a floating workspace restores its desktop" 8 icon_layer_is true
omarchy-desktop-icons visibility off >/dev/null
wait_until "the desktop preference can hide icons in floating mode" 8 icon_layer_is false

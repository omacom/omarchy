#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

detector="$ROOT/bin/omarchy-hw-tablet-mode"
keyboard="$ROOT/bin/omarchy-toggle-touch-keyboard"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# A fake /sys/class/input: one device per "name|switch bitmap" argument.
input_class() {
  local dir="$test_tmp/input-$RANDOM" index=0 device
  mkdir -p "$dir"
  for device in "$@"; do
    mkdir -p "$dir/input$index/capabilities"
    printf '%s\n' "${device%%|*}" >"$dir/input$index/name"
    printf '%s\n' "${device#*|}" >"$dir/input$index/capabilities/sw"
    index=$((index + 1))
  done
  echo "$dir"
}

detected() {
  OMARCHY_INPUT_CLASS_PATH="$1" bash "$detector" --names
}

# SW_TABLET_MODE is bit 1. A lid (bit 0) or a headphone jack (bits 2, 6, 8) is not one.
others=$(input_class "Lid Switch|1" "Headphone Mic|4" "HDMI/DP,pcm=3|140" "Power Button|0")
if OMARCHY_INPUT_CLASS_PATH="$others" bash "$detector"; then
  fail "lids and jacks are not tablet-mode switches"
fi
[[ -z $(detected "$others") ]] || fail "lids and jacks name no tablet-mode switch" "$(detected "$others")"
pass "lids and jacks are not tablet-mode switches"

tablet=$(input_class "Lid Switch|1" "AMD SFH tablet mode switch|2" "Intel HID switches|3")
OMARCHY_INPUT_CLASS_PATH="$tablet" bash "$detector" || fail "a tablet-mode switch is detected"
[[ $(detected "$tablet") == $'AMD SFH tablet mode switch\nIntel HID switches' ]] ||
  fail "every tablet-mode switch is named, whatever its driver calls it" "$(detected "$tablet")"
pass "every tablet-mode switch is named, whatever its driver calls it"

# The capability bitmap is space-separated words, most significant first; the
# switch bits live in the last word.
wide=$(input_class "Wide switch|1 0 2" "Upper word only|2 0 0")
[[ $(detected "$wide") == "Wide switch" ]] ||
  fail "only the last word of a wide bitmap holds the switch bits" "$(detected "$wide")"
pass "only the last word of a wide bitmap holds the switch bits"

# A name ends up inside a Hyprland bind, so a repeat or a control character is dropped.
odd=$(input_class "Twice|2" "Twice|2" $'Bad\tname|2')
[[ $(detected "$odd") == "Twice" ]] ||
  fail "names are printed once and never with control characters" "$(detected "$odd")"
pass "names are printed once and never with control characters"

# Hiding stops only the keyboard it started: a recorded PID that is now some
# other program (here a sleep, not wvkbd) must survive.
runtime="$test_tmp/runtime"
mkdir -p "$runtime/omarchy-touch-keyboard"
chmod 700 "$runtime"
sleep 30 &
bystander=$!
read -r stat <"/proc/$bystander/stat"
read -ra fields <<<"${stat##*) }"
printf '%s %s %s\n' "$bystander" "${fields[19]}" /usr/bin/wvkbd-mobintl >"$runtime/omarchy-touch-keyboard/process"

XDG_RUNTIME_DIR="$runtime" bash "$keyboard" hide
if ! kill -0 "$bystander" 2>/dev/null; then
  fail "hide never signals a process that is not the recorded keyboard"
fi
kill "$bystander"
[[ ! -e $runtime/omarchy-touch-keyboard/process ]] || fail "hide forgets a stale keyboard record"
pass "hide never signals a process that is not the recorded keyboard"

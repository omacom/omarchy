#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

detector="$ROOT/bin/omarchy-hw-tablet-mode"
keyboard="$ROOT/bin/omarchy-toggle-touch-keyboard"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# A fake /sys/class/input: one device per "name|switch bitmap" argument.
input_class() {
  local dir index=0 device
  dir=$(mktemp -d "$test_tmp/input-XXXXXX")
  for device in "$@"; do
    mkdir -p "$dir/input$index/capabilities"
    printf '%s\n' "${device%%|*}" >"$dir/input$index/name"
    printf '%s\n' "${device#*|}" >"$dir/input$index/capabilities/sw"
    index=$((index + 1))
  done
  echo "$dir"
}

# SW_TABLET_MODE is bit 1. A lid (bit 0) or a headphone jack (bits 2, 6, 8) is not one.
others=$(input_class "Lid Switch|1" "Headphone Mic|4" "HDMI/DP,pcm=3|140" "Power Button|0")
if OMARCHY_INPUT_CLASS_PATH="$others" bash "$detector"; then
  fail "lids and jacks are not tablet-mode switches"
fi
pass "lids and jacks are not tablet-mode switches"

# The capability bitmap is space-separated words, most significant first; the
# switch bits live in the last word.
OMARCHY_INPUT_CLASS_PATH=$(input_class "Upper word only|2 0 0") bash "$detector" &&
  fail "only the last word of a wide bitmap holds the switch bits"
OMARCHY_INPUT_CLASS_PATH=$(input_class "Lid Switch|1" "Wide switch|1 0 2") bash "$detector" ||
  fail "only the last word of a wide bitmap holds the switch bits"
pass "only the last word of a wide bitmap holds the switch bits"

# Hyprland's config names the same switches from the kernel's device list, read
# as a file so the config never waits on a child process.
require_command lua
devices="$test_tmp/devices"
cat >"$devices" <<'DEVICES'
I: Bus=0019 Vendor=0000 Product=0005 Version=0000
N: Name="Lid Switch"
B: EV=21
B: SW=1

N: Name="AMD SFH tablet mode switch"
B: EV=21
B: SW=2

N: Name="Intel HID switches"
B: SW=3

N: Name="Headphone Mic"
B: SW=4

N: Name="Upper word only"
B: SW=2 0

N: Name="Intel HID switches"
B: SW=2

N: Name="Bad	name"
B: SW=2

B: SW=2
DEVICES
names=$(OMARCHY_PATH="$ROOT" lua - "$devices" <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
for _, name in ipairs(require("default.hypr.tablet-mode-switches")(arg[1])) do
  print(name)
end
LUA
)
[[ $names == $'AMD SFH tablet mode switch\nIntel HID switches' ]] ||
  fail "Hyprland binds every tablet-mode switch once, by its own name" "$names"
pass "Hyprland binds every tablet-mode switch once, by its own name"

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

# A keyboard that exits at once (no compositor, a rejected font) is a failed
# show, not a recorded keyboard: here a copy of sleep, which rejects wvkbd's flags.
fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin"
cp "$(command -v sleep)" "$fake_bin/wvkbd-mobintl"
if PATH="$fake_bin:$PATH" XDG_RUNTIME_DIR="$runtime" bash "$keyboard" show; then
  fail "show reports a keyboard that died at start"
fi
[[ ! -e $runtime/omarchy-touch-keyboard/process ]] || fail "show records a keyboard that died at start"
pass "show reports a keyboard that died at start"

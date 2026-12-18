#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

touchscreen="$ROOT/bin/omarchy-hw-touchscreen"

require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

# Hyprland's touch devices and tablets, in its order, from space-separated
# TOUCH and TABLETS. With NO_SESSION it answers as it does outside a Hyprland
# session: an error on stdout, and a failure.
cat >"$stub_bin/hyprctl" <<'SH'
#!/bin/bash

if [[ -n ${NO_SESSION:-} ]]; then
  echo "HYPRLAND_INSTANCE_SIGNATURE not set! (is hyprland running?)"
  exit 1
fi

jq -n --arg touch "${TOUCH:-}" --arg tablets "${TABLETS:-}" '{
  touch: [$touch | split(" ")[] | select(. != "") | {name: .}],
  tablets: [$tablets | split(" ")[] | select(. != "") | {name: .}]
}'
SH
chmod +x "$stub_bin"/*

detected() {
  TOUCH="$1" TABLETS="${2:-}" PATH="$stub_bin:$PATH" bash "$touchscreen"
}

[[ $(detected "elan-touchscreen") == "elan-touchscreen" ]] ||
  fail "a plain touchscreen is found" "$(detected "elan-touchscreen")"
pass "a plain touchscreen is found"

[[ $(detected "" "wacom-tablet") == "wacom-tablet" ]] ||
  fail "a tablet answers when there is no touchscreen" "$(detected "" "wacom-tablet")"
pass "a tablet answers when there is no touchscreen"

[[ -z $(detected "") ]] || fail "no touchscreen answers with an empty detection" "$(detected "")"
pass "no touchscreen answers with an empty detection"

# iptsd takes a Surface's raw SPI touchscreen and reports touches through its own
# virtual one; the raw one stays silent, so the virtual one is the one to toggle.
for touch in \
  "spi-045e:0c6e-touchscreen iptsd-virtual-touchscreen-045e:0c6e" \
  "iptsd-virtual-touchscreen-045e:0c6e spi-045e:0c6e-touchscreen"; do
  [[ $(detected "$touch" "iptsd-virtual-stylus-045e:0c6e") == "iptsd-virtual-touchscreen-045e:0c6e" ]] ||
    fail "the iptsd virtual touchscreen is preferred over the raw one" "$(detected "$touch")"
done
pass "the iptsd virtual touchscreen is preferred over the raw one"

# Outside a Hyprland session hyprctl has no devices to list. Both detections
# then find nothing and say nothing: their callers only read the exit status
# or the printed device name. The touchpad one is kept off this machine's own
# input devices with an empty input-class directory.
mkdir -p "$test_tmp/input"
for kind in touchscreen touchpad; do
  status=0
  output=$(NO_SESSION=1 OMARCHY_INPUT_CLASS_PATH="$test_tmp/input" PATH="$stub_bin:$PATH" bash "$ROOT/bin/omarchy-hw-$kind" 2>&1) || status=$?
  [[ -z $output ]] && (( status == 1 )) ||
    fail "$kind detection is quiet without a Hyprland session" "status: $status"$'\n'"output: $output"
done
pass "touchscreen and touchpad detection are quiet without a Hyprland session"

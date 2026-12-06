#!/bin/bash
# Ensure NVT-36536E (spi15.0) THP touch controller is out of suspend state.
# Invoked by loa-thp.service ExecStartPost on boot/restart, by backlight-watch.py
# on DPMS Off -> On, and by thp-sleep.sh on s2idle resume.
set -euo pipefail

SWITCH_STATE="/sys/kernel/debug/tp_debug/switch_state"

has_touch_input() {
  local name_file
  for name_file in /sys/class/input/input*/name; do
    [[ -r "$name_file" ]] || continue
    if [[ "$(<"$name_file")" == "Xiaomi_Touch_Input_0" ]]; then
      return 0
    fi
  done
  return 1
}

# Bounded wait (up to 10s, 0.2s step) for tp_debug switch_state and THP input device.
for _ in $(seq 1 50); do
  if [[ -w "$SWITCH_STATE" ]] && has_touch_input; then
    break
  fi
  sleep 0.2
done

if [[ -w "$SWITCH_STATE" ]]; then
  printf 'tp-suspend-off\n' > "$SWITCH_STATE"
else
  echo "thp-wake: timed out waiting for writable $SWITCH_STATE" >&2
fi

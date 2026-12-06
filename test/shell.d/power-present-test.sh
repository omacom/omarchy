#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

write_supply() {
  local name="$1"
  local type="$2"
  local online="$3"

  mkdir -p "$tmp_dir/$name"
  printf '%s\n' "$type" >"$tmp_dir/$name/type"
  printf '%s\n' "$online" >"$tmp_dir/$name/online"
}

write_supply AC Mains 0
write_supply USBC USB 1

OMARCHY_POWER_SUPPLY_PATH="$tmp_dir" "$ROOT/bin/omarchy-power-present" ||
  fail "power present detects online USB-C supply"
pass "power present detects online USB-C supply"

printf '0\n' >"$tmp_dir/USBC/online"

if OMARCHY_POWER_SUPPLY_PATH="$tmp_dir" "$ROOT/bin/omarchy-power-present"; then
  fail "power present rejects offline supplies"
fi
pass "power present rejects offline supplies"

write_supply AC Mains 1

OMARCHY_POWER_SUPPLY_PATH="$tmp_dir" "$ROOT/bin/omarchy-power-present" ||
  fail "power present detects online mains supply"
pass "power present detects online mains supply"

battery_only="$tmp_dir/battery-only"
mkdir -p "$battery_only/BAT0"
printf 'Battery\n' >"$battery_only/BAT0/type"
printf 'Charging\n' >"$battery_only/BAT0/status"
OMARCHY_POWER_SUPPLY_PATH="$battery_only" "$ROOT/bin/omarchy-power-present" ||
  fail "power present detects a charging system battery without an adapter device"
mkdir -p "$battery_only/AC"
printf 'Mains\n' >"$battery_only/AC/type"
printf '0\n' >"$battery_only/AC/online"
if OMARCHY_POWER_SUPPLY_PATH="$battery_only" "$ROOT/bin/omarchy-power-present"; then
  fail "power present gives precedence to an offline adapter over a charging system battery"
fi
mv "$battery_only/AC" "$tmp_dir/offline-mains"
printf 'Discharging\n' >"$battery_only/BAT0/status"
mkdir -p "$battery_only/mouse"
printf 'Battery\n' >"$battery_only/mouse/type"
printf 'Device\n' >"$battery_only/mouse/scope"
printf 'Charging\n' >"$battery_only/mouse/status"
if OMARCHY_POWER_SUPPLY_PATH="$battery_only" "$ROOT/bin/omarchy-power-present"; then
  fail "power present ignores a charging peripheral battery when the system battery discharges"
fi
pass "power present uses a charging system battery when no adapter device is visible"

#!/bin/bash

for zone in /sys/class/thermal/thermal_zone*; do
  [[ -r $zone/type && $(<"$zone/type") == "shell-thermal" ]] || continue

  if [[ ! -r $zone/available_policies || " $(<"$zone/available_policies") " != *" power_allocator "* ]]; then
    echo "load-modules: shell-thermal does not offer power_allocator" >&2
  elif ! printf '%s\n' power_allocator >"$zone/policy"; then
    echo "load-modules: could not set the shell-thermal policy" >&2
  fi
  exit 0
done

echo "load-modules: shell-thermal zone not found" >&2

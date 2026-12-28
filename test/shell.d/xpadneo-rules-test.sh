#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

rules="$ROOT/etc/udev/rules.d/60-xpadneo.rules"
[[ -f $rules ]] || fail "Omarchy ships a guarded xpadneo udev rule"

if udevadm verify --help >/dev/null 2>&1; then
  udevadm verify --no-style "$rules" >/dev/null ||
    fail "the guarded xpadneo udev rule parses" "$(<"$rules")"
fi

# Every claim and rebind rule must wait for the xpadneo driver to exist for the
# booted kernel; otherwise a fallback kernel without hid_xpadneo unbinds the
# gamepad from hid-generic and leaves it without input nodes.
mapfile -t bind_rules < <(grep -E '^ACTION=="bind", SUBSYSTEM=="hid", ' "$rules")
[[ ${#bind_rules[@]} -eq 3 ]] || fail "the rule claims and rebinds xpadneo controllers" "$(<"$rules")"
for line in "${bind_rules[@]}"; do
  [[ $line == *'TEST=="/sys/bus/hid/drivers/xpadneo/bind"'* ]] ||
    fail "an xpadneo rule stays inert on kernels without hid_xpadneo" "$line"
done

rebind=$(grep 'ATTR{driver/unbind}' "$rules" || true)
[[ -n $rebind ]] || fail "the rule still rebinds controllers to xpadneo" "$(<"$rules")"
[[ $rebind == *'TEST=="/sys/bus/hid/drivers/xpadneo/bind"'* ]] ||
  fail "the unbind rule requires hid_xpadneo" "$rebind"
pass "the guarded xpadneo rule stays inert on kernels without hid_xpadneo"

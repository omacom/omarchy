#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

restart="$ROOT/bin/omarchy-restart-trackpad"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
writes="$test_tmp/writes"
mkdir -p "$stub_bin"

# udev's properties for an input device, kept beside it in the fixture.
cat >"$stub_bin/udevadm" <<'SH'
#!/bin/bash

cat "${!#}/udev" 2>/dev/null
SH

# Record each privileged write as "<driver>/<file> <device>" instead of touching sysfs.
cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash

echo "$(basename "$(dirname "${!#}")")/$(basename "${!#}") $(cat)" >>"$WRITES"
[[ ${!#} != "${FAIL_WRITE:-}" ]]
SH

printf '#!/bin/bash\n' >"$stub_bin/sleep"
printf '#!/bin/bash\n' >"$stub_bin/lsmod"
printf '#!/bin/bash\n' >"$stub_bin/omarchy-toggle-input-device"
chmod +x "$stub_bin"/*

run_restart() {
  local i2c_path="$1"
  local magicmouse_path="$2"

  : >"$writes"
  WRITES="$writes" \
    OMARCHY_I2C_HID_DRIVER_PATH="$i2c_path" \
    OMARCHY_HID_MAGICMOUSE_DRIVER_PATH="$magicmouse_path" \
    PATH="$stub_bin:$PATH" \
    bash "$restart" >/dev/null
}

# An I2C HID device bound to i2c_hid_acpi, with its child HID and input node.
i2c_device() {
  local driver="$1" dev="$2" props="$3"
  mkdir -p "$driver/$dev/0018:0000:0000.0001/input/input1"
  printf '%s\n' "$props" >"$driver/$dev/0018:0000:0000.0001/input/input1/udev"
}

# A HID device bound directly to magicmouse, with its child input node.
hid_device() {
  local driver="$1" dev="$2" props="$3"
  mkdir -p "$driver/$dev/input/input9"
  printf '%s\n' "$props" >"$driver/$dev/input/input9/udev"
}

# 1. Existing x86 I2C HID path resets only the touchpad, leaving keyboard and touchscreen bound.
i2c_driver="$test_tmp/i2c_hid_acpi"
i2c_device "$i2c_driver" i2c-DELL06CB:00 "ID_INPUT_TOUCHPAD=1"
i2c_device "$i2c_driver" i2c-HIMX5200:00 "ID_INPUT_TOUCHSCREEN=1"
i2c_device "$i2c_driver" i2c-NCT9640:00 "ID_INPUT_KEYBOARD=1"

run_restart "$i2c_driver" "$test_tmp/missing-magicmouse"

expected=$'i2c_hid_acpi/unbind i2c-DELL06CB:00\ni2c_hid_acpi/bind i2c-DELL06CB:00'
[[ $(<"$writes") == "$expected" ]] ||
  fail "i2c_hid_acpi resets only the touchpad" "$(<"$writes")"
pass "i2c_hid_acpi resets only the touchpad"

# 2. Apple Silicon trackpads on SPI (M1, BUS_SPI=001C) and DockChannel (M2+, BUS_HOST=0019)
#    are unbound and rebound via magicmouse, while a Bluetooth Magic Mouse (BUS_BLUETOOTH=0005)
#    and non-device sysfs entries (like module) are left untouched.
magicmouse_driver="$test_tmp/magicmouse"
hid_device "$magicmouse_driver" 0005:004C:0269.0003 "ID_INPUT_MOUSE=1"
hid_device "$magicmouse_driver" 0019:05AC:0340.0002 "ID_INPUT_TOUCHPAD=1"
hid_device "$magicmouse_driver" 001C:05AC:0281.0002 "ID_INPUT_TOUCHPAD=1"
mkdir -p "$magicmouse_driver/module"

run_restart "$test_tmp/missing-i2c" "$magicmouse_driver"

all_writes=$'magicmouse/unbind 0019:05AC:0340.0002\nmagicmouse/bind 0019:05AC:0340.0002\nmagicmouse/unbind 001C:05AC:0281.0002\nmagicmouse/bind 001C:05AC:0281.0002'
[[ $(<"$writes") == "$all_writes" ]] ||
  fail "magicmouse resets Apple Silicon trackpads and skips Bluetooth Magic Mouse" "$(<"$writes")"
pass "magicmouse resets Apple Silicon trackpads and skips Bluetooth Magic Mouse"

# 3. Missing driver directories are a safe no-op.
run_restart "$test_tmp/no-such-i2c" "$test_tmp/no-such-magicmouse"

[[ ! -s $writes ]] ||
  fail "missing driver paths perform no unbind/bind writes" "$(<"$writes")"
pass "missing driver paths perform no unbind/bind writes"

for operation in unbind bind; do
  if FAIL_WRITE="$i2c_driver/$operation" run_restart "$i2c_driver" "$magicmouse_driver"; then
    fail "failed i2c_hid_acpi $operation reported success"
  fi

  if FAIL_WRITE="$magicmouse_driver/$operation" run_restart "$test_tmp/missing-i2c" "$magicmouse_driver"; then
    fail "failed magicmouse $operation reported success"
  fi

  if [[ $operation == "unbind" ]]; then
    expected=$'magicmouse/unbind 0019:05AC:0340.0002\nmagicmouse/unbind 001C:05AC:0281.0002'
  else
    expected=$all_writes
  fi

  [[ $(<"$writes") == "$expected" ]] ||
    fail "failed magicmouse $operation wrote the expected sequence" "$(<"$writes")"
done
pass "a failed trackpad reset returns an error"

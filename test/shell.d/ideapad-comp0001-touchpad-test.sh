#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

setup="$ROOT/install/hardware/lenovo/fix-ideapad-comp0001-touchpad.sh"
bridge="$ROOT/bin/omarchy-apply-ideapad-comp0001-touchpad"
unit="$ROOT/default/systemd/system/omarchy-ideapad-comp0001-touchpad.service"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

bash -n "$setup" || fail "IdeaPad COMP0001 setup script has valid bash syntax"
python3 -W error -m py_compile "$bridge" || fail "IdeaPad COMP0001 bridge compiles without warnings"

# 1. Static unit uses root-owned /usr/bin executable, Type=notify, and COMP0001 conditions.
grep -Fxq 'ExecStart=/usr/bin/omarchy-apply-ideapad-comp0001-touchpad' "$unit" ||
  fail "unit launches the packaged root-owned binary under /usr/bin"
grep -Fxq 'Type=notify' "$unit" || fail "unit uses Type=notify so systemctl start verifies readiness"
grep -Fxq 'ConditionPathExists=/sys/bus/acpi/devices/COMP0001:00' "$unit" ||
  fail "unit gates on ACPI COMP0001:00"
grep -Fxq 'ConditionPathExists=/sys/bus/i2c/devices/i2c-COMP0001:00' "$unit" ||
  fail "unit gates on i2c-COMP0001:00"
if grep -Fq 'Restart=' "$unit"; then
  fail "unit must not restart in a loop on missing device nodes"
fi
if command -v systemd-analyze >/dev/null 2>&1; then
  # Point ExecStart at the repo copy so verify works before package install.
  sed "s|^ExecStart=/usr/bin/omarchy-apply-ideapad-comp0001-touchpad\$|ExecStart=$bridge|" \
    "$unit" >"$scratch/omarchy-ideapad-comp0001-touchpad.service"
  systemd-analyze verify "$scratch/omarchy-ideapad-comp0001-touchpad.service" >/dev/null 2>&1 ||
    fail "unit passes systemd-analyze verify"
fi
pass "unit uses root-owned /usr/bin binary, Type=notify, and COMP0001 conditions"

# 2. Hardware leaf gates strictly on 83BF, installs the unit, and starts on deferred first boot.
run_setup() {
  local dir=$1 match=$2 deferred=${3:-}
  mkdir -p "$dir/systemd"
  (
    omarchy-hw-match() { [[ $match == "1" && $1 == "83BF" ]]; }
    sudo() {
      case $1 in
        install) install "${@:2}" ;;
        systemctl) printf 'systemctl %s\n' "${*:2}" >>"$dir/calls.log" ;;
        *) fail "unexpected sudo command: $*" ;;
      esac
    }
    OMARCHY_PATH="$ROOT" \
      OMARCHY_IDEAPAD_COMP0001_SYSTEMD_DIR="$dir/systemd" \
      OMARCHY_IMAGE_DEFERRED_HARDWARE="$deferred" \
      source "$setup"
  )
}

run_setup "$scratch/non-83bf" 0
[[ ! -e $scratch/non-83bf/systemd/omarchy-ideapad-comp0001-touchpad.service && ! -e $scratch/non-83bf/calls.log ]] ||
  fail "non-83BF hardware leaves systemd untouched"

run_setup "$scratch/83bf" 1
cmp -s "$unit" "$scratch/83bf/systemd/omarchy-ideapad-comp0001-touchpad.service" ||
  fail "83BF hardware installs the shipped service unit"
grep -Fxq 'systemctl enable omarchy-ideapad-comp0001-touchpad.service' "$scratch/83bf/calls.log" ||
  fail "83BF hardware enables the service"
if grep -Fq 'systemctl start' "$scratch/83bf/calls.log"; then
  fail "normal install does not start the service"
fi

run_setup "$scratch/83bf-deferred" 1 1
grep -Fxq 'systemctl start --no-block omarchy-ideapad-comp0001-touchpad.service' "$scratch/83bf-deferred/calls.log" ||
  fail "deferred first boot starts the service with --no-block"
pass "setup leaf gates on 83BF, installs static unit, and handles deferred first boot"

# 3. Bridge strictly validates COMP0001:00, resolves exact DesignWare adapter (never /dev/i2c-1),
#    and returns non-zero when COMP0001:00 is present on i2c_designware.0 but its device node is missing.
python3 - "$bridge" "$scratch/comp0001" <<'PY' || fail "bridge adapter resolution and exit-code checks failed"
import importlib.machinery, importlib.util, os, subprocess, sys

bridge_path, base = sys.argv[1], sys.argv[2]
loader = importlib.machinery.SourceFileLoader("bridge", bridge_path)
spec = importlib.util.spec_from_loader("bridge", loader)
mod = importlib.util.module_from_spec(spec)
loader.exec_module(mod)

sysfs = os.path.join(base, "sys")
dev = os.path.join(base, "dev")
empty_input = os.path.join(base, "empty-input")
os.makedirs(dev, exist_ok=True)
os.makedirs(empty_input, exist_ok=True)
open(os.path.join(dev, "i2c-1"), "w").close()

base_env = dict(
    os.environ,
    OMARCHY_SYSFS_ROOT=sysfs,
    OMARCHY_DEV_ROOT=dev,
    OMARCHY_INPUT_CLASS_PATH=empty_input,
    OMARCHY_COMP0001_WAIT_SECONDS="0",
)

# Absent COMP0001:00 skips cleanly with exit 0 and never falls back to /dev/i2c-1.
assert mod.resolve_comp0001_i2c_dev(sysfs, dev) is None
assert subprocess.run([sys.executable, bridge_path], env=base_env).returncode == 0

acpi = os.path.join(sysfs, "bus", "acpi", "devices", "COMP0001:00")
os.makedirs(acpi, exist_ok=True)
open(os.path.join(acpi, "hid"), "w").write("COMP0001\n")
open(os.path.join(acpi, "status"), "w").write("15\n")
open(os.path.join(acpi, "path"), "w").write(r"\_SB_.PC00.I2C0.TPAD" + "\n")

i2c_bus_dir = os.path.join(sysfs, "bus", "i2c", "devices")
os.makedirs(i2c_bus_dir, exist_ok=True)

def link_client(adapter, bus):
    real = os.path.join(sysfs, "devices", "pci0000:00", "0000:00:15.0", adapter, bus, "i2c-COMP0001:00")
    os.makedirs(real, exist_ok=True)
    link = os.path.join(i2c_bus_dir, "i2c-COMP0001:00")
    if os.path.lexists(link):
        os.unlink(link)
    os.symlink(real, link)
    return real

# Wrong DesignWare adapter is rejected cleanly even when /dev/i2c-1 exists.
link_client("i2c_designware.1", "i2c-1")
assert mod.resolve_comp0001_i2c_dev(sysfs, dev) is None
assert subprocess.run([sys.executable, bridge_path], env=base_env).returncode == 0

# Matched adapter (i2c_designware.0 -> i2c-7) with missing /dev/i2c-7 must NOT fall
# back to /dev/i2c-1 and must exit non-zero so migration flags reboot-required.
real = link_client("i2c_designware.0", "i2c-7")
assert mod.resolve_comp0001_i2c_dev(sysfs, dev) is None
assert subprocess.run([sys.executable, bridge_path], env=base_env, stderr=subprocess.DEVNULL).returncode == 1

# Matched adapter with present /dev/i2c-7 resolves /dev/i2c-7 exactly.
open(os.path.join(dev, "i2c-7"), "w").close()
assert mod.resolve_comp0001_i2c_dev(sysfs, dev) == os.path.join(dev, "i2c-7")

# Already-bound kernel driver skips cleanly.
os.makedirs(os.path.join(real, "driver"), exist_ok=True)
assert mod.resolve_comp0001_i2c_dev(sysfs, dev) is None
assert subprocess.run([sys.executable, bridge_path], env=base_env).returncode == 0
PY
pass "bridge validates COMP0001:00, resolves exact adapter, and reports missing device nodes accurately"

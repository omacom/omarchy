#!/bin/bash
#
# An NVIDIA eGPU is detected from sysfs alone, and both a fresh install and the
# migration for existing installs keep the thunderbolt driver from resetting
# the host router at boot (which drops the eGPU from under the NVIDIA driver).
# Only the privileged calls and the boot image rebuild are stubbed; the real
# detector and omarchy-boot-cmdline run.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

detector="$ROOT/bin/omarchy-hw-nvidia-egpu"
install_script="$ROOT/install/hardware/nvidia/egpu-thunderbolt.sh"
migration=$(grep -lF 'set nvidia-egpu-thunderbolt thunderbolt.host_reset=0' "$ROOT"/migrations/*.sh)
cmdline_line='KERNEL_CMDLINE[default]+=" thunderbolt.host_reset=0"'

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

# Each argument is a PCI device as "vendor:class[:removable]", in sysfs's own
# format. Without a third field the device has no removable attribute.
write_pci_devices() {
  rm -rf "$tmp_dir/devices"
  mkdir -p "$tmp_dir/devices"

  local index=0
  local spec
  for spec in "$@"; do
    local slot fields
    slot=$(printf '0000:%02x:00.0' "$index")
    IFS=: read -ra fields <<<"$spec"
    mkdir -p "$tmp_dir/devices/$slot"
    printf '%s\n' "${fields[0]}" >"$tmp_dir/devices/$slot/vendor"
    printf '%s\n' "${fields[1]}" >"$tmp_dir/devices/$slot/class"
    if ((${#fields[@]} > 2)); then
      printf '%s\n' "${fields[2]}" >"$tmp_dir/devices/$slot/removable"
    fi
    index=$((index + 1))
  done
}

detects_egpu() {
  OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" "$detector"
}

assert_detects() {
  local description="$1"
  shift
  write_pci_devices "$@"
  detects_egpu || fail "$description"
  pass "$description"
}

assert_ignores() {
  local description="$1"
  shift
  write_pci_devices "$@"
  ! detects_egpu || fail "$description"
  pass "$description"
}

# Intel iGPU next to an RTX 3060 in a Thunderbolt enclosure.
assert_detects "NVIDIA display controller behind Thunderbolt is an eGPU" \
  0x8086:0x030000 0x10de:0x030000:removable
assert_detects "NVIDIA 3D controller behind Thunderbolt is an eGPU" \
  0x10de:0x030200:removable
assert_ignores "internal NVIDIA GPU marked fixed is not an eGPU" \
  0x8086:0x030000 0x10de:0x030000:fixed
assert_ignores "NVIDIA GPU without a removable attribute is not an eGPU" \
  0x10de:0x030000
assert_ignores "removable NVIDIA audio function alone is not an eGPU" \
  0x10de:0x040300:removable
assert_ignores "removable AMD GPU is not an NVIDIA eGPU" \
  0x1002:0x030000:removable
assert_ignores "empty PCI tree has no eGPU"

grep -qxF 'run_logged "$OMARCHY_INSTALL/hardware/nvidia/egpu-thunderbolt.sh"' "$ROOT/install/hardware/all.sh" ||
  fail "hardware setup runs the eGPU fix"

# sudo runs its command, except the done marker's install, which is logged
# instead of written to /var/lib. The rebuild is logged, and fails on request.
stub_bin="$tmp_dir/bin"
home="$tmp_dir/home"
dropins="$tmp_dir/limine-entry-tool.d"
cmdline_dir="$tmp_dir/cmdline.d"
limine_default="$tmp_dir/default-limine"
drop_in="$dropins/nvidia-egpu-thunderbolt.conf"
calls="$tmp_dir/calls"
reboot_flag="$home/.local/state/omarchy/reboot-required"
mkdir -p "$stub_bin" "$home"

cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
if [[ $1 == "install" ]]; then
  echo "marker ${*: -1}" >>"${CALLS:?}"
  exit 0
fi
exec "$@"
STUB
cat >"$stub_bin/omarchy-boot-rebuild" <<'STUB'
#!/bin/bash
echo rebuild >>"${CALLS:?}"
[[ -z ${REBUILD_FAILS:-} ]]
STUB
cat >"$stub_bin/omarchy-boot-backend" <<'STUB'
#!/bin/bash
echo limine
STUB
chmod +x "$stub_bin"/*

reset_system() {
  rm -rf "$dropins" "$cmdline_dir" "$limine_default" "$calls" "$reboot_flag"
  printf 'ESP_PATH="/boot"\n' >"$limine_default"
}

with_env() {
  HOME="$home" PATH="$stub_bin:$ROOT/bin:$PATH" \
    OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" \
    OMARCHY_BOOT_LIMINE_DROPINS="$dropins" \
    OMARCHY_BOOT_CMDLINE_DIR="$cmdline_dir" \
    OMARCHY_KERNEL_LIMINE_CONF="$limine_default" \
    CALLS="$calls" REBUILD_FAILS="${REBUILD_FAILS:-}" \
    "$@"
}

run_install() {
  with_env bash -euo pipefail -c 'source "$1"' _ "$install_script" >/dev/null 2>&1
}

run_migration() {
  with_env bash -euo pipefail "$migration" >/dev/null 2>&1
}

write_pci_devices 0x8086:0x030000 0x10de:0x030000:removable
reset_system
run_install || fail "install script succeeds with an eGPU attached"
[[ $(<"$drop_in") == "$cmdline_line" ]] || fail "install script writes the host_reset drop-in" "$(cat "$drop_in" 2>/dev/null)"
[[ ! -e $calls ]] || fail "install script leaves the rebuild to the installer"
pass "fresh installs with an NVIDIA eGPU get the host_reset kernel parameter"

write_pci_devices 0x8086:0x030000 0x10de:0x030000:fixed
reset_system
run_install || fail "install script succeeds without an eGPU"
[[ ! -e $dropins ]] || fail "install script writes nothing without an eGPU"
pass "fresh installs without an eGPU are left alone"

write_pci_devices 0x8086:0x030000 0x10de:0x030000:removable
reset_system
run_migration || fail "migration succeeds with an eGPU attached"
[[ $(<"$drop_in") == "$cmdline_line" ]] || fail "migration writes the same drop-in as the install script"
[[ $(grep -c '^rebuild$' "$calls") == 1 ]] || fail "migration rebuilds the boot image once"
grep -q '^marker /var/lib/omarchy/migrations/.*-done$' "$calls" || fail "migration records it is done machine-wide"
[[ -f $reboot_flag ]] || fail "migration flags a reboot"
pass "migration adds the kernel parameter, rebuilds, flags a reboot, and marks itself done"

reset_system
mkdir -p "$dropins"
printf 'KERNEL_CMDLINE[default]+=" thunderbolt.host_reset=1"\n' >"$dropins/custom.conf"
run_migration || fail "migration succeeds when host_reset is already set"
[[ ! -e $drop_in && ! -e $calls ]] || fail "migration leaves an administrator's host_reset alone"
pass "migration respects an existing host_reset setting"

reset_system
REBUILD_FAILS=1 run_migration && fail "migration must fail when the rebuild fails"
[[ ! -e $reboot_flag ]] || fail "failed rebuild must not flag a reboot"
! grep -q '^marker ' "$calls" || fail "failed rebuild must not mark the migration done"
rm -f "$calls"
run_migration || fail "migration retries after a failed rebuild"
[[ $(grep -c '^rebuild$' "$calls") == 1 && -f $reboot_flag ]] || fail "the retry rebuilds and flags a reboot"
pass "migration stays pending when the boot image rebuild fails, and the retry finishes it"

write_pci_devices 0x8086:0x030000 0x10de:0x030000:fixed
reset_system
run_migration || fail "migration succeeds without an eGPU"
[[ ! -e $dropins && ! -e $calls && ! -e $reboot_flag ]] ||
  fail "migration changes nothing without an eGPU"
pass "migration is a no-op without an NVIDIA eGPU"

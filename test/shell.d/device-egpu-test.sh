#!/bin/bash
#
# An NVIDIA eGPU is detected from sysfs alone, and omarchy-device-egpu keeps the
# thunderbolt driver from resetting the host router at boot (which drops the
# eGPU from under the NVIDIA driver) without ever overriding a host_reset set
# anywhere else. The real detector, omarchy-device-egpu and omarchy-boot-cmdline
# run; only sudo, the boot loader query, the rebuild and the notification
# sender are stubbed.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

detector="$ROOT/bin/omarchy-hw-nvidia-egpu"
param_line='KERNEL_CMDLINE[default]+=" thunderbolt.host_reset=0"'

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

# Intel iGPU next to an NVIDIA GPU in a Thunderbolt enclosure.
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

# sudo runs its command; the rebuild is logged and fails on request; the boot
# loader is whichever BACKEND names; notifications are logged with their words.
stub_bin="$tmp_dir/bin"
home="$tmp_dir/home"
etc="$tmp_dir/etc"
calls="$tmp_dir/calls"
mkdir -p "$stub_bin" "$home"

cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
cat >"$stub_bin/omarchy-boot-rebuild" <<'STUB'
#!/bin/bash
echo rebuild >>"${CALLS:?}"
[[ -z ${REBUILD_FAILS:-} ]]
STUB
cat >"$stub_bin/omarchy-boot-backend" <<'STUB'
#!/bin/bash
printf '%s\n' ${BACKEND:-limine}
STUB
cat >"$stub_bin/omarchy-notification-wait" <<'STUB'
#!/bin/bash
exit 0
STUB
cat >"$stub_bin/omarchy-notification-send" <<'STUB'
#!/bin/bash
printf 'notify %s\n' "$*" >>"${CALLS:?}"
STUB
chmod +x "$stub_bin"/*

limine_group="$etc/limine-entry-tool.d/nvidia-egpu-thunderbolt.conf"
cmdline_group="$etc/cmdline.d/nvidia-egpu-thunderbolt.conf"
reboot_flag="$home/.local/state/omarchy/reboot-required"

reset_system() {
  rm -rf "$etc" "$calls" "$home/.local"
  mkdir -p "$etc/limine-entry-tool.d" "$etc/kernel"
  printf 'ESP_PATH="/boot"\n' >"$etc/default-limine"
  printf 'BOOT_IMAGE=/vmlinuz root=/dev/mapper/root rw\n' >"$etc/proc-cmdline"
}

egpu() {
  HOME="$home" XDG_STATE_HOME="$home/.local/state" PATH="$stub_bin:$ROOT/bin:$PATH" \
    OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" \
    OMARCHY_BOOT_LIMINE_DROPINS="$etc/limine-entry-tool.d" \
    OMARCHY_BOOT_LIMINE_VENDOR_DROPINS="$etc/share/limine-entry-tool.d" \
    OMARCHY_BOOT_LIMINE_ENTRY_CONFIG="$etc/limine-entry-tool.conf" \
    OMARCHY_BOOT_CMDLINE_DIR="$etc/cmdline.d" \
    OMARCHY_KERNEL_LIMINE_CONF="$etc/default-limine" \
    OMARCHY_KERNEL_CMDLINE="$etc/kernel/cmdline" \
    OMARCHY_RUNNING_CMDLINE="$etc/proc-cmdline" \
    OMARCHY_EGPU_BOOT_STATE_DIR="$etc/egpu-boot" \
    CALLS="$calls" REBUILD_FAILS="${REBUILD_FAILS:-}" BACKEND="${BACKEND:-limine}" \
    "$ROOT/bin/omarchy-device-egpu" "$@"
}

rebuilds() {
  if [[ -f $calls ]]; then
    grep -c '^rebuild$' "$calls" || true
  else
    echo 0
  fi
}

write_pci_devices 0x8086:0x030000 0x10de:0x030000:removable

reset_system
[[ $(egpu state) == off ]] || fail "nothing set reads as off"
egpu on >/dev/null || fail "on succeeds"
[[ $(<"$limine_group") == "$param_line" ]] || fail "on writes the Limine group" "$(cat "$limine_group" 2>/dev/null)"
[[ $(rebuilds) == 1 && -f $reboot_flag ]] || fail "on rebuilds the boot image once and asks for a reboot"
[[ $(egpu state) == on ]] || fail "on reads back as on"
rm -f "$calls"
egpu on >/dev/null || fail "on again succeeds"
[[ $(rebuilds) == 0 ]] || fail "on again rebuilds nothing"
pass "on keeps the Thunderbolt link at boot, once"

egpu off >/dev/null || fail "off succeeds"
[[ ! -e $limine_group && $(rebuilds) == 1 && $(egpu state) == off ]] || fail "off removes the group and rebuilds"
pass "off undoes on"

reset_system
BACKEND=systemd-boot egpu on --no-rebuild >/dev/null || fail "on succeeds on systemd-boot"
[[ $(<"$cmdline_group") == "thunderbolt.host_reset=0" && ! -e $limine_group ]] ||
  fail "systemd-boot gets the plain parameter in cmdline.d"
[[ ! -e $calls && ! -e $reboot_flag ]] || fail "--no-rebuild leaves the rebuild to the caller"
pass "on uses the running boot loader's format, and --no-rebuild defers the rebuild"

# A value set anywhere else is somebody's decision; never override it.
assert_left_alone() {
  local description="$1" status=0
  egpu on >/dev/null 2>&1 || status=$?
  ((status == 3)) || fail "$description" "on exited $status, expected 3"
  [[ ! -e $limine_group && ! -e $cmdline_group && ! -e $calls ]] || fail "$description" "on changed the boot configuration"
  [[ $(egpu state) == other ]] || fail "$description" "state is not other"
  [[ $(egpu status) == *"outside Omarchy"* ]] || fail "$description" "status does not say who set it"
  pass "$description"
}

reset_system
printf 'root=/dev/mapper/root thunderbolt.host_reset=1\n' >"$etc/kernel/cmdline"
assert_left_alone "a host_reset in /etc/kernel/cmdline (systemd-boot) is left alone"

reset_system
printf 'KERNEL_CMDLINE[default]+=" thunderbolt.host_reset=1"\n' >"$etc/limine-entry-tool.d/custom.conf"
assert_left_alone "a host_reset in another Limine drop-in is left alone"

reset_system
printf 'KERNEL_CMDLINE[default]+=" thunderbolt.host_reset=1"\n' >"$etc/limine-entry-tool.conf"
assert_left_alone "a host_reset in Limine's main config is left alone"

reset_system
mkdir -p "$etc/share/limine-entry-tool.d"
printf 'KERNEL_CMDLINE[default]+=" thunderbolt.host_reset=1"\n' >"$etc/share/limine-entry-tool.d/vendor.conf"
assert_left_alone "a host_reset in a vendor Limine drop-in is left alone"

reset_system
mkdir -p "$etc/cmdline.d"
printf 'thunderbolt.host_reset=1\n' >"$etc/cmdline.d/admin.conf"
assert_left_alone "a host_reset in another cmdline.d drop-in is left alone"

reset_system
printf 'KERNEL_CMDLINE[default]="quiet thunderbolt.host_reset=1"\n' >>"$etc/default-limine"
assert_left_alone "a host_reset in /etc/default/limine is left alone"

reset_system
printf 'KERNEL_CMDLINE[default]=thunderbolt.host_reset=1\n' >>"$etc/default-limine"
assert_left_alone "an unquoted host_reset in /etc/default/limine is left alone"

reset_system
printf 'BOOT_IMAGE=/vmlinuz thunderbolt.host_reset=1\n' >"$etc/proc-cmdline"
assert_left_alone "a host_reset the running kernel got from elsewhere is left alone"

reset_system
printf '# thunderbolt.host_reset=1 was tried here\nKERNEL_CMDLINE[default]+=" quiet"\n' >"$etc/limine-entry-tool.d/notes.conf"
egpu on --no-rebuild >/dev/null || fail "a commented-out host_reset doesn't count"
pass "a commented-out host_reset is not a setting"

reset_system
REBUILD_FAILS=1 egpu on >/dev/null 2>&1 && fail "on must fail when the rebuild fails"
[[ -e $limine_group && ! -e $reboot_flag && $(egpu state) == on-pending ]] ||
  fail "a failed enable keeps ownership and records an owed rebuild"
egpu on >/dev/null || fail "on retries the failed rebuild"
[[ $(rebuilds) == 2 && -e $reboot_flag && $(egpu state) == on ]] ||
  fail "the enable retry rebuilds and clears the pending state"
pass "on retries an incomplete enable"

rm -f "$calls" "$reboot_flag"
REBUILD_FAILS=1 egpu off >/dev/null 2>&1 && fail "off must fail when the rebuild fails"
[[ ! -e $limine_group && ! -e $reboot_flag && $(egpu state) == off-pending ]] ||
  fail "a failed disable removes the setting and records an owed rebuild"
egpu off >/dev/null || fail "off retries the failed rebuild"
[[ $(rebuilds) == 2 && -e $reboot_flag && $(egpu state) == off ]] ||
  fail "the disable retry rebuilds and clears the pending state"
pass "off retries an incomplete disable"

# The login offer: only for an attached eGPU that would drop at the next boot.
offers() {
  rm -f "$calls"
  egpu notify >/dev/null 2>&1 || true
  grep -q '^notify .*omarchy-device-egpu on' "$calls" 2>/dev/null
}

reset_system
offers || fail "an attached eGPU without the fix is offered it at login"
egpu on --no-rebuild >/dev/null
! offers || fail "no offer once it is on"
reset_system
printf 'root=/dev/mapper/root thunderbolt.host_reset=1\n' >"$etc/kernel/cmdline"
! offers || fail "no offer when someone else set host_reset"
reset_system
write_pci_devices 0x8086:0x030000 0x10de:0x030000:fixed
! offers || fail "no offer without an eGPU"
write_pci_devices 0x8086:0x030000 0x10de:0x030000:removable
egpu dismiss
! offers || fail "no offer after Don't ask again"
egpu on --no-rebuild >/dev/null
egpu off --no-rebuild >/dev/null
! offers || fail "turning it on and off by hand keeps the offer dismissed"
pass "the login offer appears only for an attached eGPU that would drop, until dismissed"

# Fresh installs: the hardware setup leaf turns it on for an eGPU attached at
# install time, leaves the rebuild to the installer, and never fails the install.
install_leaf() {
  HOME="$home" XDG_STATE_HOME="$home/.local/state" PATH="$stub_bin:$ROOT/bin:$PATH" \
    OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" \
    OMARCHY_BOOT_LIMINE_DROPINS="$etc/limine-entry-tool.d" \
    OMARCHY_BOOT_LIMINE_VENDOR_DROPINS="$etc/share/limine-entry-tool.d" \
    OMARCHY_BOOT_LIMINE_ENTRY_CONFIG="$etc/limine-entry-tool.conf" \
    OMARCHY_BOOT_CMDLINE_DIR="$etc/cmdline.d" \
    OMARCHY_KERNEL_LIMINE_CONF="$etc/default-limine" \
    OMARCHY_KERNEL_CMDLINE="$etc/kernel/cmdline" \
    OMARCHY_RUNNING_CMDLINE="$etc/proc-cmdline" \
    OMARCHY_EGPU_BOOT_STATE_DIR="$etc/egpu-boot" \
    CALLS="$calls" BACKEND=limine \
    bash -euo pipefail -c 'source "$1"' _ "$ROOT/install/hardware/nvidia/egpu-thunderbolt.sh" >/dev/null 2>&1
}

write_pci_devices 0x8086:0x030000 0x10de:0x030000:removable
reset_system
install_leaf || fail "install setup succeeds with an eGPU attached"
[[ $(<"$limine_group") == "$param_line" && ! -e $calls ]] || fail "install setup turns it on without rebuilding"
reset_system
printf 'root=/dev/mapper/root thunderbolt.host_reset=1\n' >"$etc/kernel/cmdline"
install_leaf || fail "install setup succeeds when host_reset is set elsewhere"
[[ ! -e $limine_group ]] || fail "install setup leaves another host_reset alone"
write_pci_devices 0x8086:0x030000 0x10de:0x030000:fixed
reset_system
install_leaf || fail "install setup succeeds without an eGPU"
[[ ! -e $limine_group ]] || fail "install setup changes nothing without an eGPU"
pass "fresh installs with an eGPU attached get it, and nothing else is touched"

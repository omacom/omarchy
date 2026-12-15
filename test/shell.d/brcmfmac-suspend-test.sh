#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  pass "brcmfmac-suspend test skipped under root (sysfs overrides disabled for root)"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
calls="$test_tmp/calls"
mkdir -p "$mock_bin"

cat >"$mock_bin/sleep" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/modprobe" <<SH
#!/bin/bash
printf 'modprobe %s\n' "\$*" >>"$calls"
SH

cat >"$mock_bin/systemctl" <<SH
#!/bin/bash
printf 'systemctl %s\n' "\$*" >>"$calls"
SH

chmod +x "$mock_bin/sleep" "$mock_bin/modprobe" "$mock_bin/systemctl"

hook="$ROOT/default/systemd/system-sleep/brcmfmac-suspend"
sysfs="$test_tmp/sys"
run_dir="$test_tmp/run"
pci_id="0000:02:00.0"

reset_env() {
  rm -rf "$sysfs" "$run_dir"
  mkdir -p "$sysfs/bus/pci/devices" "$sysfs/bus/pci/drivers/brcmfmac" "$sysfs/class/rfkill" "$sysfs/module" "$run_dir"
  : >"$sysfs/bus/pci/rescan"
  : >"$sysfs/bus/pci/drivers/brcmfmac/bind"
  : >"$sysfs/bus/pci/drivers/brcmfmac/unbind"
  : >"$calls"
}

add_bcm4350() {
  local dev="$sysfs/bus/pci/devices/$pci_id"
  mkdir -p "$dev"
  printf '0x14e4\n' >"$dev/vendor"
  printf '0x43a3\n' >"$dev/device"
  : >"$dev/remove"
}

bind_bcm4350() {
  ln -s "../../devices/$pci_id" "$sysfs/bus/pci/drivers/brcmfmac/$pci_id"
}

add_wifi_iface() {
  mkdir -p "$sysfs/bus/pci/devices/$pci_id/net/wlp2s0/phy80211"
}

add_hci_uart() {
  mkdir -p "$sysfs/module/hci_uart"
}

set_bt_rfkill() {
  local soft=$1
  mkdir -p "$sysfs/class/rfkill/rfkill0"
  printf 'bluetooth\n' >"$sysfs/class/rfkill/rfkill0/type"
  printf '%s\n' "$soft" >"$sysfs/class/rfkill/rfkill0/soft"
}

run_hook() {
  PATH="$mock_bin:$PATH" \
    OMARCHY_BRCMFMAC_SUSPEND_SYSFS="$sysfs" \
    OMARCHY_BRCMFMAC_SUSPEND_RUN="$run_dir" \
    "$hook" "$@"
}

# 1. Non-suspend actions (e.g. hibernate) are ignored.
reset_env
add_bcm4350
bind_bcm4350
add_hci_uart
run_hook pre hibernate
[[ ! -s $sysfs/bus/pci/drivers/brcmfmac/unbind ]] || fail "hibernate must not unbind brcmfmac"
[[ ! -e $run_dir/omarchy-brcmfmac-suspend.unbound ]] || fail "hibernate must not write an unbind marker"
run_hook post hibernate
[[ ! -s $calls ]] || fail "hibernate must not reload hci_uart"
pass "non-suspend sleep actions are ignored"

# 2. Machines without 14e4:43a3 are clean no-ops.
reset_env
mkdir -p "$sysfs/bus/pci/devices/0000:02:00.0"
printf '0x14e4\n' >"$sysfs/bus/pci/devices/0000:02:00.0/vendor"
printf '0x43ba\n' >"$sysfs/bus/pci/devices/0000:02:00.0/device"
add_hci_uart
run_hook pre suspend
run_hook post suspend
[[ ! -s $sysfs/bus/pci/drivers/brcmfmac/unbind ]] || fail "non-BCM4350 PCI ID must not be unbound"
[[ ! -s $calls ]] || fail "non-BCM4350 hardware must not reload hci_uart"
pass "non-BCM4350 hardware is left untouched"

# 3. Pre unbinds a bound BCM4350 and records the PCI ID; post rebinds and skips rescan when Wi-Fi is ready.
reset_env
add_bcm4350
bind_bcm4350
add_hci_uart
set_bt_rfkill 0
run_hook pre suspend
[[ $(<"$sysfs/bus/pci/drivers/brcmfmac/unbind") == "$pci_id" ]] || fail "pre should unbind BCM4350"
[[ $(<"$run_dir/omarchy-brcmfmac-suspend.unbound") == "$pci_id" ]] || fail "pre should record unbound PCI ID"

rm -f "$sysfs/bus/pci/drivers/brcmfmac/$pci_id"
add_wifi_iface
run_hook post suspend
[[ $(<"$sysfs/bus/pci/drivers/brcmfmac/bind") == "$pci_id" ]] || fail "post should rebind BCM4350"
[[ ! -e $run_dir/omarchy-brcmfmac-suspend.unbound ]] || fail "post should clear the unbind marker"
[[ ! -s $sysfs/bus/pci/devices/$pci_id/remove ]] || fail "post must not remove PCI device when Wi-Fi interface is ready"
[[ ! -s $sysfs/bus/pci/rescan ]] || fail "post must not rescan PCI bus when Wi-Fi interface is ready"
grep -qx 'modprobe -r hci_uart' "$calls" &&
  grep -qx 'modprobe hci_uart' "$calls" &&
  grep -qx 'systemctl try-restart --no-block bluetooth.service' "$calls" ||
  fail "post should reload hci_uart and restart bluetooth.service" "$(cat "$calls")"
pass "normal suspend unbinds on pre, rebinds on post, and reloads hci_uart"

# 4. Pre leaves an already-unbound driver alone; post does not rebind it.
reset_env
add_bcm4350
add_hci_uart
set_bt_rfkill 1
run_hook pre suspend
[[ ! -s $sysfs/bus/pci/drivers/brcmfmac/unbind ]] || fail "already-unbound device must not be unbound"
[[ ! -e $run_dir/omarchy-brcmfmac-suspend.unbound ]] || fail "already-unbound device must not create marker"
run_hook post suspend
[[ ! -s $sysfs/bus/pci/drivers/brcmfmac/bind ]] || fail "post must not rebind a driver pre did not unbind"
[[ ! -s $calls ]] || fail "soft-blocked Bluetooth must not be reloaded" "$(cat "$calls")"
pass "already-unbound Wi-Fi and soft-blocked Bluetooth stay untouched"

# 5. Missing wireless interface after rebind triggers PCI remove + rescan + rebind.
reset_env
add_bcm4350
printf '%s\n' "$pci_id" >"$run_dir/omarchy-brcmfmac-suspend.unbound"
run_hook post suspend
[[ $(<"$sysfs/bus/pci/devices/$pci_id/remove") == "1" ]] || fail "missing Wi-Fi interface should remove PCI device"
[[ $(<"$sysfs/bus/pci/rescan") == "1" ]] || fail "missing Wi-Fi interface should trigger PCI rescan"
[[ $(<"$sysfs/bus/pci/drivers/brcmfmac/bind") == "$pci_id" ]] ||
  fail "post should attempt bind after PCI rescan" "$(cat "$sysfs/bus/pci/drivers/brcmfmac/bind")"
[[ ! -s $calls ]] || fail "post must not reload hci_uart when the module is not loaded" "$(cat "$calls")"
pass "missing wireless interface triggers PCI re-enumeration and respects unloaded hci_uart"

# 6. Disappeared PCI device on wake triggers bus rescan using the saved marker ID.
reset_env
printf '%s\n' "$pci_id" >"$run_dir/omarchy-brcmfmac-suspend.unbound"
run_hook post suspend
[[ $(<"$sysfs/bus/pci/rescan") == "1" ]] || fail "missing PCI device node on wake should trigger PCI rescan"
pass "missing PCI device on wake still triggers bus rescan from the pre marker"

#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

leaf="$ROOT/install/hardware/apple/fix-brcmfmac-suspend.sh"
helper="$ROOT/bin/omarchy-system-suspend-brcmfmac"
service="$ROOT/install/hardware/apple/omarchy-brcmfmac-suspend.service"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
calls="$test_tmp/calls.log"
target="$test_tmp/etc/systemd/system/omarchy-brcmfmac-suspend.service"
mkdir -p "$stub_bin" "$test_tmp/dmi"

cat >"$stub_bin/lspci" <<'SH'
#!/bin/bash

# Chatty like real lspci: keep writing well past the pipe buffer after the
# match, so a grep -q consumer would kill this stub with SIGPIPE and pipefail
# would read that as "no such hardware" (#6608).
if [[ -n ${WIFI_ID:-} ]]; then
  echo "03:00.0 Network controller [0280]: Broadcom Inc. Wireless [14e4:$WIFI_ID]"
fi
for _ in {1..4096}; do
  echo '00:00.0 Host bridge [0600]: Filler Device [ffff:0000]'
done
SH

cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash

printf 'sudo' >>"$TEST_LOG"
printf '\t%s' "$@" >>"$TEST_LOG"
printf '\n' >>"$TEST_LOG"
"$@"
SH

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash

printf 'systemctl' >>"$TEST_LOG"
printf '\t%s' "$@" >>"$TEST_LOG"
printf '\n' >>"$TEST_LOG"
[[ $1 != "is-enabled" ]]
SH

chmod +x "$stub_bin"/*

driver_path="$test_tmp/sys/bus/pci/drivers/brcmfmac"
device_root="$test_tmp/sys/bus/pci/devices"
state_file="$test_tmp/run/omarchy-brcmfmac-suspend.devices"
pci_address="0000:03:00.0"

reset_pci() {
  rm -rf "$device_root" "$driver_path" "$state_file"
  mkdir -p "$device_root" "$driver_path"
  : >"$driver_path/unbind"
  : >"$driver_path/bind"
}

setup_device() {
  local address="$1" device_id="$2"
  mkdir -p "$device_root/$address" "$driver_path"
  printf '0x14e4' >"$device_root/$address/vendor"
  printf '%s' "$device_id" >"$device_root/$address/device"
  ln -sfn "$device_root/$address" "$driver_path/$address"
  ln -sfn "$driver_path" "$device_root/$address/driver"
  : >"$driver_path/unbind"
  : >"$driver_path/bind"
}

run_helper() {
  OMARCHY_BRCMFMAC_DRIVER_PATH="$driver_path" \
    OMARCHY_BRCMFMAC_DEVICE_ROOT="$device_root" \
    OMARCHY_BRCMFMAC_SUSPEND_STATE="$state_file" \
    OMARCHY_BRCMFMAC_KERNEL_RELEASE="${KERNEL_RELEASE:-7.2.11-1-omarchy}" \
    "$helper" "$@"
}

for release in 7.2.10-1-omarchy 7.2.8-5-omarchy 7.1.12-arch1-1 7.3.0-rc6-1-mainline 7.3-rc6 7.3.0rc6 7.3.0-070300rc6-generic; do
  reset_pci
  setup_device "$pci_address" "0x43ba"
  KERNEL_RELEASE="$release" run_helper pre 2>/dev/null ||
    fail "the pre-sleep helper does not block sleep on an unfixed kernel" "$release"
  [[ ! -s $driver_path/unbind ]] ||
    fail "the pre-sleep helper leaves Wi-Fi bound on a kernel without the brcmfmac fix" "$release"
  [[ ! -e $state_file ]] || fail "an unfixed kernel leaves nothing for post to rebind" "$release"
done
pass "kernels without the brcmfmac P2P removal fix are never unbound"

for release in 7.2.11-1-omarchy 7.2.11-arch1-1 7.2.12 7.3.1-arch1-1 8.0.0; do
  reset_pci
  setup_device "$pci_address" "0x43ba"
  KERNEL_RELEASE="$release" run_helper pre
  [[ $(<"$driver_path/unbind") == "$pci_address" ]] ||
    fail "the pre-sleep helper unbinds on a kernel with the brcmfmac fix" "$release"
done
pass "kernels with the brcmfmac P2P removal fix are unbound"

reset_pci
setup_device "$pci_address" "0x43ba"
run_helper pre
[[ $(<"$driver_path/unbind") == "$pci_address" ]] ||
  fail "the pre-sleep helper unbinds the BCM43602 PCI device"
[[ $(<"$state_file") == "$pci_address" ]] ||
  fail "the pre-sleep helper records the device for wake"
pass "the pre-sleep helper detaches the affected PCI device"

rm -f "$driver_path/$pci_address" "$device_root/$pci_address/driver"
run_helper post
[[ $(<"$driver_path/bind") == "$pci_address" ]] ||
  fail "the post-wake helper rebinds the BCM43602 PCI device"
[[ ! -e $state_file ]] || fail "the post-wake helper clears its device state"
pass "the post-wake helper reattaches the affected PCI device"

missing_address="0000:04:00.0"
printf '%s\n' "$missing_address" >"$state_file"
if run_helper post 2>/dev/null; then
  fail "the post-wake helper reports a missing PCI device"
fi
[[ -e $state_file ]] || fail "failed recovery keeps its device state for retry"
rm -f "$state_file"
pass "failed recovery remains visible and retryable"

reset_pci
setup_device "$pci_address" "0x43ba"
rm -f "$driver_path/$pci_address" "$device_root/$pci_address/driver"
run_helper pre
[[ ! -s $driver_path/unbind ]] || fail "the pre-sleep helper does not unbind a device that is already unbound"
[[ $(<"$state_file") == "$pci_address" ]] ||
  fail "the pre-sleep helper records a device left unbound by an earlier wake"
run_helper post
[[ $(<"$driver_path/bind") == "$pci_address" ]] ||
  fail "the post-wake helper binds a device left unbound by an earlier wake"
[[ ! -e $state_file ]] || fail "the post-wake helper clears its state after recovering a leftover device"
pass "a device left unbound by an earlier wake is bound again after the next sleep"

other_address="0000:02:00.0"
reset_pci
setup_device "$other_address" "0x4464"
: >"$driver_path/unbind"
if run_helper pre 2>/dev/null; then
  fail "the pre-sleep helper rejects a T2-era Broadcom PCI device"
fi
[[ ! -s $driver_path/unbind ]] || fail "the pre-sleep helper leaves other devices bound"
pass "the pre-sleep helper only detaches confirmed S3-dead chips"

reset_pci
setup_device "$pci_address" "0x43ba"
rm -f "$driver_path/unbind"
mkdir "$driver_path/unbind"
if run_helper pre 2>/dev/null; then
  fail "the pre-sleep helper reports a failed unbind"
fi
[[ $(<"$state_file") == "$pci_address" ]] ||
  fail "a failed unbind leaves the device recorded for the post-wake rebind"
pass "a failed unbind leaves the device recorded for the post-wake rebind"

reset_pci
setup_device "$pci_address" "0x43a3"
run_helper pre
[[ $(<"$driver_path/unbind") == "$pci_address" ]] ||
  fail "the pre-sleep helper also detaches BCM4350"
pass "the pre-sleep helper also detaches BCM4350"

device="$device_root/$pci_address"
pci_rescan="${device_root%/*}/rescan"
mv "$device" "$test_tmp/removed-pci"
: >"$pci_rescan"
: >"$test_tmp/removed-pci/remove"
cat >"$stub_bin/sleep" <<'SH'
#!/bin/bash

# Model the two sysfs transitions after the helper requests each rescan.
if [[ ! -d $TEST_DEVICE && $(<"$TEST_RESCAN") == "1" ]]; then
  mv "$TEST_REMOVED_PCI" "$TEST_DEVICE"
  : >"$TEST_RESCAN"
elif [[ $(<"$TEST_DEVICE/remove") == "1" && $(<"$TEST_RESCAN") == "1" ]]; then
  mkdir -p "$TEST_DEVICE/net/wlan0/phy80211"
fi
SH
chmod +x "$stub_bin/sleep"

run_resume_with_rescan() {
  PATH="$stub_bin:$PATH" TEST_DEVICE="$device" TEST_RESCAN="$pci_rescan" TEST_REMOVED_PCI="$test_tmp/removed-pci" run_helper post
}

run_resume_with_rescan
[[ -d $device/net/wlan0/phy80211 ]] ||
  fail "the post-wake helper rescans for a missing BCM4350 and retries when its interface is still missing"
[[ ! -e $state_file ]] || fail "successful PCI recovery clears the retry state"
pass "BCM4350 recovery restores an absent PCI function and retries a bound radio without Wi-Fi"

reset_pci
setup_device "$pci_address" "0x43ba"
run_helper pre
mv "$device" "$test_tmp/removed-pci"
: >"$pci_rescan"
: >"$test_tmp/removed-pci/remove"
run_resume_with_rescan
[[ -d $device && ! -s $device/remove && ! -s $pci_rescan ]] ||
  fail "BCM43602 gets a rescan when absent and no PCI remove when bound"
pass "BCM43602 recovery rescans for the device without removing it"

run_leaf() {
  local vendor="$1" wifi_id="${2:-}"
  local script="$test_tmp/leaf.sh"

  rm -rf "$test_tmp/etc"
  mkdir -p "$test_tmp/etc"
  printf '%s' "$vendor" >"$test_tmp/dmi/sys_vendor"
  : >"$calls"

  sed \
    -e "s|/sys/class/dmi/id/sys_vendor|$test_tmp/dmi/sys_vendor|g" \
    -e "s|/etc/systemd/system/omarchy-brcmfmac-suspend.service|$target|g" \
    "$leaf" >"$script"

  WIFI_ID="$wifi_id" PATH="$stub_bin:$PATH" TEST_LOG="$calls" \
    OMARCHY_PATH="$ROOT" \
    bash -eE -o pipefail -c 'source "$1"' bash "$script" </dev/null
}

for wifi_id in 43ba 43bb 43bc 43a3; do
  run_leaf "Apple Inc." "$wifi_id" >/dev/null
  cmp -s "$service" "$target" ||
    fail "Apple setup installs the sleep service" "14e4:$wifi_id"
  grep -Fq $'systemctl\tenable\tomarchy-brcmfmac-suspend.service' "$calls" ||
    fail "Apple setup enables the sleep service" "$(cat "$calls")"
done
pass "Apple BCM4350/BCM43602 setup installs and enables the sleep service"

run_leaf "Apple Inc." 4464 >/dev/null
[[ ! -e $target ]] || fail "T2-era Apple Broadcom radios are left alone"
[[ ! -s $calls ]] || fail "T2-era Apple Broadcom radios change no system state" "$(cat "$calls")"
pass "T2-era Apple Broadcom radios are left alone"

run_leaf "LENOVO" 43ba >/dev/null
[[ ! -e $target ]] || fail "non-Apple BCM43602 hardware is left alone"
[[ ! -s $calls ]] || fail "non-Apple BCM43602 hardware changes no system state" "$(cat "$calls")"
pass "non-Apple BCM43602 hardware is left alone"

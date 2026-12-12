#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

fix_script="$ROOT/install/hardware/fix-bcm43xx.sh"

run_fix() {
  local pci_id="$1"
  local tmp="$2"
  local calls="$tmp/calls.log"
  local stub="$tmp/bin"
  local script="$tmp/fix-bcm43xx.sh"
  local pci_device="$tmp/pci/0000:02:00.0"

  mkdir -p "$stub"
  : >"$calls"

  if [[ -n $pci_id ]]; then
    mkdir -p "$pci_device"
    printf '0x%s\n' "${pci_id%:*}" >"$pci_device/vendor"
    printf '0x%s\n' "${pci_id#*:}" >"$pci_device/device"
  fi

  cat >"$stub/omarchy-pkg-add" <<'SH'
#!/bin/bash

printf 'omarchy-pkg-add\t%s\t%s\n' "${OMARCHY_PKG_DEFER:-0}" "$*" >>"$TEST_LOG"
SH

  chmod +x "$stub"/*

  sed -e "s|/etc/modprobe.d|$tmp/etc/modprobe.d|g" "$fix_script" >"$script"

  PATH="$stub:$ROOT/bin:$PATH" \
    OMARCHY_PCI_DEVICES_PATH="$tmp/pci" \
    TEST_LOG="$calls" \
    bash -euo pipefail "$script" >/dev/null
}

expect_wl() {
  local id="$1"
  local name="$2"
  local tmp
  tmp=$(mktemp -d)

  run_fix "$id" "$tmp"

  grep -qx $'omarchy-pkg-add\t1\tbroadcom-wl-dkms' "$tmp/calls.log" || \
    fail "$name ($id) queues broadcom-wl-dkms"
  pass "$name ($id) queues broadcom-wl-dkms"

  [[ $(wc -l <"$tmp/calls.log") -eq 1 ]] || \
    fail "$name ($id) queues broadcom-wl-dkms and nothing else"
  pass "$name ($id) queues broadcom-wl-dkms and nothing else"

  [[ ! -d "$tmp/etc/modprobe.d" ]] || \
    fail "$name ($id) leaves blacklisting to broadcom-wl-dkms"
  pass "$name ($id) leaves blacklisting to broadcom-wl-dkms"

  rm -rf "$tmp"
}

expect_skip() {
  local pci_id="$1"
  local label="$2"
  local tmp
  tmp=$(mktemp -d)

  run_fix "$pci_id" "$tmp"

  [[ ! -s $tmp/calls.log ]] || fail "$label skips driver installation"
  pass "$label skips driver installation"

  [[ ! -d "$tmp/etc/modprobe.d" ]] || fail "$label writes no modprobe config"
  pass "$label writes no modprobe config"

  rm -rf "$tmp"
}

expect_wl "14e4:43a0" "BCM4360"
expect_wl "14e4:4331" "BCM4331"
expect_wl "14e4:4353" "BCM43224"

expect_skip "8086:06f0" "non-Broadcom hardware"
expect_skip "" "a machine without a PCI bus"

#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
pci_root="$test_tmp/pci"
queue="$test_tmp/queue"
mkdir -p "$stub_bin" "$pci_root"

# This suite is about PCI display controllers; keep the platform-device probe
# from reading the machine running the tests.
cat >"$stub_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
echo "Unexpected package-manager call: ${0##*/}" >&2
exit 1
SH
ln -s pacman "$stub_bin/sudo"
chmod +x "$stub_bin/omarchy-hw-aarch64-qualcomm" "$stub_bin/pacman"

# Place a display controller with known PCI IDs in the sysfs fixture.
gpu() {
  local device="$pci_root/${3:-0000:01:00.0}" vendor="${2:-0x10de}"
  rm -rf "$device"
  mkdir -p "$device"
  printf '%s\n' "$vendor" >"$device/vendor"
  printf '%s\n' "$1" >"$device/device"
  printf '0x030000\n' >"$device/class"
}

queued() {
  : >"$queue"
  PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$pci_root" \
    OMARCHY_PKG_QUEUE_FILE="$queue" bash "$ROOT/install/hardware/vulkan.sh" || return 1
  cat "$queue"
}

# Kepler (0x0fea) sits below nvidia.sh's 0x1340 floor, so neither of its driver
# paths matches and the machine is left with no vulkan-driver provider. A
# --noconfirm consumer then resolves to nvidia-580xx-utils, whose modprobe
# blacklist leaves the machine on simpledrm without a real display-off.
gpu 0x0fea
actual=$(queued)
[[ $actual == "vulkan-nouveau" ]] ||
  fail "a Kepler-only NVIDIA GPU gets the nouveau Vulkan provider" \
    "expected: vulkan-nouveau
actual:   ${actual:-<none>}"
pass "a Kepler-only NVIDIA GPU gets the nouveau Vulkan provider"

# Maxwell and Turing are covered by nvidia.sh (580xx-utils / nvidia-utils), so
# the nouveau provider must not be added alongside them.
for device_id in 0x1340 0x1e00; do
  gpu "$device_id"
  actual=$(queued)
  [[ -z $actual ]] ||
    fail "device $device_id leaves its Vulkan provider to nvidia.sh" "unexpected: $actual"
done
pass "NVIDIA GPUs nvidia.sh supports keep their driver-provided Vulkan"

# Non-NVIDIA detection is unchanged.
gpu 0x7d55 0x8086
actual=$(queued)
[[ $actual == "vulkan-intel" ]] ||
  fail "an Intel GPU still gets vulkan-intel" "actual: ${actual:-<none>}"
pass "non-NVIDIA providers are unchanged"

gpu 0x0fea
gpu 0x0412 0x8086 0000:00:02.0
actual=$(queued)
[[ $actual == "vulkan-intel" ]] ||
  fail "an Intel/Kepler hybrid keeps its Intel Vulkan provider" "actual: ${actual:-<none>}"
pass "an Intel/Kepler hybrid keeps its Intel Vulkan provider"

rm -rf "$pci_root"
mkdir -p "$pci_root"
actual=$(queued)
[[ -z $actual ]] || fail "a machine with no GPU installs no Vulkan provider" "unexpected: $actual"
pass "a machine with no GPU installs no Vulkan provider"

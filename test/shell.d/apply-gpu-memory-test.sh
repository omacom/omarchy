#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-apply-gpu-memory raises the GPU's share of RAM for an AMD APU or
# Intel graphics on xe, and never beside an AMD GPU that isn't an APU (#21730).
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin"
printf '#!/bin/bash\necho limine\n' >"$tmp/bin/omarchy-boot-backend"
chmod +x "$tmp/bin/omarchy-boot-backend"

add_gpu() {
  local machine=$1 bdf=$2 vendor=$3 driver=$4
  local device=$tmp/$machine/pci/$bdf
  mkdir -p "$device" "$tmp/drivers/$driver"
  printf '%s\n' "$vendor" >"$device/vendor"
  printf '0x030000\n' >"$device/class"
  ln -s "$tmp/drivers/$driver" "$device/driver"
}

# amdgpu's hwmon labels in0 vddgfx on every GPU it drives and in1 vddnb only
# on an APU.
add_hwmon() {
  local hwmon=$tmp/$1/pci/$2/hwmon/hwmon1
  mkdir -p "$hwmon"
  printf 'vddgfx\n' >"$hwmon/in0_label"
  if [[ -n ${3:-} ]]; then
    printf '%s\n' "$3" >"$hwmon/in1_label"
  fi
}

apu() {
  add_gpu "$1" "$2" 0x1002 amdgpu
  add_hwmon "$1" "$2" vddnb
}

discrete() {
  add_gpu "$1" "$2" 0x1002 amdgpu
  add_hwmon "$1" "$2"
}

# Prints the ttm.pages_limit the helper sets, or nothing.
cap() {
  local machine=$1 ram_gib=$2
  printf 'MemTotal:       %d kB\n' $((ram_gib * 1024 * 1024)) >"$tmp/$machine/meminfo"
  PATH="$tmp/bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$tmp/$machine/pci" OMARCHY_MEMINFO="$tmp/$machine/meminfo" \
    OMARCHY_AMD_GPU_MEMORY_CONF="$tmp/$machine/limine/amd-gpu-memory.conf" OMARCHY_BOOT_CMDLINE_DIR="$tmp/$machine/cmdline" \
    omarchy-apply-gpu-memory >/dev/null
  sed -n 's/.*ttm\.pages_limit=\([0-9]*\).*/\1/p' "$tmp/$machine/limine/amd-gpu-memory.conf" 2>/dev/null || true
}

pages_for() {
  echo $(( ($1 - 8) * 1024 * 1024 / ($(getconf PAGESIZE) / 1024) ))
}

apu strix-halo 0000:c3:00.0
[[ $(cap strix-halo 64) == "$(pages_for 64)" ]] || fail "an AMD APU gets the cap raised"
pass "an AMD APU may map all of RAM but 8 GiB"

add_gpu arc 0000:00:02.0 0x8086 xe
[[ $(cap arc 32) == "$(pages_for 32)" ]] || fail "Intel graphics on xe gets the cap raised"
pass "Intel graphics on xe may map all of RAM but 8 GiB"

# The reporter's workstation: four R9700s and the board's ASPEED controller.
for bdf in 0000:03:00.0 0000:23:00.0 0000:43:00.0 0000:63:00.0; do
  discrete r9700s "$bdf"
done
add_gpu r9700s 0000:c2:00.0 0x1a03 ast
[[ -z $(cap r9700s 251) ]] || fail "discrete AMD cards get no cap"
pass "discrete AMD cards keep the kernel's default"

# The cap is shared, so an integrated GPU beside a Radeon gets no raise either.
apu ryzen-desktop 0000:7c:00.0
discrete ryzen-desktop 0000:03:00.0
add_gpu intel-desktop 0000:00:02.0 0x8086 xe
discrete intel-desktop 0000:03:00.0
[[ -z $(cap ryzen-desktop 64) && -z $(cap intel-desktop 64) ]] || fail "an integrated GPU beside a discrete AMD card gets no cap"
pass "an integrated GPU beside a discrete AMD card gets no raise"

# An AMD GPU amdgpu hasn't reported on, as on vfio-pci, could be either.
apu vm-host 0000:c3:00.0
add_gpu vm-host 0000:03:00.0 0x1002 vfio-pci
[[ -z $(cap vm-host 64) ]] || fail "an AMD GPU of unknown kind blocks the raise"
pass "an AMD GPU amdgpu hasn't reported on blocks the raise"

apu small-apu 0000:c3:00.0
[[ -z $(cap small-apu 16) ]] || fail "16 GB needs no raise"
pass "on 16 GB the kernel's default is already as high"

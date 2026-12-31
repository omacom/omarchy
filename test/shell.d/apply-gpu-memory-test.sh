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

check_cap() {
  local machine=$1 ram_gib=$2 expected=$3 drift_kib=${4:-0} actual
  local limine=$tmp/$machine/limine cmdline=$tmp/$machine/cmdline

  printf 'MemTotal:       %d kB\n' $((ram_gib * 1024 * 1024 + drift_kib)) >"$tmp/$machine/meminfo"
  PATH="$tmp/bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$tmp/$machine/pci" OMARCHY_MEMINFO="$tmp/$machine/meminfo" \
    OMARCHY_AMD_GPU_MEMORY_CONF="$limine/amd-gpu-memory.conf" OMARCHY_BOOT_CMDLINE_DIR="$cmdline" \
    omarchy-apply-gpu-memory >/dev/null || fail "the GPU memory helper succeeds for $machine"

  actual=$(PATH="$tmp/bin:$ROOT/bin:$PATH" OMARCHY_BOOT_LIMINE_DROPINS="$limine" OMARCHY_BOOT_CMDLINE_DIR="$cmdline" \
    omarchy-boot-cmdline get amd-gpu-memory)
  [[ $actual == "$expected" ]] || fail "the GPU memory cap matches for $machine" "expected '$expected', got '$actual'"
}

cap_for() {
  echo "ttm.pages_limit=$(( ($1 - 8) * 1024 * 1024 / ($(getconf PAGESIZE) / 1024) ))"
}

apu strix-halo 0000:c3:00.0
check_cap strix-halo 64 "$(cap_for 64)"
pass "an AMD APU may map all of RAM but 8 GiB"

check_cap strix-halo 64 "$(cap_for 64)" -12
check_cap strix-halo 64 "$(cap_for 64)" 16384
check_cap strix-halo 32 "$(cap_for 32)"
pass "small MemTotal shifts keep the GPU cap while a RAM change updates it"

add_gpu arc 0000:00:02.0 0x8086 xe
check_cap arc 32 "$(cap_for 32)"
pass "Intel graphics on xe may map all of RAM but 8 GiB"

# The reporter's workstation: four R9700s and the board's ASPEED controller.
for bdf in 0000:03:00.0 0000:23:00.0 0000:43:00.0 0000:63:00.0; do
  discrete r9700s "$bdf"
done
add_gpu r9700s 0000:c2:00.0 0x1a03 ast
check_cap r9700s 251 ""
pass "discrete AMD cards keep the kernel's default"

# The cap is shared, so an integrated GPU beside a Radeon gets no raise either.
apu ryzen-desktop 0000:7c:00.0
discrete ryzen-desktop 0000:03:00.0
add_gpu intel-desktop 0000:00:02.0 0x8086 xe
discrete intel-desktop 0000:03:00.0
check_cap ryzen-desktop 64 ""
check_cap intel-desktop 64 ""
pass "an integrated GPU beside a discrete AMD card gets no raise"

# An AMD GPU amdgpu hasn't reported on, as on vfio-pci, could be either.
apu vm-host 0000:c3:00.0
add_gpu vm-host 0000:03:00.0 0x1002 vfio-pci
check_cap vm-host 64 ""
pass "an AMD GPU amdgpu hasn't reported on blocks the raise"

apu small-apu 0000:c3:00.0
check_cap small-apu 16 ""
pass "on 16 GB the kernel's default is already as high"

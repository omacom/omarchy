#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-apply-gpu-memory raises the GPU's share of RAM for a GPU with next
# to no VRAM of its own, an AMD APU or Intel graphics on xe, and never on a
# machine with a discrete AMD card, which runs slower under it (#21730).
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin"
cat >"$tmp/bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
echo "${BOOT_MANAGED:-limine}"
SH
chmod +x "$tmp/bin/omarchy-boot-backend"

add_gpu() {
  local machine=$1 bdf=$2 vendor=$3 class=$4 driver=${5:-}
  local device=$tmp/$machine/pci/$bdf
  mkdir -p "$device"
  printf '%s\n' "$vendor" >"$device/vendor"
  printf '%s\n' "$class" >"$device/class"
  if [[ -n $driver ]]; then
    mkdir -p "$tmp/drivers/$driver"
    ln -s "$tmp/drivers/$driver" "$device/driver"
  fi
}

# amdgpu's hwmon labels in0 vddgfx on every GPU it drives and in1 vddnb only
# on an APU.
add_hwmon() {
  local machine=$1 bdf=$2 hwmon=$3 index=0 label
  shift 3
  mkdir -p "$tmp/$machine/pci/$bdf/hwmon/$hwmon"
  for label in "$@"; do
    printf '%s\n' "$label" >"$tmp/$machine/pci/$bdf/hwmon/$hwmon/in${index}_label"
    index=$((index + 1))
  done
}

apu() {
  add_gpu "$1" "$2" 0x1002 0x038000 amdgpu
  add_hwmon "$1" "$2" hwmon5 vddgfx vddnb
}

discrete() {
  add_gpu "$1" "$2" 0x1002 0x030000 amdgpu
  add_hwmon "$1" "$2" "hwmon${2:5:2}" vddgfx
}

apply() {
  local machine=$1 ram_gib=$2
  printf 'MemTotal:       %d kB\n' $((ram_gib * 1024 * 1024)) >"$tmp/$machine/meminfo"
  PATH="$tmp/bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$tmp/$machine/pci" OMARCHY_MEMINFO="$tmp/$machine/meminfo" \
    OMARCHY_AMD_GPU_MEMORY_CONF="$tmp/$machine/limine/amd-gpu-memory.conf" OMARCHY_BOOT_CMDLINE_DIR="$tmp/$machine/cmdline" \
    omarchy-apply-gpu-memory >/dev/null
}

group() {
  PATH="$tmp/bin:$ROOT/bin:$PATH" OMARCHY_BOOT_LIMINE_DROPINS="$tmp/$1/limine" OMARCHY_BOOT_CMDLINE_DIR="$tmp/$1/cmdline" \
    omarchy-boot-cmdline "$2" amd-gpu-memory "${@:3}"
}

raised() {
  group "$@" set ttm.pages_limit=63839946
}

page_kib=$(( $(getconf PAGESIZE) / 1024 ))
cap_for() {
  echo "ttm.pages_limit=$(( ($1 - 8) * 1024 * 1024 / page_kib ))"
}

# Strix Halo with 512 MB carved out as VRAM.
apu strix-halo 0000:c3:00.0
apply strix-halo 64
[[ $(group strix-halo get) == "$(cap_for 64)" ]] || fail "an AMD APU gets the cap raised" "$(group strix-halo get)"
pass "an AMD APU may map all of RAM but 8 GiB"

# The reporter's workstation: four R9700s and the board's ASPEED controller.
for bdf in 0000:03:00.0 0000:23:00.0 0000:43:00.0 0000:63:00.0; do
  discrete r9700s "$bdf"
done
add_gpu r9700s 0000:c2:00.0 0x1a03 0x030000 ast
apply r9700s 251
[[ -z $(group r9700s get) && ! -e $tmp/r9700s/limine ]] || fail "discrete AMD cards get no cap" "$(group r9700s get)"
raised r9700s
apply r9700s 251
[[ -z $(group r9700s get) ]] || fail "a raise on discrete AMD cards is taken back" "$(group r9700s get)"
pass "discrete AMD cards keep the kernel's default, and a raise on them is taken back"

# A Ryzen desktop's small iGPU beside a Radeon card doesn't decide the cap
# the card shares.
apu ryzen-desktop 0000:7c:00.0
discrete ryzen-desktop 0000:03:00.0
raised ryzen-desktop
apply ryzen-desktop 64
[[ -z $(group ryzen-desktop get) ]] || fail "an APU beside a discrete card gets no raise" "$(group ryzen-desktop get)"
pass "an APU beside a discrete AMD card gets no raise"

add_gpu arc 0000:00:02.0 0x8086 0x030000 xe
apply arc 32
[[ $(group arc get) == "$(cap_for 32)" ]] || fail "Intel graphics on xe gets the cap raised" "$(group arc get)"
discrete arc 0000:03:00.0
apply arc 32
[[ -z $(group arc get) ]] || fail "Intel graphics beside a discrete AMD card gets no raise" "$(group arc get)"
pass "Intel graphics on xe gets the raise, until a discrete AMD card shares it"

# An AMD GPU no driver has reported on, as under nomodeset or before amdgpu
# has probed it, could be either, so nothing changes.
add_gpu unbound 0000:c3:00.0 0x1002 0x038000
raised unbound
apply unbound 64
[[ $(group unbound get) == "ttm.pages_limit=63839946" ]] || fail "an unknown AMD GPU keeps a raise" "$(group unbound get)"
add_gpu unbound-fresh 0000:c3:00.0 0x1002 0x038000
apply unbound-fresh 64
[[ -z $(group unbound-fresh get) ]] || fail "an unknown AMD GPU gets no raise" "$(group unbound-fresh get)"
add_gpu unbound-apu 0000:03:00.0 0x1002 0x030000
apu unbound-apu 0000:c3:00.0
raised unbound-apu
apply unbound-apu 64
[[ $(group unbound-apu get) == "ttm.pages_limit=63839946" ]] || fail "an unknown GPU beside an APU keeps a raise" "$(group unbound-apu get)"
add_gpu nomodeset-intel 0000:00:02.0 0x8086 0x030000
raised nomodeset-intel
apply nomodeset-intel 32
[[ $(group nomodeset-intel get) == "ttm.pages_limit=63839946" ]] || fail "Intel graphics with no driver keeps a raise" "$(group nomodeset-intel get)"
pass "an AMD GPU or Intel graphics with no driver yet leaves the cap as it is"

# One card amdgpu hasn't reported on, unprobed or on vfio-pci for now, doesn't
# hide its siblings: they settle it.
discrete unprobed 0000:03:00.0
add_gpu unprobed 0000:23:00.0 0x1002 0x030000
raised unprobed
apply unprobed 251
[[ -z $(group unprobed get) ]] || fail "a discrete card beside an unknown one loses the raise" "$(group unprobed get)"
pass "a discrete AMD card settles the cap whatever the other GPUs are"

add_gpu nvidia 0000:01:00.0 0x10de 0x030000 nvidia
raised nvidia
apply nvidia 64
[[ -z $(group nvidia get) ]] || fail "a machine with no GPU the raise is for loses it" "$(group nvidia get)"
pass "a machine with no GPU the raise is for gets it taken back"

apu small-apu 0000:c3:00.0
apply small-apu 16
[[ -z $(group small-apu get) ]] || fail "16 GB needs no raise" "$(group small-apu get)"
pass "on 16 GB the kernel's default is already as high"

export BOOT_MANAGED=systemd-boot
apu sdboot 0000:c3:00.0
apply sdboot 64
[[ $(<"$tmp/sdboot/cmdline/amd-gpu-memory.conf") == "$(cap_for 64)" && ! -e $tmp/sdboot/limine ]] ||
  fail "on systemd-boot the raise goes to /etc/cmdline.d"
discrete sdboot 0000:03:00.0
apply sdboot 64
[[ ! -e $tmp/sdboot/cmdline/amd-gpu-memory.conf ]] || fail "on systemd-boot the raise is taken back"
pass "on systemd-boot the raise is written and taken back in /etc/cmdline.d"

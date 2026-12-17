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
  local machine=$1 ram_gib=$2 expected=$3 actual
  local limine=$tmp/$machine/limine cmdline=$tmp/$machine/cmdline

  printf 'MemTotal:       %d kB\n' $((ram_gib * 1024 * 1024)) >"$tmp/$machine/meminfo"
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

printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/omarchy-notification-wait"
printf '#!/bin/bash\nprintf "%%s\\n" "$@"\n' >"$tmp/bin/omarchy-notification-send"
printf '#!/bin/bash\nprintf "s \\"%%s\\"\\n" "${FIRMWARE_SUPPORT:-yes}"\n' >"$tmp/bin/busctl"
chmod +x "$tmp/bin/omarchy-notification-wait" "$tmp/bin/omarchy-notification-send" "$tmp/bin/busctl"
mkdir -p "$tmp/home"
export PATH="$tmp/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" HOME="$tmp/home"
unset OMARCHY_LANGUAGE_FILE

notice() {
  local machine=$1 bdf=$2 ram_gib=$3 vram_mib=$4
  mkdir -p "$tmp/$machine/drm/card0"
  ln -sfn "$tmp/$machine/pci/$bdf" "$tmp/$machine/drm/card0/device"
  printf '%d\n' $((vram_mib * 1024 * 1024)) >"$tmp/$machine/pci/$bdf/mem_info_vram_total"
  printf 'MemTotal:       %d kB\n' $((ram_gib * 1024 * 1024)) >"$tmp/$machine/meminfo"
  OMARCHY_DRM_PATH="$tmp/$machine/drm" OMARCHY_MEMINFO="$tmp/$machine/meminfo" omarchy-notification-gpu-memory
}

shown=$(notice strix-halo 0000:c3:00.0 32 98304)
grep -Fxq "$(omarchy-i18n gpu.memoryTitle 96)" <<<"$shown" || fail "a 96 GiB APU carve-out shows a notice"
grep -Fxq "$(omarchy-i18n gpu.memoryBody 96 128 32)" <<<"$shown" || fail "the notice explains how much RAM the BIOS reserved"
grep -Fxq "$(omarchy-i18n gpu.memoryRestart)" <<<"$shown" || fail "supported firmware offers a restart"
pass "a 96 GiB APU carve-out shows the memory breakdown and offers to restart"

shown=$(FIRMWARE_SUPPORT=na notice strix-halo 0000:c3:00.0 32 98304)
grep -Fxq "$(omarchy-i18n gpu.memoryBody 96 128 32) $(omarchy-i18n gpu.memoryBiosKey)" <<<"$shown" || fail "unsupported firmware shows the boot-key instructions"
! grep -Fxq "$(omarchy-i18n gpu.memoryRestart)" <<<"$shown" || fail "unsupported firmware has no restart button"
pass "the notice gives manual instructions when firmware cannot be restarted into setup"

[[ -z $(notice strix-halo 0000:c3:00.0 32 512) ]] || fail "a 512 MiB APU carve-out shows no notice"
[[ -z $(notice strix-halo 0000:c3:00.0 48 16384) ]] || fail "an APU reservation at both thresholds shows no notice"
add_hwmon r9700s 0000:03:00.0 vddgfx
[[ -z $(notice r9700s 0000:03:00.0 32 98304) ]] || fail "discrete AMD VRAM shows no notice"
[[ -n $(notice small-apu 0000:c3:00.0 12 8192) ]] || fail "an APU reservation over a quarter of RAM shows a notice below 16 GiB"
[[ -n $(notice strix-halo 0000:c3:00.0 104 24576) ]] || fail "an APU reservation over 16 GiB shows a notice below a quarter of RAM"
pass "the notice reports large APU reservations by size or share while small carve-outs and discrete VRAM stay quiet"

omarchy-state set gpu-memory-notice-dismissed
[[ -z $(notice strix-halo 0000:c3:00.0 32 98304) ]] || fail "the user's dismissal is honored at login"
pass "the persisted dismissal suppresses the notice"

printf '#!/bin/bash\nexit "$CONFIRM_STATUS"\n' >"$tmp/bin/gum"
printf '#!/bin/bash\nprintf "%%s\\n" "$*"\n' >"$tmp/bin/omarchy"
chmod +x "$tmp/bin/gum" "$tmp/bin/omarchy"
if CONFIRM_STATUS=1 omarchy-notification-gpu-memory --confirm >"$tmp/reboot"; then
  fail "cancelling the BIOS prompt exits without a reboot"
fi
[[ ! -s $tmp/reboot ]] || fail "cancelling the BIOS prompt calls no reboot command"
[[ $(CONFIRM_STATUS=0 omarchy-notification-gpu-memory --confirm) == "system bios" ]] || fail "confirming the prompt runs the BIOS command"
pass "the restart action requires confirmation before running the BIOS command"

#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-apply-gpu-memory raises the GPU's share of RAM for an AMD APU or
# Intel graphics on xe, and never beside an AMD GPU that isn't an APU (#21730).
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin"
cat >"$tmp/bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
echo limine
if [[ ${1:-} == "--managed" && ${DUAL_BACKEND:-0} == 1 ]]; then
  echo systemd-boot
fi
SH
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
  shift 3
  local limine=$tmp/$machine/limine cmdline=$tmp/$machine/cmdline

  printf 'MemTotal:       %d kB\n' $((ram_gib * 1024 * 1024)) >"$tmp/$machine/meminfo"
  PATH="$tmp/bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$tmp/$machine/pci" OMARCHY_MEMINFO="$tmp/$machine/meminfo" \
    OMARCHY_AMD_GPU_MEMORY_CONF="$limine/amd-gpu-memory.conf" OMARCHY_BOOT_CMDLINE_DIR="$cmdline" \
    omarchy-apply-gpu-memory "$@" >/dev/null || return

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

export OMARCHY_GPU_REBUILD_MARKER="$tmp/rebuild-pending" OMARCHY_GPU_REBOOT_MARKER="$tmp/restart-required"
export REBUILD_LOG="$tmp/rebuild.log"
cat >"$tmp/bin/omarchy-boot-rebuild" <<'SH'
#!/bin/bash
echo rebuild >>"$REBUILD_LOG"
[[ ${FAIL_REBUILD:-0} == 0 ]]
SH
chmod +x "$tmp/bin/omarchy-boot-rebuild"

check_cap strix-halo 32 "$(cap_for 32)" || fail "install writes the initial 32 GiB cap"
check_cap strix-halo 125 "$(cap_for 125)" --rebuild || fail "boot retunes for newly visible RAM"
[[ -e $OMARCHY_GPU_REBOOT_MARKER && $(<"$REBUILD_LOG") == rebuild ]] || fail "the new cap is rebuilt and flagged for restart"
rm "$OMARCHY_GPU_REBOOT_MARKER"
check_cap strix-halo 125 "$(cap_for 125)" --rebuild || fail "boot accepts a current cap"
check_cap r9700s 125 "" --rebuild || fail "discrete AMD still keeps the default at boot"
[[ ! -e $OMARCHY_GPU_REBOOT_MARKER && $(<"$REBUILD_LOG") == rebuild ]] || fail "an unchanged cap or discrete GPU does not cause another rebuild"
pass "boot retunes a stale cap exactly once after the BIOS releases RAM"

if FAIL_REBUILD=1 check_cap strix-halo 16 "" --rebuild; then
  fail "a failed boot rebuild reports failure"
fi
[[ -e $OMARCHY_GPU_REBUILD_MARKER && ! -e $OMARCHY_GPU_REBOOT_MARKER ]] || fail "only a successful rebuild should request a restart"
check_cap strix-halo 16 "" --rebuild || fail "a smaller RAM size restores the kernel default and retries the rebuild"
[[ ! -e $OMARCHY_GPU_REBUILD_MARKER && -e $OMARCHY_GPU_REBOOT_MARKER ]] || fail "the successful retry clears the pending rebuild"
pass "a failed rebuild is retried even after the boot setting has changed"

apu trial-boot 0000:c3:00.0
check_cap trial-boot 64 "$(cap_for 64)" || fail "Limine already has the correct cap"
DUAL_BACKEND=1 check_cap trial-boot 64 "$(cap_for 64)" --rebuild || fail "boot repairs a missing cap while both loaders are managed"
[[ $(<"$tmp/trial-boot/cmdline/amd-gpu-memory.conf") == "$(cap_for 64)" ]] || fail "systemd-boot gets the cap too"
pass "a correct Limine setting does not hide a missing systemd-boot setting"

check_cap strix-halo 64 "$(cap_for 64)" || fail "the APU has a raised cap before a discrete GPU is added"
discrete strix-halo 0000:03:00.0
check_cap strix-halo 64 "" --rebuild || fail "adding a discrete AMD GPU restores the kernel default"
pass "boot removes a stale cap when a discrete AMD GPU appears"

printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/omarchy-notification-wait"
printf '#!/bin/bash\nprintf "%%s\\n" "$@"\n' >"$tmp/bin/omarchy-notification-send"
printf '#!/bin/bash\nprintf "s \\"%%s\\"\\n" "${FIRMWARE_SUPPORT:-yes}"\n' >"$tmp/bin/busctl"
chmod +x "$tmp/bin/omarchy-notification-wait" "$tmp/bin/omarchy-notification-send" "$tmp/bin/busctl"
mkdir -p "$tmp/home"
export PATH="$tmp/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" HOME="$tmp/home"
export OMARCHY_DMI_PATH="$tmp/dmi"
mkdir -p "$OMARCHY_DMI_PATH"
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
generic=$(omarchy-i18n gpu.memoryAuto)
grep -Fxq "$(omarchy-i18n gpu.memoryBody 96 128 32 "$generic")" <<<"$shown" || fail "the notice explains how much RAM the BIOS reserved"
grep -Fxq "$(omarchy-i18n gpu.memoryRestart)" <<<"$shown" || fail "supported firmware offers a restart"
pass "a 96 GiB APU carve-out shows the memory breakdown and offers to restart"

shown=$(FIRMWARE_SUPPORT=na notice strix-halo 0000:c3:00.0 32 98304)
grep -Fxq "$(omarchy-i18n gpu.memoryBody 96 128 32 "$generic") $(omarchy-i18n gpu.memoryBiosKey)" <<<"$shown" || fail "unsupported firmware shows the boot-key instructions"
! grep -Fxq "$(omarchy-i18n gpu.memoryRestart)" <<<"$shown" || fail "unsupported firmware has no restart button"
pass "the notice gives manual instructions when firmware cannot be restarted into setup"

printf 'AZW\n' >"$OMARCHY_DMI_PATH/sys_vendor"
printf 'AZW\n' >"$OMARCHY_DMI_PATH/board_vendor"
printf 'GTR Pro\n' >"$OMARCHY_DMI_PATH/product_name"
shown=$(notice strix-halo 0000:c3:00.0 32 98304)
beelink=$(omarchy-i18n gpu.memoryBeelink)
grep -Fxq "$(omarchy-i18n gpu.memoryBody 96 128 32 "$beelink")" <<<"$shown" || fail "a Beelink notice names the BIOS setting and its location"
pass "Beelink firmware gets its specific BIOS instructions"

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

shown=$(omarchy-notification-gpu-memory --retuned)
grep -Fxq "$(omarchy-i18n gpu.memoryRetunedTitle)" <<<"$shown" || fail "the restart notice is independent of the BIOS notice dismissal"

printf '#!/bin/bash\nprintf "%%s\\n" "${@: -1}" >"$PROMPT_LOG"\nexit "$CONFIRM_STATUS"\n' >"$tmp/bin/gum"
printf '#!/bin/bash\nprintf "%%s\\n" "$*"\n' >"$tmp/bin/omarchy"
chmod +x "$tmp/bin/gum" "$tmp/bin/omarchy"
export PROMPT_LOG="$tmp/prompt"
if CONFIRM_STATUS=1 omarchy-notification-gpu-memory --confirm >"$tmp/reboot"; then
  fail "cancelling the BIOS prompt exits without a reboot"
fi
[[ $(<"$PROMPT_LOG") == "$(omarchy-i18n gpu.memoryConfirm "$beelink" | fold -sw 70)" ]] || fail "the Beelink confirmation names the BIOS path"
[[ ! -s $tmp/reboot ]] || fail "cancelling the BIOS prompt calls no reboot command"
mkdir "$tmp/generic-dmi"
export OMARCHY_DMI_PATH="$tmp/generic-dmi"
[[ $(CONFIRM_STATUS=0 omarchy-notification-gpu-memory --confirm) == "system bios" ]] || fail "confirming the prompt runs the BIOS command"
[[ $(<"$PROMPT_LOG") == "$(omarchy-i18n gpu.memoryConfirm "$generic" | fold -sw 70)" ]] || fail "other firmware gets generic BIOS instructions"
pass "the restart action requires confirmation before running the BIOS command"

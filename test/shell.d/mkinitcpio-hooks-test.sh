#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_platform_fixtures "the composed mkinitcpio HOOKS"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

for platform in aarch64-apple aarch64-qualcomm aarch64 x86; do
  fake_platform "$test_tmp/platforms/$platform" "$platform"
done
# omarchy-settings without the runtime package: no detector on PATH.
mkdir -p "$test_tmp/platforms/no-detector/bin"
# A device tree naming both Apple and Qualcomm, which the detector refuses.
fake_platform "$test_tmp/platforms/contradiction" aarch64-apple
printf '%s\0' apple,j416c qcom,x1e80100 >"$test_tmp/platforms/contradiction/proc/device-tree/compatible"

etc="$test_tmp/etc"

omarchy_hooks="base udev omarchy-slim-hwdb keyboard autodetect omarchy-splash microcode modconf kms keymap consolefont block encrypt filesystems fsck omarchy-snapshot-overlay omarchy-restore"
omarchy_hooks_nvidia=${omarchy_hooks/ kms / omarchy-kms }
apple_hooks="base systemd omarchy-slim-hwdb plymouth autodetect microcode modconf kms keyboard sd-vconsole block filesystems fsck"
nvidia_modules="nvidia nvidia_modeset nvidia_uvm nvidia_drm"

# The kernel being built, as modinfo answers for it: KERNEL_MODULES names its
# modules (thunderbolt, as on x86 and Aurora, unless a case says otherwise) and
# KERNEL_BUILTINS the ones built in.
cat >"$test_tmp/modinfo" <<'SH'
#!/bin/bash
[[ $1 == -k && $2 == "$KERNELVERSION" && $3 == -F && $4 == filename ]] || exit 1
if [[ " ${KERNEL_MODULES-thunderbolt} " == *" $5 "* ]]; then
  printf '/usr/lib/modules/%s/kernel/%s.ko.zst\n' "$KERNELVERSION" "$5"
elif [[ " ${KERNEL_BUILTINS-} " == *" $5 "* ]]; then
  printf '(builtin)\n'
else
  exit 1
fi
SH
chmod +x "$test_tmp/modinfo"
# The system's tools, less the boot splash's runtime, which the baseline checks
# for before naming omarchy-splash, and less an installed Omarchy's commands:
# the host's sway, Quickshell or platform detector must not decide it. Every
# fixture has the runtime unless a case takes it away.
mkdir -p "$test_tmp/tools"
ln -s /usr/bin/* "$test_tmp/tools/"
rm -f "$test_tmp/tools/sway" "$test_tmp/tools/seatd-launch" "$test_tmp/tools/quickshell" "$test_tmp"/tools/omarchy-*
for fixture in "$test_tmp"/platforms/*; do
  cp "$test_tmp/modinfo" "$fixture/bin/"
  mkdir -p "$fixture/lib/omarchy-splash"
  printf '#!/bin/sh\n' >"$fixture/lib/omarchy-splash/omarchy-splashd"
  chmod +x "$fixture/lib/omarchy-splash/omarchy-splashd"
done

# mkinitcpio's stock mkinitcpio.conf, which the baseline replaces, plus every
# drop-in Omarchy ships.
new_etc() {
  rm -rf "$etc"
  mkdir -p "$etc/mkinitcpio.conf.d"
  cat >"$etc/mkinitcpio.conf" <<'CONF'
MODULES=()
BINARIES=()
FILES=()
HOOKS=(base systemd autodetect microcode modconf kms keyboard sd-vconsole block filesystems fsck)
CONF
  cp "$ROOT"/etc/mkinitcpio.conf.d/*.conf "$etc/mkinitcpio.conf.d/"
}

# $1 names the drop-in; stdin is its content.
drop_in() {
  cat >"$etc/mkinitcpio.conf.d/$1"
}

# mkinitcpio appends the drop-ins to mkinitcpio.conf in its own order and
# sources the result once. Do the same on a platform fixture and print what the
# image is built from. The drop-ins read /etc/vconsole.conf and
# /etc/systemd/system.conf.d/20-mount-events.conf, so point them at fixtures in
# $test_tmp (only cases that need a keyboard layout write $vconsole).
vconsole="$test_tmp/vconsole.conf"
mount_events="$test_tmp/20-mount-events.conf"
cp "$ROOT/etc/systemd/system.conf.d/20-mount-events.conf" "$mount_events"
compose() {
  local fixture="$test_tmp/platforms/$1" config="$test_tmp/buildconfig" conf
  local -a conf_files=()
  mapfile -d '' conf_files < <(LC_ALL=C.UTF-8 find "$etc/mkinitcpio.conf.d" -maxdepth 1 -xtype f -name '*.conf' -print0 |
    sed -z 's/.*\///' | LC_ALL=C.UTF-8 sort -zVu)
  cat -- "$etc/mkinitcpio.conf" >"$config"
  for conf in "${conf_files[@]}"; do
    cat -- "$etc/mkinitcpio.conf.d/$conf" >>"$config"
  done
  sed -i -e "s|/etc/vconsole.conf|$vconsole|g" \
    -e "s|/etc/systemd/system.conf.d/20-mount-events.conf|$mount_events|g" \
    -e "s|/usr/lib/omarchy-splash/omarchy-splashd|$fixture/lib/omarchy-splash/omarchy-splashd|g" "$config"

  local path="$fixture/bin:$ROOT/bin:$test_tmp/tools"
  [[ $1 != "no-detector" ]] || path="$fixture/bin:$test_tmp/tools"
  KERNELVERSION=6.99.0-test OMARCHY_PROC_ROOT="$fixture/proc" PATH="$path" "$BASH" -c '
    . "$1" || exit 1
    printf "HOOKS=%s\nMODULES=%s\nFILES=%s\n" "${HOOKS[*]}" "${MODULES[*]}" "${FILES[*]}"
  ' -- "$config"
}

assert_composed() {
  local description="$1" platform="$2" hooks="$3" modules="$4" files="$5"
  local expected actual
  expected=$(printf 'HOOKS=%s\nMODULES=%s\nFILES=%s\n' "$hooks" "$modules" "$files")
  actual=$(compose "$platform") || fail "$description" "the drop-ins do not source cleanly"
  [[ $actual == "$expected" ]] ||
    fail "$description" "expected:"$'\n'"$expected"$'\n'"actual:"$'\n'"$actual"
  pass "$description"
}

assert_hooks() {
  local description="$1" platform="$2" expected="$3" actual
  actual=$(compose "$platform") || fail "$description" "the drop-ins do not source cleanly"
  actual=$(sed -n 's/^HOOKS=//p' <<<"$actual")
  [[ $actual == "$expected" ]] ||
    fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  pass "$description"
}

# Each platform starts from its own baseline, whatever mkinitcpio.conf says.
new_etc
assert_hooks "Apple Silicon starts from the systemd baseline" aarch64-apple "$apple_hooks"
assert_hooks "plain aarch64 starts from the Omarchy baseline" aarch64 "$omarchy_hooks"
assert_hooks "x86 starts from the Omarchy baseline" x86 "$omarchy_hooks"
assert_hooks "without the detector the Omarchy baseline stays" no-detector "$omarchy_hooks"
rm "$test_tmp/platforms/x86/lib/omarchy-splash/omarchy-splashd"
assert_hooks "without the splash's daemon yet, Plymouth draws the prompt" x86 "${omarchy_hooks/omarchy-splash/plymouth}"
printf '#!/bin/sh\n' >"$test_tmp/platforms/x86/lib/omarchy-splash/omarchy-splashd"
chmod +x "$test_tmp/platforms/x86/lib/omarchy-splash/omarchy-splashd"

if composed=$(compose contradiction 2>"$test_tmp/contradiction.err"); then
  fail "a platform the detector cannot place stops the build" "composed: $composed"
fi
grep -q "contradictory platform identity" "$test_tmp/contradiction.err" ||
  fail "a platform the detector cannot place stops the build" "stderr: $(<"$test_tmp/contradiction.err")"
pass "a platform the detector cannot place stops the build"

# A Mac that set up its own initramfs before the Apple boot package keeps it:
# busybox encrypt unlocks through cryptdevice=, which sd-encrypt cannot parse,
# and the asahi hook carries the firmware. The asahi hook marks such a root off
# a Mac too. Busybox encrypt alone means nothing off Apple Silicon.
legacy_encrypted="base udev plymouth autodetect microcode modconf kms keyboard keymap consolefont block encrypt asahi filesystems fsck"
legacy_plain="base udev autodetect microcode modconf kms keyboard keymap consolefont block asahi filesystems fsck"
for legacy in "$legacy_encrypted" "$legacy_plain" "${legacy_encrypted/ asahi / }"; do
  new_etc
  sed -i "s/^HOOKS=.*/HOOKS=($legacy)/" "$etc/mkinitcpio.conf"
  assert_hooks "a Mac keeps its own HOOKS=($legacy)" aarch64-apple "$legacy"
done
new_etc
sed -i "s/^HOOKS=.*/HOOKS=($legacy_plain)/" "$etc/mkinitcpio.conf"
assert_hooks "an asahi root keeps its HOOKS off a Mac" aarch64 "$legacy_plain"
# A legacy GRUB Mac has the asahi hook right after base, where Asahi's images
# put it, and may run a runtime older than the detector.
legacy_grub="base asahi udev plymouth autodetect microcode modconf kms keyboard keymap consolefont block encrypt filesystems fsck"
for platform in aarch64-apple no-detector; do
  for legacy in "$legacy_grub" "${legacy_grub/ encrypt / }"; do
    new_etc
    sed -i "s/^HOOKS=.*/HOOKS=($legacy)/" "$etc/mkinitcpio.conf"
    assert_hooks "a legacy GRUB Mac keeps HOOKS=($legacy) ($platform)" "$platform" "$legacy"
  done
done
new_etc
sed -i "s/^HOOKS=.*/HOOKS=(base udev autodetect modconf block encrypt filesystems fsck)/" "$etc/mkinitcpio.conf"
assert_hooks "busybox encrypt off Apple Silicon still gets the Omarchy baseline" x86 "$omarchy_hooks"
new_etc
sed -i "s/^HOOKS=.*/HOOKS=(base udev autodetect modconf kms keyboard keymap consolefont block filesystems fsck)/" "$etc/mkinitcpio.conf"
assert_hooks "a Mac with a stock busybox line and no asahi hook gets the systemd baseline" aarch64-apple "$apple_hooks"

# A platform fragment sorts after the baseline and before omarchy_hooks.conf,
# as omarchy-mac-boot's 90- drop-ins do. Its hooks must reach the image.
new_etc
drop_in 90-platform-fragment.conf <<'CONF'
_fragment_hooks=()
for _fragment_hook in "${HOOKS[@]}"; do
  [[ $_fragment_hook == "filesystems" ]] && _fragment_hooks+=(platform-firmware)
  _fragment_hooks+=("$_fragment_hook")
done
HOOKS=("${_fragment_hooks[@]}" platform-late)
unset _fragment_hooks _fragment_hook
CONF
assert_hooks "a platform fragment's hooks survive on Apple Silicon" aarch64-apple \
  "base systemd omarchy-slim-hwdb plymouth autodetect microcode modconf kms keyboard sd-vconsole block platform-firmware filesystems fsck platform-late"
assert_hooks "a platform fragment's hooks survive on plain aarch64" aarch64 \
  "base udev omarchy-slim-hwdb keyboard autodetect omarchy-splash microcode modconf kms keymap consolefont block encrypt platform-firmware filesystems fsck omarchy-snapshot-overlay omarchy-restore platform-late"
assert_hooks "a platform fragment's hooks survive on x86" x86 \
  "base udev omarchy-slim-hwdb keyboard autodetect omarchy-splash microcode modconf kms keymap consolefont block encrypt platform-firmware filesystems fsck omarchy-snapshot-overlay omarchy-restore platform-late"

# The NVIDIA filter still runs after the fragment and swaps only kms for omarchy-kms.
drop_in nvidia.conf <<<"MODULES+=($nvidia_modules)"
assert_hooks "the NVIDIA filter keeps a platform fragment's hooks" x86 \
  "base udev omarchy-slim-hwdb keyboard autodetect omarchy-splash microcode modconf omarchy-kms keymap consolefont block encrypt platform-firmware filesystems fsck omarchy-snapshot-overlay omarchy-restore platform-late"

# Existing x86 configurations build the image they built before the baseline
# moved: the same HOOKS, MODULES and FILES.
new_etc
assert_composed "a machine without hardware drop-ins is unchanged" x86 \
  "$omarchy_hooks" "thunderbolt" ""

new_etc
drop_in nvidia.conf <<<"MODULES+=($nvidia_modules)"
assert_composed "early nvidia_drm swaps kms for omarchy-kms" x86 \
  "$omarchy_hooks_nvidia" "$nvidia_modules thunderbolt" ""

new_etc
drop_in nvidia.conf <<<"MODULES+=($nvidia_modules)"
drop_in omarchy_resume.conf <<<"HOOKS+=(resume)"
drop_in 99-omarchy-provisioning-key.conf <<<"FILES+=(/etc/omarchy/provisioning.key)"
assert_composed "NVIDIA with hibernation and a provisioning key keeps omarchy-kms" x86 \
  "$omarchy_hooks_nvidia resume" "$nvidia_modules thunderbolt" "/etc/omarchy/provisioning.key"

new_etc
drop_in apple-t2.conf <<<"MODULES+=(t2bce_vhci? usbhid hid_apple hid_generic xhci_pci xhci_hcd)"
assert_composed "a T2 Mac is unchanged" x86 \
  "$omarchy_hooks" "t2bce_vhci? usbhid hid_apple hid_generic xhci_pci xhci_hcd thunderbolt" ""

new_etc
drop_in macbook_spi_modules.conf <<<"MODULES=(applespi intel_lpss_pci spi_pxa2xx_platform)"
assert_composed "an SPI keyboard MacBook is unchanged" x86 \
  "$omarchy_hooks" "applespi intel_lpss_pci spi_pxa2xx_platform thunderbolt" ""

new_etc
drop_in nvidia.conf <<<"MODULES+=($nvidia_modules)"
drop_in surface_device_modules.conf <<<"MODULES=(pinctrl_tigerlake surface_aggregator surface_aggregator_registry surface_aggregator_hub surface_hid_core surface_hid surface_kbd intel_lpss_pci 8250_dw)"
assert_composed "a Surface keeps iGPU KMS via omarchy-kms even if nvidia.conf is present" x86 \
  "$omarchy_hooks_nvidia" "pinctrl_tigerlake surface_aggregator surface_aggregator_registry surface_aggregator_hub surface_hid_core surface_hid surface_kbd intel_lpss_pci 8250_dw thunderbolt" ""


# Snapdragon and other aarch64 machines build the same image as x86, whatever
# systemd line their mkinitcpio.conf starts from.
for platform in aarch64; do
  new_etc
  drop_in omarchy_resume.conf <<<"HOOKS+=(resume)"
  drop_in 99-omarchy-provisioning-key.conf <<<"FILES+=(/etc/omarchy/provisioning.key)"
  assert_composed "$platform with hibernation and a provisioning key is unchanged" "$platform" \
    "$omarchy_hooks resume" "thunderbolt" "/etc/omarchy/provisioning.key"
done

# A Snapdragon laptop's internal keyboard on I2C needs the I2C HID transport
# at the disk unlock prompt; mkinitcpio's keyboard hook adds only hid-*. It is
# early-loaded where the detector calls the machine Snapdragon and the kernel
# builds it as a module, and nowhere else.
new_etc
KERNEL_MODULES="thunderbolt i2c-hid-of" assert_composed "a Snapdragon laptop early-loads i2c-hid-of for its keyboard" aarch64-qualcomm \
  "$omarchy_hooks" "i2c-hid-of thunderbolt" ""
new_etc
KERNEL_MODULES="thunderbolt i2c-hid-of" assert_composed "a machine without a device tree leaves i2c-hid-of out" x86 \
  "$omarchy_hooks" "thunderbolt" ""
new_etc
KERNEL_MODULES="thunderbolt i2c-hid-of" assert_composed "a device-tree machine that isn't Snapdragon leaves i2c-hid-of out" aarch64 \
  "$omarchy_hooks" "thunderbolt" ""
new_etc
KERNEL_MODULES="thunderbolt i2c-hid-of" assert_composed "without the runtime's detector i2c-hid-of stays out" no-detector \
  "$omarchy_hooks" "thunderbolt" ""
new_etc
KERNEL_MODULES="thunderbolt i2c-hid-of" assert_composed "an Apple Silicon Mac leaves i2c-hid-of out" aarch64-apple \
  "$apple_hooks" "thunderbolt" "$mount_events"
new_etc
KERNEL_MODULES="thunderbolt" KERNEL_BUILTINS="i2c-hid-of" assert_composed "a kernel with i2c-hid-of built in leaves it out" aarch64-qualcomm \
  "$omarchy_hooks" "thunderbolt" ""

# thunderbolt is early-loaded only where the kernel builds it as a module. A
# systemd initramfs writes MODULES into modules-load.d as they are, so neither
# an optional thunderbolt? nor a module the kernel lacks may reach it.
new_etc
assert_composed "Apple Silicon early-loads the Aurora kernel's thunderbolt module" aarch64-apple \
  "$apple_hooks" "thunderbolt" "$mount_events"
new_etc
KERNEL_MODULES="" assert_composed "a plain aarch64 kernel without thunderbolt leaves it out" aarch64 \
  "$omarchy_hooks" "" ""
new_etc
KERNEL_MODULES="" KERNEL_BUILTINS=thunderbolt assert_composed "a kernel with thunderbolt built in leaves it out" x86 \
  "$omarchy_hooks" "" ""

# Apple Silicon's boot package ships mkinitcpio drop-ins 90- to 94- that sort
# after the HOOKS baseline and add the Asahi firmware and systemd unlock hooks
# to it. The fixtures match omarchy-mac-boot/files/etc/mkinitcpio.conf.d in
# omacom/omarchy-mac-pkgs (MIT): 91- to 94- from 4399105 and 90-omarchy-mac.conf
# from 072fae3. The encryption drop-in leaves a line carrying busybox encrypt
# alone, since that is a Mac unlocked through cryptdevice=, so the baseline must
# give a Mac the systemd line. No kernel modules here: the HID drop-in adds
# only what modinfo finds.
mac_plymouth_hook="$test_tmp/plymouth-hook"
touch "$mac_plymouth_hook"

mac_etc() {
  new_etc
  cp "$ROOT"/test/shell.d/fixtures/omarchy-mac-boot-mkinitcpio/*.conf "$etc/mkinitcpio.conf.d/"
  sed -i "s|/usr/lib/initcpio/install/plymouth|$mac_plymouth_hook|g" \
    "$etc/mkinitcpio.conf.d"/*.conf
  sed -i "s/^HOOKS=.*/HOOKS=($1)/" "$etc/mkinitcpio.conf"
}

mac_files() {
  KERNEL_MODULES="" compose aarch64-apple | sed -n 's/^FILES=//p'
}

# The HOOKS the M1 Pro builds its encrypted image from today.
mac_hooks="base systemd omarchy-slim-hwdb plymouth autodetect microcode modconf kms keyboard sd-vconsole block asahi omarchy-vendorfw omarchy-mac-encrypt sd-encrypt filesystems fsck"
alarm_systemd="base systemd autodetect microcode modconf kms keyboard sd-vconsole block filesystems fsck"
alarm_busybox="base udev autodetect microcode modconf kms keyboard keymap consolefont block filesystems fsck"

printf 'KEYMAP=us\nXKBLAYOUT=us\n' >"$vconsole"
mac_etc "$alarm_systemd"
KERNEL_MODULES="" assert_hooks "a Mac keeps its firmware and systemd unlock hooks" aarch64-apple "$mac_hooks"
[[ $(mac_files) == *"$vconsole"* ]] || fail "a Latin layout reaches the Mac image" "FILES=$(mac_files)"
pass "a Latin layout reaches the Mac image"
mac_etc "$alarm_busybox"
KERNEL_MODULES="" assert_hooks "a Mac whose mkinitcpio.conf has the busybox line gets the same hooks" aarch64-apple "$mac_hooks"

printf 'KEYMAP=ru\nXKBLAYOUT=ru\n' >"$vconsole"
mac_etc "$alarm_systemd"
KERNEL_MODULES="" assert_hooks "a non-Latin layout keeps the Mac prompt on the US map" aarch64-apple "${mac_hooks/ sd-vconsole / }"
[[ $(mac_files) != *vconsole* ]] || fail "a non-Latin layout stays out of the Mac image" "FILES=$(mac_files)"
pass "a non-Latin layout stays out of the Mac image"

# A Mac that unlocks through cryptdevice= keeps its busybox line, drop-ins and all.
printf 'KEYMAP=us\nXKBLAYOUT=us\n' >"$vconsole"
mac_etc "$legacy_encrypted"
KERNEL_MODULES="" assert_hooks "a busybox encrypt Mac keeps its own line with the Apple drop-ins" aarch64-apple "$legacy_encrypted"

legacy_encrypted_no_asahi="${legacy_encrypted/ asahi / }"
mac_etc "$legacy_encrypted_no_asahi"
KERNEL_MODULES="" assert_hooks "a busybox encrypt Mac without asahi still gains asahi and omarchy-vendorfw before filesystems" aarch64-apple \
  "${legacy_encrypted_no_asahi/ filesystems / asahi omarchy-vendorfw filesystems }"

# An Asahi Arch Linux ARM install (omacom/omarchy-mac-pkgs#65) carries early
# asahi without busybox encrypt; 90-omarchy-mac.conf still pairs asahi with
# omarchy-vendorfw once before encryption/filesystems, and late/existing hooks
# normalize to the same layout. 00-omarchy-hooks.conf preserves an asahi line,
# so 93-omarchy-mac-plymouth adds plymouth when the plymouth hook is installed.
mac_asahi_hooks="${mac_hooks/ omarchy-slim-hwdb / }"
alarm_asahi="base asahi udev autodetect microcode modconf kms keyboard keymap consolefont block filesystems fsck"
mac_etc "$alarm_asahi"
KERNEL_MODULES="" assert_hooks "an Asahi ALARM Mac with early asahi gets asahi and omarchy-vendorfw before encryption" aarch64-apple "$mac_asahi_hooks"
rm -f "$mac_plymouth_hook"
mac_etc "$alarm_asahi"
KERNEL_MODULES="" assert_hooks "an Asahi ALARM Mac without plymouth still gets asahi and omarchy-vendorfw before encryption" aarch64-apple "${mac_asahi_hooks/ plymouth / }"
touch "$mac_plymouth_hook"

late_asahi="base systemd autodetect microcode modconf kms keyboard sd-vconsole block filesystems asahi fsck"
mac_etc "$late_asahi"
KERNEL_MODULES="" assert_hooks "a Mac with late asahi normalizes asahi and omarchy-vendorfw once before encryption" aarch64-apple "$mac_asahi_hooks"

existing_sd_encrypt="base systemd asahi autodetect microcode modconf kms keyboard sd-vconsole block sd-encrypt filesystems fsck"
mac_etc "$existing_sd_encrypt"
KERNEL_MODULES="" assert_hooks "a Mac with asahi and sd-encrypt gets omarchy-vendorfw before encryption" aarch64-apple "$mac_asahi_hooks"

# omarchy-kms drops unbound xe from autodetected images when i915 is bound,
# unless xe.force_probe is configured for the next boot.
run_omarchy_kms() {
  local sys_root="$1" image_kind="$2" etc_root="$3" kms_root="${4:-}"
  OMARCHY_SYS_ROOT="$sys_root" OMARCHY_ETC_ROOT="$etc_root" OMARCHY_KMS_ROOT="$kms_root" KERNELVERSION=6.99.0-test "$BASH" -c '
    set -euo pipefail
    declare -A _autodetect_cache=()
    if [[ $2 == "autodetect" ]]; then
      _autodetect_cache=([i915]=1 [xe]=1)
    fi
    add_checked_modules() { printf "%s\n" "$*"; }
    add_checked_modules_from_symbol() { :; }
    . "$1"
    build
  ' -- "$ROOT/etc/initcpio/install/omarchy-kms" "$image_kind"
}

assert_omarchy_kms_filter() {
  local description="$1" sys_root="$2" expected="$3" image_kind="${4:-autodetect}" etc_root="${5-$kms_etc}" kms_root="${6:-}" actual
  actual=$(run_omarchy_kms "$sys_root" "$image_kind" "$etc_root" "$kms_root") || fail "$description" "omarchy-kms build failed"
  [[ $actual == "-f $expected /drivers/(char/agp|gpu/drm)/" ]] ||
    fail "$description" "expected filter: $expected"$'\n'"actual args:     $actual"
  pass "$description"
}

kms_sys="$test_tmp/kms-sys"
kms_etc="$test_tmp/kms-etc"
mkdir -p "$kms_etc"

rm -rf "$kms_sys"
mkdir -p "$kms_sys/devices/pci0000:00/0000:00:02.0" "$kms_sys/bus/pci/drivers/i915" "$kms_sys/bus/pci/drivers/xe"
ln -s "$kms_sys/devices/pci0000:00/0000:00:02.0" "$kms_sys/bus/pci/drivers/i915/0000:00:02.0"
touch "$kms_sys/bus/pci/drivers/xe"/{bind,module,uevent,unbind}
assert_omarchy_kms_filter "omarchy-kms excludes unbound xe when i915 is bound" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova|xe)/'
assert_omarchy_kms_filter "omarchy-kms keeps xe in generic images even when i915 is bound" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/' generic

# Switching from i915 to xe for the next boot keeps xe in the rebuilt image.
rm -rf "$kms_etc"
mkdir -p "$kms_etc/cmdline.d"
printf 'i915.force_probe=!9a60 xe.force_probe=9a60\n' >"$kms_etc/cmdline.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms keeps xe when /etc/cmdline.d configures xe.force_probe" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/'

rm -rf "$kms_etc"
mkdir -p "$kms_etc/cmdline.d" "$kms_etc/limine-entry-tool.d"
printf '# xe.force_probe=9a60\nxe.force_probe=!9a60\n' >"$kms_etc/cmdline.d/xe.conf"
printf '# KERNEL_CMDLINE[default]+=" xe.force_probe=9a60"\nKERNEL_CMDLINE[default]+=" xe.force_probe=!9a60" # xe.force_probe=9a60\n' >"$kms_etc/limine-entry-tool.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms still excludes unbound xe when xe.force_probe is negated or commented" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova|xe)/'

rm -rf "$kms_etc"
mkdir -p "$kms_etc/limine-entry-tool.d"
printf 'KERNEL_CMDLINE[default]+=" i915.force_probe=!9a60 xe.force_probe=*"\n' >"$kms_etc/limine-entry-tool.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms keeps xe when /etc/limine-entry-tool.d configures xe.force_probe=*" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/'

rm -rf "$kms_etc"
mkdir -p "$kms_etc/default"
printf 'KERNEL_CMDLINE[default]="xe.force_probe=9a60"\n' >"$kms_etc/default/limine"
assert_omarchy_kms_filter "omarchy-kms keeps xe when /etc/default/limine configures xe.force_probe" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/'

rm -rf "$kms_etc"
mkdir -p "$kms_etc/modprobe.d"
printf 'options xe force_probe=9a60\n' >"$kms_etc/modprobe.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms keeps xe when /etc/modprobe.d configures xe force_probe" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/'

rm -rf "$kms_etc"
mkdir -p "$kms_etc/modprobe.d"
printf 'options xe \\\n  force_probe=9a60\n' >"$kms_etc/modprobe.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms keeps xe when modprobe.d uses backslash line continuation" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/'

rm -rf "$kms_etc"
mkdir -p "$kms_etc/modprobe.d"
printf '# options xe \\\noptions xe force_probe=9a60\noptions xe \\\\\nforce_probe=9a60\noptions xe force_probe=!9a60\noptions i915 force_probe=9a60\n' >"$kms_etc/modprobe.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms still excludes unbound xe when modprobe.d negates, comments, or does not continue force_probe" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova|xe)/'

kms_root="$test_tmp/kms-root"
rm -rf "$kms_root"
mkdir -p "$kms_root/usr/lib/modprobe.d"
printf 'options xe \\\n  force_probe=9a60\n' >"$kms_root/usr/lib/modprobe.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms keeps xe when /usr/lib/modprobe.d configures xe force_probe" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/' autodetect "" "$kms_root"

mkdir -p "$kms_root/run/modprobe.d"
ln -s /dev/null "$kms_root/run/modprobe.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms keeps xe when a runtime mask is absent from the initramfs" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/' autodetect "" "$kms_root"
rm -f "$kms_root/run/modprobe.d/xe.conf"

mkdir -p "$kms_root/etc/modprobe.d"
ln -s /dev/null "$kms_root/etc/modprobe.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms excludes unbound xe when /etc/modprobe.d masks /usr/lib/modprobe.d with /dev/null" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova|xe)/' autodetect "" "$kms_root"

rm -f "$kms_root/etc/modprobe.d/xe.conf"
printf 'options xe force_probe=!9a60\n' >"$kms_root/etc/modprobe.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms excludes unbound xe when /etc/modprobe.d shadows /usr/lib/modprobe.d with same basename" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova|xe)/' autodetect "" "$kms_root"

rm -rf "$kms_root"
mkdir -p "$kms_root/run/modprobe.d"
printf 'options xe force_probe=9a60\n' >"$kms_root/run/modprobe.d/xe.conf"
assert_omarchy_kms_filter "omarchy-kms keeps xe when /run/modprobe.d configures xe force_probe" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/' autodetect "" "$kms_root"

rm -rf "$kms_etc"
mkdir -p "$kms_etc"

rm -rf "$kms_sys/bus/pci/drivers/xe"
assert_omarchy_kms_filter "omarchy-kms excludes xe when i915 is bound and xe is not loaded" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova|xe)/'

mkdir -p "$kms_sys/devices/pci0000:00/0000:03:00.0" "$kms_sys/bus/pci/drivers/xe"
ln -s "$kms_sys/devices/pci0000:00/0000:03:00.0" "$kms_sys/bus/pci/drivers/xe/0000:03:00.0"
assert_omarchy_kms_filter "omarchy-kms keeps xe when both i915 and xe have bound PCI devices" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/'

rm -rf "$kms_sys/bus/pci/drivers/i915"
assert_omarchy_kms_filter "omarchy-kms keeps xe when xe is bound" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/'

rm -rf "$kms_sys"
mkdir -p "$kms_sys"
assert_omarchy_kms_filter "omarchy-kms keeps xe in a chroot or image build without bound i915" \
  "$kms_sys" '/drivers/gpu/drm/(nouveau|nova)/'

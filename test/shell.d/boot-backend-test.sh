#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-boot-backend names the loader whose boot images Omarchy keeps: the
# switch's phase once there is one, omarchy-boot-systemd on a machine installed
# with systemd-boot, and Limine's entry tool otherwise.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin" "$tmp/sys" "$tmp/store"
# Only the tools the script uses, so this machine's own boot loader stays out.
for tool in bash cat sed tail; do
  ln -s "$(command -v "$tool")" "$tmp/sys/$tool"
done
ln -s "$ROOT/bin/omarchy-cmd-present" "$tmp/sys/omarchy-cmd-present"
# Not an Apple Silicon Mac, until the Mac case below says otherwise.
printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/omarchy-hw-aarch64-apple"
chmod +x "$tmp/bin/omarchy-hw-aarch64-apple"

backend() {
  env PATH="$tmp/bin:$tmp/sys" OMARCHY_BOOT_STORE="$tmp/store" \
    OMARCHY_BOOT_SYSTEMD_MARKER="$tmp/marker" "$ROOT/bin/omarchy-boot-backend" "$@" | paste -sd' ' -
}

[[ $(backend) == none ]] || fail "a machine with no boot tooling has none" "$(backend)"

printf '#!/bin/bash\n' >"$tmp/bin/limine-entry-tool"
chmod +x "$tmp/bin/limine-entry-tool"
[[ $(backend) == limine ]] || fail "a Limine machine has limine" "$(backend)"
pass "a machine with Limine's entry tool and no switch boots Limine"

echo 'phase=trial' >"$tmp/store/state"
[[ $(backend) == limine && $(backend --managed) == "limine systemd-boot" ]] ||
  fail "a switch on trial keeps both loaders current" "$(backend) / $(backend --managed)"
echo 'phase=promoted' >"$tmp/store/state"
[[ $(backend) == systemd-boot && $(backend --managed) == "limine systemd-boot" ]] ||
  fail "a promoted switch boots systemd-boot and keeps Limine, its fallback, current" "$(backend) / $(backend --managed)"
echo 'phase=active' >"$tmp/store/state"
[[ $(backend) == systemd-boot && $(backend --managed) == systemd-boot ]] || fail "a finished switch boots systemd-boot"
pass "the switch's phase decides while there is one"

rm "$tmp/store/state"

# An Apple Silicon Mac has Limine's tools from its boot package, and boots
# Limine only once it carries the gate marker.
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/omarchy-hw-aarch64-apple"
chmod +x "$tmp/bin/omarchy-hw-aarch64-apple"
[[ $(OMARCHY_LIMINE_GATE="$tmp/limine.enabled" backend) == none ]] ||
  fail "a Mac that has not activated Limine has none" "$(OMARCHY_LIMINE_GATE="$tmp/limine.enabled" backend)"
touch "$tmp/limine.enabled"
[[ $(OMARCHY_LIMINE_GATE="$tmp/limine.enabled" backend) == limine ]] ||
  fail "a Mac that activated Limine has limine" "$(OMARCHY_LIMINE_GATE="$tmp/limine.enabled" backend)"

ln -s "$ROOT/bin/omarchy-boot-backend" "$tmp/bin/omarchy-boot-backend"
cat >"$tmp/bin/sudo" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$SUDO_LOG"
# Passwordless sudo still rejects -v with verifypw=all.
# cp-defaults fails only copying the shipped template, so the backup copy
# ahead of it still runs and the template failure path stays covered.
if [[ ${FAIL_SUDO:-} == "cp-defaults" && $1 == "cp" && "$*" == *"default/limine/limine.conf"* ]]; then
  exit 1
fi
# cp-partial-backup truncates the staged backup copy and fails, modelling
# a short ESP write while backing up: the previous backup must survive
# because only its staging file was written.
if [[ ${FAIL_SUDO:-} == "cp-partial-backup" && $1 == "cp" && "${@: -1}" == *".bak.omarchy-refresh.new" ]]; then
  printf 'partial backup\n' >"${@: -1}"
  exit 1
fi
# cp-partial truncates the staged template copy and fails, modelling a
# short write to the ESP: the live menu must survive because only the
# staging file was written. The backup destination also ends in
# .omarchy-refresh.new, so exclude it here or this case would fail during
# the backup copy above and never reach the template write.
if [[ ${FAIL_SUDO:-} == "cp-partial" && $1 == "cp" && "${@: -1}" == *".omarchy-refresh.new" && "${@: -1}" != *".bak.omarchy-refresh.new" ]]; then
  printf 'partial menu\n' >"${@: -1}"
  exit 1
fi
# sync-esp fails only the ESP flush after the template rename (the second
# ESP sync of a run, after the backup publish flush), modelling a flush
# failure during publish: recovery must restore the previous menu.
if [[ ${FAIL_SUDO:-} == "sync-esp" && $1 == "sync" && "${@: -1}" != *".omarchy-refresh.new" ]]; then
  esp_syncs=0
  while IFS= read -r line; do
    if [[ $line == "sync -f "* && $line != *"omarchy-refresh"* ]]; then
      esp_syncs=$((esp_syncs + 1))
    fi
  done <"$SUDO_LOG"
  if (( esp_syncs >= 2 )); then
    exit 1
  fi
fi
[[ $1 != "-v" && ${FAIL_SUDO:-} != "all" && ${FAIL_SUDO:-} != "$1" ]] || exit 1
if [[ $1 == "sed" ]]; then
  exec /usr/bin/sed "${@:2}"
fi
# Real-filesystem cases run the file commands for real under the fixture ESP;
# the log-only cases below keep stubbing the hard-coded /boot paths.
if [[ -n ${OMARCHY_TEST_TMP:-} ]]; then
  case "$*" in
    *"$OMARCHY_TEST_TMP"*)
      case $1 in
        test|cp|mv|sync|cmp|rm) exec "/usr/bin/$1" "${@:2}" ;;
      esac
      ;;
  esac
fi
if [[ $1 == "test" ]]; then
  [[ $3 == "/boot/limine.conf" && ${LIMINE_CONF:-present} == "present" ]] ||
    [[ -n ${OMARCHY_LIMINE_DEFAULTS:-} && $3 == "$OMARCHY_LIMINE_DEFAULTS" ]]
fi
STUB
chmod +x "$tmp/bin/sudo"

refresh_limine() {
  : >"$tmp/sudo.log"
  PATH="$tmp/bin:$tmp/sys" OMARCHY_BOOT_STORE="$tmp/store" OMARCHY_BOOT_SYSTEMD_MARKER="$tmp/marker" \
    OMARCHY_LIMINE_GATE="$1" OMARCHY_PATH="$ROOT" SUDO_LOG="$tmp/sudo.log" OMARCHY_LIMINE_DEFAULTS="${OMARCHY_LIMINE_DEFAULTS:-}" OMARCHY_TEST_TMP="$tmp" \
    "$ROOT/bin/omarchy-refresh-limine" >"$tmp/refresh.out" 2>&1
}

refresh_limine "$tmp/inactive"
[[ ! -s $tmp/sudo.log ]] || fail "Limine refresh leaves boot files alone before activation" "$(<"$tmp/sudo.log")"
refresh_limine "$tmp/limine.enabled"
grep -Fxq 'cp -T /boot/limine.conf /boot/limine.conf.bak.omarchy-refresh.new' "$tmp/sudo.log" || fail "Limine refresh stages the backup beside the previous backup"
grep -Fxq 'cmp -s /boot/limine.conf /boot/limine.conf.bak.omarchy-refresh.new' "$tmp/sudo.log" || fail "Limine refresh verifies the staged backup"
grep -Fxq 'mv -f /boot/limine.conf.bak.omarchy-refresh.new /boot/limine.conf.bak' "$tmp/sudo.log" || fail "Limine refresh renames the staged backup into place"
grep -Fxq "cp $ROOT/default/limine/limine.conf /boot/limine.conf.omarchy-refresh.new" "$tmp/sudo.log" || fail "Limine refresh stages the default config beside the live menu"
grep -Fxq "cmp -s $ROOT/default/limine/limine.conf /boot/limine.conf.omarchy-refresh.new" "$tmp/sudo.log" || fail "Limine refresh verifies the staged config"
grep -Fxq 'mv -f /boot/limine.conf.omarchy-refresh.new /boot/limine.conf' "$tmp/sudo.log" || fail "Limine refresh renames the staged config into place"
grep -Fxq 'limine-update' "$tmp/sudo.log" && grep -Fxq 'limine-snapper-sync' "$tmp/sudo.log" || fail "Limine refresh updates the active loader"
[[ $(grep -c '^sync -f /boot$' "$tmp/sudo.log") == 3 ]] || fail "Limine refresh flushes the ESP after regenerating entries" "$(<"$tmp/sudo.log")"
pass "Limine refresh only updates the active loader"

if FAIL_SUDO=all refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when sudo is denied"
fi
[[ $(<"$tmp/sudo.log") == "true" ]] && ! grep -Fq 'Resetting limine config' "$tmp/refresh.out" ||
  fail "Limine refresh stops at the first failed authorization" "$(<"$tmp/sudo.log")"
pass "Limine refresh stops immediately when sudo is denied"

if FAIL_SUDO=findmnt refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when the ESP is not mounted"
fi
grep -Fxq 'findmnt --mountpoint /boot' "$tmp/sudo.log" &&
  ! grep -Eq '^(cp|mv) ' "$tmp/sudo.log" &&
  ! grep -Eq '^(limine-update|limine-snapper-sync)$' "$tmp/sudo.log" ||
  fail "Limine refresh refuses to write through an unmounted ESP" "$(<"$tmp/sudo.log")"
pass "Limine refresh refuses to write through an unmounted ESP"
unset FAIL_SUDO

LIMINE_CONF=missing refresh_limine "$tmp/limine.enabled"
! grep -Fxq 'cp -T /boot/limine.conf /boot/limine.conf.bak.omarchy-refresh.new' "$tmp/sudo.log" &&
  ! grep -Fxq 'mv -f /boot/limine.conf.bak.omarchy-refresh.new /boot/limine.conf.bak' "$tmp/sudo.log" &&
  grep -Fxq "cp $ROOT/default/limine/limine.conf /boot/limine.conf.omarchy-refresh.new" "$tmp/sudo.log" ||
  fail "Limine refresh restores a missing config without trying to back it up" "$(<"$tmp/sudo.log")"
pass "Limine refresh restores a missing config"

LIMINE_CONF=present
printf 'ESP_PATH="/boot/efi"\n' >"$tmp/limine-defaults"
OMARCHY_LIMINE_DEFAULTS="$tmp/limine-defaults" refresh_limine "$tmp/limine.enabled"
grep -Fxq "cp $ROOT/default/limine/limine.conf /boot/efi/limine.conf.omarchy-refresh.new" "$tmp/sudo.log" ||
  fail "Limine refresh targets the ESP configured in /etc/default/limine" "$(<"$tmp/sudo.log")"
printf '  ESP_PATH="/boot/efi"\n' >"$tmp/limine-defaults"
OMARCHY_LIMINE_DEFAULTS="$tmp/limine-defaults" refresh_limine "$tmp/limine.enabled"
grep -Fxq "cp $ROOT/default/limine/limine.conf /boot/efi/limine.conf.omarchy-refresh.new" "$tmp/sudo.log" ||
  fail "Limine refresh targets the ESP from an indented ESP_PATH line" "$(<"$tmp/sudo.log")"
pass "Limine refresh targets the configured ESP"
unset OMARCHY_LIMINE_DEFAULTS

if FAIL_SUDO=limine-update refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when limine-update fails"
fi
[[ $(grep -c '^limine-update$' "$tmp/sudo.log") == 2 ]] &&
  grep -Fxq 'cp -T /boot/limine.conf.bak /boot/limine.conf.omarchy-refresh.new' "$tmp/sudo.log" &&
  grep -Fxq 'mv -f /boot/limine.conf.omarchy-refresh.new /boot/limine.conf' "$tmp/sudo.log" ||
  fail "Limine refresh restores the backup and regenerates entries after a failed update" "$(<"$tmp/sudo.log")"
pass "Limine refresh regenerates the config after a failed limine-update"

if FAIL_SUDO=sync-esp refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when the publish flush fails"
fi
grep -Fxq 'mv -f /boot/limine.conf.omarchy-refresh.new /boot/limine.conf' "$tmp/sudo.log" &&
  grep -Fxq 'cp -T /boot/limine.conf.bak /boot/limine.conf.omarchy-refresh.new' "$tmp/sudo.log" &&
  [[ $(grep -c '^mv -f /boot/limine.conf.omarchy-refresh.new /boot/limine.conf$' "$tmp/sudo.log") == 2 ]] &&
  ! grep -Fxq 'limine-update' "$tmp/sudo.log" ||
  fail "Limine refresh restores the backup when the publish flush fails" "$(<"$tmp/sudo.log")"
pass "Limine refresh restores the backup when the publish flush fails"

if FAIL_SUDO=limine-snapper-sync refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when limine-snapper-sync fails"
fi
[[ $(grep -c '^limine-update$' "$tmp/sudo.log") == 1 ]] &&
  [[ $(grep -c '^mv -f /boot/limine.conf.omarchy-refresh.new /boot/limine.conf$' "$tmp/sudo.log") == 1 ]] ||
  fail "Limine refresh keeps the regenerated config after a failed snapper sync" "$(<"$tmp/sudo.log")"
pass "Limine refresh keeps the updated config when the snapper sync fails"
unset FAIL_SUDO

if FAIL_SUDO=cp-defaults refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when the config copy fails"
fi
grep -Fxq 'cp -T /boot/limine.conf /boot/limine.conf.bak.omarchy-refresh.new' "$tmp/sudo.log" &&
  grep -Fxq 'mv -f /boot/limine.conf.bak.omarchy-refresh.new /boot/limine.conf.bak' "$tmp/sudo.log" &&
  grep -Fxq "cp $ROOT/default/limine/limine.conf /boot/limine.conf.omarchy-refresh.new" "$tmp/sudo.log" &&
  ! grep -Fxq 'mv -f /boot/limine.conf.omarchy-refresh.new /boot/limine.conf' "$tmp/sudo.log" &&
  ! grep -Eq '^(limine-update|limine-snapper-sync)$' "$tmp/sudo.log" ||
  fail "Limine refresh stops after a failed copy" "$(<"$tmp/sudo.log")"
pass "Limine refresh stops after a failed copy"

if FAIL_SUDO=cp refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when the backup copy fails"
fi
grep -Fxq 'cp -T /boot/limine.conf /boot/limine.conf.bak.omarchy-refresh.new' "$tmp/sudo.log" &&
  ! grep -Fxq 'mv -f /boot/limine.conf.bak.omarchy-refresh.new /boot/limine.conf.bak' "$tmp/sudo.log" &&
  ! grep -Fxq "cp $ROOT/default/limine/limine.conf /boot/limine.conf.omarchy-refresh.new" "$tmp/sudo.log" &&
  ! grep -Fxq 'mv -f /boot/limine.conf.omarchy-refresh.new /boot/limine.conf' "$tmp/sudo.log" &&
  ! grep -Eq '^(limine-update|limine-snapper-sync)$' "$tmp/sudo.log" ||
  fail "Limine refresh stops after a failed backup copy" "$(<"$tmp/sudo.log")"
pass "Limine refresh stops after a failed backup copy"

# Real-filesystem staging proof on a fixture ESP: a successful refresh
# installs the template and keeps the old menu as backup, while a partial
# staged copy leaves the live menu exactly as it was.
unset FAIL_SUDO
mkdir -p "$tmp/esp"
printf 'old menu\n' >"$tmp/esp/limine.conf"
printf 'ESP_PATH="%s"\n' "$tmp/esp" >"$tmp/limine-defaults"
OMARCHY_LIMINE_DEFAULTS="$tmp/limine-defaults" refresh_limine "$tmp/limine.enabled"
cmp -s "$ROOT/default/limine/limine.conf" "$tmp/esp/limine.conf" ||
  fail "staged Limine refresh installs the template on a real ESP" "$(cat "$tmp/refresh.out")"
grep -qx 'old menu' "$tmp/esp/limine.conf.bak" ||
  fail "staged Limine refresh backs up the old menu on a real ESP"
[[ ! -e $tmp/esp/limine.conf.omarchy-refresh.new ]] ||
  fail "staged Limine refresh leaves its staging file behind"
[[ ! -e $tmp/esp/limine.conf.bak.omarchy-refresh.new ]] ||
  fail "staged Limine refresh leaves its backup staging file behind"
pass "Limine refresh stages and renames the template on a real ESP"

printf 'old menu\n' >"$tmp/esp/limine.conf"
if OMARCHY_LIMINE_DEFAULTS="$tmp/limine-defaults" FAIL_SUDO=cp-partial refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when the staged copy is partial"
fi
[[ $(<"$tmp/esp/limine.conf") == "old menu" ]] ||
  fail "a partial staged copy leaves the live menu unchanged" "$(cat "$tmp/esp/limine.conf")"
[[ ! -e $tmp/esp/limine.conf.omarchy-refresh.new ]] ||
  fail "a partial staged copy cleans up its staging file"
! grep -Fxq 'limine-update' "$tmp/sudo.log" ||
  fail "a partial staged copy never rebuilds the loader" "$(<"$tmp/sudo.log")"
pass "a partial staged copy leaves the live menu unchanged"

printf 'old menu\n' >"$tmp/esp/limine.conf"
printf 'previous backup\n' >"$tmp/esp/limine.conf.bak"
if OMARCHY_LIMINE_DEFAULTS="$tmp/limine-defaults" FAIL_SUDO=cp-partial-backup refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when the staged backup copy is partial"
fi
[[ $(<"$tmp/esp/limine.conf") == "old menu" ]] ||
  fail "a partial staged backup copy leaves the live menu unchanged" "$(cat "$tmp/esp/limine.conf")"
[[ $(<"$tmp/esp/limine.conf.bak") == "previous backup" ]] ||
  fail "a partial staged backup copy leaves the previous backup unchanged" "$(cat "$tmp/esp/limine.conf.bak")"
[[ ! -e $tmp/esp/limine.conf.omarchy-refresh.new && ! -e $tmp/esp/limine.conf.bak.omarchy-refresh.new ]] ||
  fail "a partial staged backup copy cleans up its staging files"
! grep -Fxq 'limine-update' "$tmp/sudo.log" ||
  fail "a partial staged backup copy never rebuilds the loader" "$(<"$tmp/sudo.log")"
pass "a partial staged backup copy leaves the previous backup unchanged"

printf 'old menu\n' >"$tmp/esp/limine.conf"
printf 'previous backup\n' >"$tmp/esp/limine.conf.bak"
if OMARCHY_LIMINE_DEFAULTS="$tmp/limine-defaults" FAIL_SUDO=sync-esp refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when the publish flush fails"
fi
[[ $(<"$tmp/esp/limine.conf") == "old menu" ]] ||
  fail "a failed publish flush restores the previous menu" "$(cat "$tmp/esp/limine.conf")"
[[ ! -e $tmp/esp/limine.conf.omarchy-refresh.new && ! -e $tmp/esp/limine.conf.bak.omarchy-refresh.new ]] ||
  fail "a failed publish flush cleans up its staging files"
! grep -Fxq 'limine-update' "$tmp/sudo.log" ||
  fail "a failed publish flush never rebuilds the loader" "$(<"$tmp/sudo.log")"
pass "a failed publish flush restores the previous menu on a real ESP"
unset FAIL_SUDO OMARCHY_LIMINE_DEFAULTS

printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/omarchy-hw-aarch64-apple"
pass "an Apple Silicon Mac boots Limine only once it activated it"

rm "$tmp/bin/limine-entry-tool"
touch "$tmp/marker"
[[ $(backend) == systemd-boot ]] || fail "a machine installed with systemd-boot boots it, store or not" "$(backend)"
pass "omarchy-boot-systemd marks a machine installed with systemd-boot"
refresh_limine "$tmp/limine.enabled"
[[ ! -s $tmp/sudo.log ]] || fail "Limine refresh leaves systemd-boot alone" "$(<"$tmp/sudo.log")"
pass "Limine refresh leaves systemd-boot alone"

# omarchy-boot-partitions names the ESP systemd-boot starts from and where the
# boot images go: an XBOOTLDR partition at /boot on the ESP's disk beside an ESP
# at /efi. fstab and the live mounts must agree and both be mounted; anything
# it can't be sure of is refused rather than collapsed into one ESP, which
# would put the images on Windows' ESP. MOUNTS lists "mountpoint fstype
# source", topmost last; PARTS lists "device type disk".
mkdir -p "$tmp/dev" "$tmp/disk/by-uuid"
# sda: Windows' ESP, a second ESP and the XBOOTLDR partition; sdb: an XBOOTLDR
# partition elsewhere; sdc: a lone ESP; sdd: an ESP with two XBOOTLDR
# partitions; and on sda a FAT partition that isn't an ESP, sharing the lone
# ESP's FAT serial.
for part in esp esp2 xbootldr far solo espd xa xb data broken orphan; do : >"$tmp/dev/$part"; done
for link in E:esp S:esp2 X:xbootldr F:far L:solo D:espd A:xa B:xb K:broken O:orphan; do
  ln -s "$tmp/dev/${link#*:}" "$tmp/disk/by-uuid/${link%%:*}"
done
mkdir -p "$tmp/disk/by-partuuid"
ln -s "$tmp/dev/solo" "$tmp/disk/by-partuuid/solo-p"
cat >"$tmp/bin/findmnt" <<'SH'
#!/bin/bash
awk -v m="${@: -1}" '$1 == m { print $2, $3; found = 1 } END { exit !found }' "$MOUNTS"
SH
cat >"$tmp/bin/lsblk" <<'SH'
#!/bin/bash
case "$*" in
"-nro UUID") awk '{ print $4 }' "$PARTS" ;;
"-nro PARTTYPE /dev/sdf") exit 1 ;;
"-nro PARTTYPE "*) awk -v d="${@: -1}" '"/dev/" $3 == d { print $2 }' "$PARTS" ;;
*) awk -v d="${@: -1}" -v want="${*: -2:1}" '$1 == d { print (want != "PKNAME" ? $2 : $3 == "none" ? "" : $3) }' "$PARTS" ;;
esac
SH
chmod +x "$tmp/bin/findmnt" "$tmp/bin/lsblk"
for tool in awk ls readlink timeout grep; do
  ln -s "$(command -v "$tool")" "$tmp/sys/$tool"
done
esp_type=c12a7328-f81f-11d2-ba4b-00a0c93ec93b xbootldr_type=bc13c2ff-59e6-4262-a352-b275fd6f7172
basic_type=ebd0a0a2-b9e5-4433-87c0-68b6b72699c7
printf '%s\n' "$tmp/dev/esp $esp_type sda E" "$tmp/dev/esp2 $esp_type sda S" "$tmp/dev/xbootldr $xbootldr_type sda X" \
  "$tmp/dev/far $xbootldr_type sdb F" "$tmp/dev/solo $esp_type sdc L" "$tmp/dev/espd $esp_type sdd D" \
  "$tmp/dev/xa $xbootldr_type sdd A" "$tmp/dev/xb $xbootldr_type sdd B" "$tmp/dev/data $basic_type sda L" \
  "$tmp/dev/broken $esp_type sdf K" "$tmp/dev/orphan $esp_type none O" >"$tmp/parts"
partitions() {
  local mounts=$1 fstab=$2
  shift 2
  printf '%s\n' "${mounts//@/$tmp/dev/}" >"$tmp/mounts"
  printf '%s\n' "$fstab" >"$tmp/fstab"
  env PATH="$tmp/bin:$tmp/sys" MOUNTS="$tmp/mounts" PARTS="$tmp/parts" OMARCHY_BOOT_FSTAB="$tmp/fstab" \
    OMARCHY_BOOT_DISK_BY="$tmp/disk" "$ROOT/bin/omarchy-boot-partitions" "$@" 2>/dev/null | tr '\t' ' ' || echo refused
}
split_fstab=$'UUID=E /efi vfat umask=0077 0 0\nUUID=X /boot vfat umask=0077 0 2'
split_mounts=$'/efi vfat @esp\n/boot vfat @xbootldr'

[[ $(partitions '/boot vfat @esp' 'UUID=E /boot vfat umask=0077 0 2') == "/boot /boot" ]] || fail "one ESP at /boot holds everything"
[[ $(partitions '/efi vfat @solo' 'PARTUUID=solo-p /efi vfat umask=0077 0 2') == "/efi /efi" ]] || fail "one ESP at /efi holds everything"
[[ $(partitions "$split_mounts" "$split_fstab") == "/efi /boot" ]] || fail "an XBOOTLDR partition at /boot holds the images" "$(partitions "$split_mounts" "$split_fstab")"
[[ $(partitions $'/efi vfat @esp\n/boot autofs systemd-1\n/boot vfat @xbootldr' "$split_fstab") == "/efi /boot" ]] ||
  fail "an automount that has mounted its volume counts as mounted"
[[ $(partitions $'/efi vfat @solo\n/boot vfat @solo' 'PARTUUID=solo-p /efi vfat umask=0077 0 2') == "/efi /efi" ]] || fail "/boot bound to the ESP is that ESP"
[[ $(partitions "$split_mounts" "$split_fstab" --expect /efi /boot) == "/efi /boot" ]] || fail "the layout an installer names, where it is that"
[[ $(partitions '' "$split_fstab" --fstab "$tmp/fstab" --devices) == "/efi /boot $tmp/dev/esp $tmp/dev/xbootldr" ]] ||
  fail "another root's fstab alone names both partitions and their devices" "$(partitions '' "$split_fstab" --fstab "$tmp/fstab" --devices)"
pass "omarchy-boot-partitions finds an XBOOTLDR partition beside the ESP on its disk"

# Cases are "mounts|fstab|what", with \n between lines.
split_fstab_line='UUID=E /efi vfat umask=0077 0 0\nUUID=X /boot vfat umask=0077 0 2'
for case in \
  "/efi vfat @esp|$split_fstab_line|an XBOOTLDR partition in fstab that isn't mounted" \
  "/efi vfat @esp\n/boot autofs systemd-1|$split_fstab_line|an automount at /boot that hasn't mounted" \
  "/boot vfat @xbootldr|$split_fstab_line|an unmounted /efi, which would make the XBOOTLDR partition the ESP" \
  "/efi vfat @esp\n/boot vfat @esp2|UUID=E /efi vfat umask=0077 0 2\nUUID=S /boot vfat umask=0077 0 2|a second ESP at /boot" \
  "/efi vfat @esp|UUID=E /efi vfat umask=0077 0 2\nUUID=gone /boot vfat umask=0077 0 2|a /boot whose partition can't be found" \
  "/efi vfat @esp\n/boot vfat @far|UUID=E /efi vfat umask=0077 0 2\nUUID=F /boot vfat umask=0077 0 2|an XBOOTLDR partition on another disk" \
  "/efi vfat @esp\n/boot vfat @esp2|$split_fstab_line|a /boot mounted from another partition than fstab names" \
  "/efi vfat @esp\n/boot btrfs @xbootldr|$split_fstab_line|a /boot mounted as another filesystem than fstab says" \
  "/efi vfat @esp|UUID=E /efi vfat umask=0077 0 0|a snapshot's fstab without /boot while the ESP's disk has an XBOOTLDR partition" \
  "/efi vfat @esp\n/boot vfat @esp|UUID=E /efi vfat umask=0077 0 0|/boot bound to Windows' ESP while its disk has an XBOOTLDR partition" \
  "/boot vfat @xbootldr|UUID=X /boot vfat umask=0077 0 2|a lone XBOOTLDR partition at /boot taken for the ESP" \
  "/efi vfat @data\n/boot vfat @xbootldr|/efi vfat umask=0077 0 0\nUUID=X /boot vfat umask=0077 0 2|an /efi that isn't an ESP" \
  "/efi vfat @espd\n/boot vfat @xa|UUID=D /efi vfat umask=0077 0 0\nUUID=A /boot vfat umask=0077 0 2|an ESP's disk with two XBOOTLDR partitions" \
  "/efi vfat @solo|UUID=L /efi vfat umask=0077 0 2|a FAT serial two partitions share" \
  "/efi vfat @esp\n/boot vfat @xbootldr|$split_fstab_line|ESP and images named the other way round (--expect /boot /efi)" \
  "/efi vfat @solo\n/boot vfat @solo|PARTUUID=solo-p /efi vfat umask=0077 0 0\nPARTUUID=solo-p /boot vfat umask=0077 0 2|fstab rows for /efi and /boot naming one partition" \
  "/efi vfat @broken|UUID=K /efi vfat umask=0077 0 2|an ESP whose disk's partitions can't be listed" \
  "/efi vfat @orphan|UUID=O /efi vfat umask=0077 0 2|an ESP whose disk can't be told"; do
  IFS='|' read -r mounts fstab label <<<"$case"
  mounts=${mounts//\\n/$'\n'} fstab=${fstab//\\n/$'\n'}
  expect=()
  [[ $label != *--expect* ]] || expect=(--expect /boot /efi)
  [[ $(partitions "$mounts" "$fstab" "${expect[@]}") == refused ]] || fail "omarchy-boot-partitions refuses $label" "$(partitions "$mounts" "$fstab" "${expect[@]}")"
done
pass "omarchy-boot-partitions refuses what it can't be sure of instead of collapsing it into one ESP"

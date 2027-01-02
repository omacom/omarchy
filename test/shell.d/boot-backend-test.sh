#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-boot-backend names the loader whose boot images Omarchy keeps: the
# switch's phase once there is one, omarchy-boot-systemd on a machine installed
# with systemd-boot, and Limine's entry tool otherwise.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin" "$tmp/sys" "$tmp/store" "$tmp/hooks"
export OMARCHY_BOOT_PACMAN_HOOKS="$tmp/hooks"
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
    OMARCHY_BOOT_PACMAN_HOOKS="$tmp/hooks" \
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
if (( EUID != 0 )); then
  chmod 000 "$tmp/store/state"
  if env PATH="$tmp/bin:$tmp/sys" OMARCHY_BOOT_STORE="$tmp/store" \
    OMARCHY_BOOT_SYSTEMD_MARKER="$tmp/marker" "$ROOT/bin/omarchy-boot-backend" --managed >/dev/null 2>&1; then
    chmod 644 "$tmp/store/state"
    fail "an unreadable switch state file must fail closed instead of falling back to limine"
  fi
  chmod 644 "$tmp/store/state"
  mkdir -p "$tmp/locked/boot"
  echo 'phase=trial' >"$tmp/locked/boot/state"
  chmod 000 "$tmp/locked"
  if env PATH="$tmp/bin:$tmp/sys" OMARCHY_BOOT_STORE="$tmp/locked/boot" \
    OMARCHY_BOOT_SYSTEMD_MARKER="$tmp/marker" "$ROOT/bin/omarchy-boot-backend" --managed >/dev/null 2>&1; then
    chmod 755 "$tmp/locked"
    fail "an inaccessible ancestor of the boot store must fail closed"
  fi
  chmod 755 "$tmp/locked"
  rm -rf "$tmp/locked"
fi
pass "the switch's phase decides while there is one"

rm "$tmp/store/state"
touch "$tmp/hooks/95-omarchy-boot-trial.hook"
if env PATH="$tmp/bin:$tmp/sys" OMARCHY_BOOT_STORE="$tmp/store" \
  OMARCHY_BOOT_SYSTEMD_MARKER="$tmp/marker" "$ROOT/bin/omarchy-boot-backend" --managed >/dev/null 2>&1; then
  fail "missing boot state while 95-omarchy-boot-trial.hook is present must fail closed"
fi
echo 'phase=tria' >"$tmp/store/state"
if env PATH="$tmp/bin:$tmp/sys" OMARCHY_BOOT_STORE="$tmp/store" \
  OMARCHY_BOOT_SYSTEMD_MARKER="$tmp/marker" "$ROOT/bin/omarchy-boot-backend" --managed >/dev/null 2>&1; then
  fail "truncated switch phase while 95-omarchy-boot-trial.hook is present must fail closed"
fi
rm -f "$tmp/store/state" "$tmp/hooks/95-omarchy-boot-trial.hook"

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
set -euo pipefail
printf '%s\n' "$1" >>"$SUDO_LOG"
[[ ${FAIL_SUDO:-} != "all" && ${FAIL_SUDO:-} != "$1" ]] || exit 1
case $1 in
  /usr/bin/bash)
    printf '%s\n' "$REFRESH_ESP"
    ;;
  limine-update)
    if [[ -n ${FAIL_UPDATE:-} ]]; then
      if [[ ! -f $REFRESH_ESP/update-attempted ]]; then
        : >"$REFRESH_ESP/update-attempted"
        if [[ $FAIL_UPDATE != "missing-menu" ]]; then
          printf 'partial menu\n' >"$REFRESH_ESP/limine.conf"
        fi
        exit 42
      fi
      [[ $FAIL_UPDATE != "repeated" ]] || exit 43
      if [[ $FAIL_UPDATE == "missing-menu" ]]; then
        /usr/bin/cmp -s "$OMARCHY_PATH/default/limine/limine.conf" "$REFRESH_ESP/limine.conf"
      else
        /usr/bin/grep -qx 'previous menu' "$REFRESH_ESP/limine.conf"
      fi
      printf 'regenerated entry\n' >>"$REFRESH_ESP/limine.conf"
    fi
    ;;
  limine-snapper-sync) exit "${SNAPPER_STATUS:-0}" ;;
  sync)
    target=${@: -1}
    [[ $target == "$REFRESH_ESP" || $target == "$REFRESH_ESP"/.limine-refresh.* ]] || exit 1
    case ${FAIL_SYNC:-} in
      staged) [[ $target == "$REFRESH_ESP" ]] ;;
      backup) [[ $target != "$REFRESH_ESP" ]] ;;
      final) ! /usr/bin/grep -qx 'limine-snapper-sync' "$SUDO_LOG" ;;
    esac
    ;;
  test|mktemp|cp|mv|rm|rmdir)
    for arg in "${@:2}"; do
      [[ $arg == -* || $arg == "$REFRESH_ESP/"* || $arg == "$OMARCHY_PATH/default/limine/limine.conf" ]] || exit 1
    done
    target=${@: -1}
    if [[ $1 == "cp" && ( ${target##*/} == "${FAIL_COPY:-}" ||
      ( ${FAIL_UPDATE:-} == "restore" && ${*: -2:1} == "$REFRESH_ESP/limine.conf.bak" ) ) ]]; then
      printf 'partial copy\n' >"$target"
      exit 1
    fi
    exec "/usr/bin/$1" "${@:2}"
    ;;
  *) exit 1 ;;
esac
STUB
chmod +x "$tmp/bin/sudo"

refresh_limine() {
  : >"$tmp/sudo.log"
  PATH="$tmp/bin:$tmp/sys" OMARCHY_BOOT_STORE="$tmp/store" OMARCHY_BOOT_SYSTEMD_MARKER="$tmp/marker" \
    OMARCHY_LIMINE_GATE="$1" OMARCHY_PATH="$ROOT" SUDO_LOG="$tmp/sudo.log" REFRESH_ESP="$esp" \
    "$ROOT/bin/omarchy-refresh-limine" >"$tmp/refresh.out" 2>&1
}

esp="$tmp/boot efi"
mkdir -p "$esp/EFI/Linux"
template="$ROOT/default/limine/limine.conf"
legacy_uki="$esp/EFI/Linux/$(</etc/machine-id)_linux.efi"
touch "$legacy_uki" "$esp/EFI/Linux/omarchy_linux.efi"

refresh_limine "$tmp/inactive"
[[ ! -s $tmp/sudo.log ]] || fail "Limine refresh leaves boot files alone before activation" "$(<"$tmp/sudo.log")"

if FAIL_SUDO=all refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when sudo is denied"
fi
[[ $(<"$tmp/sudo.log") == "/usr/bin/bash" && ! -e $esp/limine.conf ]] ||
  fail "Limine refresh stops at the first failed authorization" "$(<"$tmp/sudo.log")"
pass "Limine refresh stops immediately when sudo is denied"

refresh_limine "$tmp/limine.enabled"
cmp -s "$template" "$esp/limine.conf" && [[ ! -e $esp/limine.conf.bak && ! -e $legacy_uki && -f $esp/EFI/Linux/omarchy_linux.efi ]] ||
  fail "Limine refresh installs a missing menu and removes only the superseded UKI on the resolved ESP"
pass "Limine refresh restores a missing config on the resolved ESP"

printf 'previous menu\n' >"$esp/limine.conf"
refresh_limine "$tmp/limine.enabled"
cmp -s "$template" "$esp/limine.conf" && grep -qx 'previous menu' "$esp/limine.conf.bak" &&
  grep -qx 'limine-update' "$tmp/sudo.log" && grep -qx 'limine-snapper-sync' "$tmp/sudo.log" ||
  fail "Limine refresh backs up the existing menu and rebuilds entries"
pass "Limine refresh only updates the active loader"

for copy in limine.conf limine.conf.bak; do
  if FAIL_COPY=$copy refresh_limine "$tmp/limine.enabled"; then
    fail "Limine refresh returns a failure when the $copy copy fails"
  fi
  cmp -s "$template" "$esp/limine.conf" && grep -qx 'previous menu' "$esp/limine.conf.bak" &&
    ! grep -Eq '^(limine-update|limine-snapper-sync)$' "$tmp/sudo.log" &&
    ! compgen -G "$esp/.limine-refresh.*" >/dev/null ||
    fail "Limine refresh preserves the live menu and backup when the $copy copy fails" "$(<"$tmp/sudo.log")"
done
pass "Limine refresh preserves both menus after a failed copy"

printf 'bootable menu\n' >"$esp/limine.conf"
for phase in staged backup; do
  if FAIL_SYNC=$phase refresh_limine "$tmp/limine.enabled"; then
    fail "Limine refresh returns a failure when flushing the $phase menu fails"
  fi
  grep -qx 'bootable menu' "$esp/limine.conf" &&
    ! grep -Eq '^(limine-update|limine-snapper-sync)$' "$tmp/sudo.log" ||
    fail "Limine refresh keeps the bootable menu when flushing the $phase menu fails"
done
pass "Limine refresh preserves the bootable menu when an ESP flush fails before replacement"

if FAIL_SYNC=final refresh_limine "$tmp/limine.enabled"; then
  fail "Limine refresh returns a failure when the rebuilt menu cannot be flushed"
fi
cmp -s "$template" "$esp/limine.conf" && [[ $(grep -cx 'limine-update' "$tmp/sudo.log") == 1 ]] ||
  fail "Limine refresh keeps the rebuilt menu after the final ESP flush fails"
pass "Limine refresh reports a final ESP flush failure after rebuilding"

touch "$legacy_uki"
FAIL_SUDO=rm refresh_limine "$tmp/limine.enabled"
[[ -f $legacy_uki ]] && grep -qx 'limine-update' "$tmp/sudo.log" && grep -qx 'limine-snapper-sync' "$tmp/sudo.log" ||
  fail "Limine refresh rebuilds entries after legacy UKI cleanup fails"
pass "Limine refresh rebuilds entries after legacy UKI cleanup fails"

failed_update() {
  local status=0
  rm -f "$esp/update-attempted"
  FAIL_UPDATE="$1" refresh_limine "$tmp/limine.enabled" || status=$?
  (( status == 42 )) && ! grep -qx 'limine-snapper-sync' "$tmp/sudo.log" ||
    fail "Limine refresh reports the first update failure and skips snapshot sync" "$(<"$tmp/refresh.out")"
}

printf 'previous menu\n' >"$esp/limine.conf"
failed_update once
[[ $(<"$esp/limine.conf") == $'previous menu\nregenerated entry' ]] && grep -qx 'previous menu' "$esp/limine.conf.bak" ||
  fail "Limine refresh restores the previous menu before regenerating entries"
pass "Limine refresh restores the previous menu before regenerating entries"

failed_update repeated
grep -qx 'Limine boot entries could not be regenerated. Check the boot menu before rebooting.' "$tmp/refresh.out" ||
  fail "Limine refresh warns when the retry fails"
pass "Limine refresh warns when the retry fails"

failed_update restore
[[ $(grep -cx 'limine-update' "$tmp/sudo.log") == 1 ]] && grep -qx 'partial menu' "$esp/limine.conf" &&
  ! compgen -G "$esp/.limine-refresh.*" >/dev/null ||
  fail "Limine refresh skips the retry and discards the incomplete staged restore when restoring fails"
pass "Limine refresh skips the retry when restoring fails"

rm "$esp/limine.conf"
failed_update missing-menu
grep -qx 'regenerated entry' "$esp/limine.conf" ||
  fail "Limine refresh retries with the new menu when no prior menu exists"
pass "Limine refresh retries with the new menu when no prior menu exists"

status=0
SNAPPER_STATUS=44 refresh_limine "$tmp/limine.enabled" || status=$?
if (( status != 44 )); then
  fail "Limine refresh returns the snapshot sync failure status"
fi
cmp -s "$template" "$esp/limine.conf" && [[ $(grep -cx 'limine-update' "$tmp/sudo.log") == 1 ]] ||
  fail "Limine refresh keeps the rebuilt menu when snapshot sync fails"
grep -A1 -x 'limine-snapper-sync' "$tmp/sudo.log" | grep -qx 'sync' ||
  fail "Limine refresh flushes the rebuilt menu when snapshot sync fails"
pass "Limine refresh keeps and flushes the rebuilt menu when snapshot sync fails"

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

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
for tool in bash sed tail; do
  ln -s "$(command -v "$tool")" "$tmp/sys/$tool"
done
ln -s "$ROOT/bin/omarchy-cmd-present" "$tmp/sys/omarchy-cmd-present"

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

rm "$tmp/store/state" "$tmp/bin/limine-entry-tool"
touch "$tmp/marker"
[[ $(backend) == systemd-boot ]] || fail "a machine installed with systemd-boot boots it, store or not" "$(backend)"
pass "omarchy-boot-systemd marks a machine installed with systemd-boot"

# omarchy-boot-partitions names the ESP systemd-boot starts from and where the
# boot images go: an XBOOTLDR partition at /boot beside an ESP at /efi, by its
# fstab line while it isn't mounted, so the images never land on that ESP.
# MOUNTS and FSTAB list "mountpoint source fstype"; PARTTYPES "device type".
cat >"$tmp/bin/findmnt" <<'SH'
#!/bin/bash
table=$MOUNTS evaluate=0
[[ $1 == -s ]] && table=$FSTAB
[[ $2 == -e ]] && evaluate=1
mountpoint=${@: -1}
want=${*: -3:1}
# As findmnt -e does, a tag naming no device evaluates to an empty source.
awk -v m="$mountpoint" -v want="$want" -v e="$evaluate" '$1 == m {
  source = (e && $2 ~ /^UUID=/) ? "" : $2
  print (want == "FSTYPE" ? $3 : want == "FSTYPE,SOURCE" ? $3 " " source : source " " $3); found = 1
} END { exit !found }' "$table"
SH
cat >"$tmp/bin/lsblk" <<'SH'
#!/bin/bash
awk -v d="${@: -1}" '$1 == d { print $2 }' "$PARTTYPES"
SH
chmod +x "$tmp/bin/findmnt" "$tmp/bin/lsblk"
ln -s "$(command -v awk)" "$tmp/sys/awk"
partitions() {
  printf '%s\n' "$1" >"$tmp/mounts"
  printf '%s\n' "$2" >"$tmp/fstab"
  env PATH="$tmp/bin:$tmp/sys" MOUNTS="$tmp/mounts" FSTAB="$tmp/fstab" PARTTYPES="$tmp/parttypes" \
    "$ROOT/bin/omarchy-boot-partitions" | tr '\t' ' '
}
printf '/dev/esp c12a7328-f81f-11d2-ba4b-00a0c93ec93b\n/dev/esp2 c12a7328-f81f-11d2-ba4b-00a0c93ec93b\n/dev/xbootldr bc13c2ff-59e6-4262-a352-b275fd6f7172\n' >"$tmp/parttypes"

[[ $(partitions '/boot /dev/esp vfat' '') == "/boot /boot" ]] || fail "one ESP at /boot holds everything"
[[ $(partitions '/efi /dev/esp vfat' '') == "/efi /efi" ]] || fail "one ESP at /efi holds everything"
[[ $(partitions $'/efi /dev/esp vfat\n/boot /dev/xbootldr vfat' '') == "/efi /boot" ]] ||
  fail "an XBOOTLDR partition at /boot holds the images" "$(partitions $'/efi /dev/esp vfat\n/boot /dev/xbootldr vfat' '')"
[[ $(partitions '/efi /dev/esp vfat' '/boot /dev/xbootldr vfat') == "/efi /boot" ]] ||
  fail "an unmounted XBOOTLDR partition still holds the images"
[[ $(partitions $'/efi /dev/esp vfat\n/boot /dev/esp2 vfat' '') == "/efi /efi" ]] ||
  fail "a /boot that isn't an XBOOTLDR partition holds no images"
[[ $(partitions '/efi /dev/esp vfat' '/boot UUID=gone vfat') == "/efi /boot" ]] ||
  fail "a /boot whose type can't be read never sends the images to the ESP at /efi"
pass "omarchy-boot-partitions finds an XBOOTLDR partition beside the ESP, mounted or not"

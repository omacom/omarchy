#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Resume device: the real command, with every system path it writes moved into
# a scratch directory, so these cases run without hibernation on the machine.
# The kernel parameters go through the real omarchy-boot-cmdline and
# omarchy-boot-rebuild on a Limine machine, pointed at the scratch directory.
rtmp=$(mktemp -d)
trap 'rm -rf "$rtmp"' EXIT
export HIBERNATION_TEST_STATE="$rtmp"
mkdir -p "$rtmp/bin" "$rtmp/sys" "$rtmp/sleep"
sed -e "s|/sys/power/|$rtmp/sys/|g" \
  -e "s|/etc/mkinitcpio.conf.d|$rtmp/mkinitcpio.conf.d|g" \
  -e "s|/etc/fstab|$rtmp/fstab|g" \
  -e "s|/swap/swapfile|$rtmp/swap/swapfile|g" \
  -e "s|/usr/lib/systemd/system-sleep|$rtmp/sleep|g" \
  -e "s|/etc/systemd/system|$rtmp/systemd|g" \
  -e "s|/var/lib/omarchy|$rtmp/var-lib|g" \
  "$ROOT/bin/omarchy-hibernation-setup" >"$rtmp/setup"

for command in omarchy-hw-aarch64-apple omarchy-hw-aarch64 omarchy-sleep-disabled omarchy-cmd-missing; do
  printf '#!/bin/bash\nexit 1\n' >"$rtmp/bin/$command"
done
printf '#!/bin/bash\nexit 0\n' >"$rtmp/bin/gum"
printf '#!/bin/bash\necho limine\n' >"$rtmp/bin/omarchy-boot-backend"
printf '#!/bin/bash\n[[ -f ${@: -1} ]]\n' >"$rtmp/bin/swaplabel"
printf '#!/bin/bash\necho "$*" >>"${SYSTEMCTL_LOG:-/dev/null}"\n' >"$rtmp/bin/systemctl"
printf '#!/bin/bash\n[[ " $* " == *" --show"* ]] && echo "$SWAP_FILE_PATH"\nexit 0\n' >"$rtmp/bin/swapon"
# Stateful filesystem model: real directories and renames, with mount and
# Btrfs syscalls replaced. This catches skipped migrations, stale fstab,
# accidental deletion/recreation and retries after an interrupted rebuild.
cat >"$rtmp/bin/mount" <<'SH'
#!/bin/bash
state=$HIBERNATION_TEST_STATE
[[ ${FAIL_OPERATION:-} != mount ]] || exit 1
target=${@: -1}
if [[ " $* " == *" subvolid=5 "* ]]; then
  ln -s "$state/fs/@" "$target/@"
  [[ ! -d $state/fs/@swap ]] || ln -s "$state/fs/@swap" "$target/@swap"
else
  rmdir "$target" || exit 1
  ln -s "$state/fs/@swap" "$target" || exit 1
  echo /@swap >"$state/mounted"
fi
SH
cat >"$rtmp/bin/umount" <<'SH'
#!/bin/bash
state=$HIBERNATION_TEST_STATE
[[ ${FAIL_OPERATION:-} != umount ]] || exit 1
if [[ $1 == "$state/swap" ]]; then
  rm "$state/swap"
  mkdir "$state/swap"
  rm -f "$state/mounted"
else
  rm -f "$1/@" "$1/@swap"
fi
SH
cat >"$rtmp/bin/mv" <<'SH'
#!/bin/bash
state=$HIBERNATION_TEST_STATE
[[ ${FAIL_OPERATION:-} != mv ]] || exit 1
if [[ ${@: -2:1} == */@/swap && ${@: -1} == */@swap ]]; then
  /usr/bin/mv -T "$state/fs/@/swap" "$state/fs/@swap" || exit 1
  ln -s "$state/fs/@swap" "${@: -1}"
else
  exec /usr/bin/mv "$@"
fi
SH
cat >"$rtmp/bin/swapoff" <<'SH'
#!/bin/bash
[[ ${FAIL_OPERATION:-} != swapoff ]] || exit 1
SH
cat >"$rtmp/bin/btrfs" <<'SH'
#!/bin/bash
state=$HIBERNATION_TEST_STATE
case "$1 $2" in
  "inspect-internal map-swapfile")
    [[ ${LOOKUP:-} == fail ]] && exit 1
    echo 4242
    ;;
  "subvolume show") [[ -d $3 ]] || exit 1; echo "Subvolume ID: 257" ;;
  "subvolume create")
    mkdir "$state/fs/@swap" || exit 1
    ln -s "$state/fs/@swap" "$3"
    ;;
  "subvolume delete")
    # Map the temporary top mount back into the model's filesystem.
    if [[ $3 == */@swap ]]; then
      rm -rf "$state/fs/@swap"
    else
      rm -rf "$state/fs/@/swap"
    fi
    ;;
  "filesystem sync") [[ ${FAIL_OPERATION:-} != sync ]] ;;
  "filesystem mkswapfile")
    printf '%s\n' "$*" >>"$SWAP_FILE_PATH.calls"
    : >"${@: -1}"
    [[ ${FAIL_OPERATION:-} != mkswapfile ]] || exit 1
    ;;
esac
SH
cat >"$rtmp/bin/findmnt" <<'SH'
#!/bin/bash
state=$HIBERNATION_TEST_STATE
case "$2" in
  SOURCE) echo "$SWAP_SOURCE" ;;
  UUID) if [[ ${@: -1} == / ]]; then echo "${ROOT_TEST_UUID:-$SWAP_UUID}"; else echo "$SWAP_UUID"; fi ;;
  FSROOT) [[ -f $state/mounted ]] && cat "$state/mounted" ;;
  *) [[ -f $state/mounted ]] ;;
esac
SH
cat >"$rtmp/bin/df" <<'SH'
#!/bin/bash
printf 'Avail\n%s\n' "${FREE_BYTES:-999999999999999}"
SH

# Root ownership is not the test's to give.
cat >"$rtmp/bin/sudo" <<'SH'
#!/bin/bash
if [[ $1 == */install ]]; then
  args=()
  while (($#)); do
    case $1 in
      -o | -g) shift 2 ;;
      *) args+=("$1"); shift ;;
    esac
  done
  set -- "${args[@]}"
fi
exec "$@"
SH

# Records the drop-in each build reads. limine-mkinitcpio 1.40 reports a kernel
# whose image failed to build and still exits 0; "interrupt" kills the rebuild
# midway, as closing the update terminal does.
cat >"$rtmp/bin/limine-mkinitcpio" <<'SH'
#!/bin/bash
case ${REBUILD_RESULT:-ok} in
  skip) echo "==> ERROR: mkinitcpio failed for kernel 7.2.8-9-omarchy, skipping." >&2 ;;
  interrupt) kill -TERM "$PPID"; exit 0 ;;
esac
if [[ -f $DROP_IN ]]; then
  cat "$DROP_IN" >>"$REBUILD_LOG"
else
  echo "built-without-drop-in" >>"$REBUILD_LOG"
fi
exit 0
SH
chmod +x "$rtmp/bin/"*

uuid=0f3c5a1e-7d2b-4c8e-9a61-2b7e4d9c1f08
export SWAP_SOURCE="/dev/nvme0n1p2[/@]" SWAP_UUID="$uuid"
uuid_line="KERNEL_CMDLINE[default]+=\" resume=UUID=$uuid resume_offset=4242\""
drop_in=$rtmp/limine-entry-tool.d/resume.conf

# Fresh state; given a drop-in line, a machine hibernation was set up on before.
machine() {
  rm -rf "$rtmp/limine-entry-tool.d" "$rtmp/mkinitcpio.conf.d" "$rtmp/var-lib"
  : >"$rtmp/sys/image_size"
  printf 'freeze mem disk\n' >"$rtmp/sys/state"
  rm -rf "$rtmp/swap" "$rtmp/fs"
  mkdir -p "$rtmp/fs/@swap" "$rtmp/fs/@"
  ln -s "$rtmp/fs/@swap" "$rtmp/swap"
  : >"$rtmp/swap/swapfile"
  printf '/@swap\n' >"$rtmp/mounted"
  printf 'UUID=%s %s btrfs subvol=@swap 0 0\n' "$uuid" "$rtmp/swap" >"$rtmp/fstab"
  : >"$rtmp/rebuilds"
  if (($#)); then
    mkdir -p "$rtmp/limine-entry-tool.d" "$rtmp/mkinitcpio.conf.d"
    printf 'HOOKS+=(resume)\n' >"$rtmp/mkinitcpio.conf.d/omarchy_resume.conf"
    printf '%s\n' "$1" >"$drop_in"
  fi
}

setup() {
  if [[ ${CREATE_SWAP:-false} == true ]]; then rm -f "$rtmp/swap/swapfile"; fi
  env PATH="$rtmp/bin:$ROOT/bin:$PATH" SYSTEMCTL_LOG="$rtmp/systemctl" SWAP_FILE_PATH="$rtmp/swap/swapfile" SWAP_SOURCE="$SWAP_SOURCE" SWAP_UUID="${SWAP_UUID-$uuid}" \
    OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
    DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" REBUILD_RESULT="${REBUILD_RESULT:-ok}" \
    bash "$rtmp/setup" "$@" >"$rtmp/out" 2>&1
}

# Lockdown leaves image_size present but removes disk from the sleep states.
machine
printf 'freeze mem\n' >"$rtmp/sys/state"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force || fail "unavailable hibernation is a nonfatal skip" "$(<"$rtmp/out")"
[[ $(<"$rtmp/out") == "Hibernation is unavailable with the running kernel"* &&
  ! -e $drop_in && ! -e $rtmp/mkinitcpio.conf.d && ! -s $rtmp/rebuilds ]] ||
  fail "an unavailable kernel state is reported before fresh setup changes anything" "$(<"$rtmp/out")"
pass "an unavailable kernel state is reported before fresh setup changes anything"

# A pending resume repair still matters when the next boot uses another kernel.
machine 'KERNEL_CMDLINE[default]+=" resume=/dev/nvme1n1p2 resume_offset=4242"'
printf 'freeze mem\n' >"$rtmp/sys/state"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "configured resume repair on a kernel without hibernation" "$(<"$rtmp/out")"
[[ $(<"$rtmp/out") == *"Hibernation is unavailable with the running kernel"* &&
  $(<"$rtmp/out") != *"Hibernation is already set up"* &&
  $(<"$drop_in") == "$uuid_line" && $(<"$rtmp/rebuilds") == "$uuid_line" ]] ||
  fail "configured hibernation reports unavailability without skipping resume repair" "$(<"$rtmp/out")"
pass "configured hibernation reports unavailability without skipping resume repair"

# A kernel name such as nvme0n1p2 follows probe order, so with two NVMe disks it
# can name the other disk at the next boot. The filesystem UUID does not move,
# and neither does a device-mapper name.
machine
printf 'freeze mem\n' >"$rtmp/sys/state"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force --no-rebuild || fail "setup on an unencrypted root" "$(<"$rtmp/out")"
[[ $(<"$drop_in") == "$uuid_line" ]] || fail "setup names an unencrypted root by its filesystem UUID" "$(<"$drop_in")"
machine
SWAP_SOURCE="/dev/mapper/root[/@]" setup --force --no-rebuild || fail "setup on an encrypted root" "$(<"$rtmp/out")"
[[ $(<"$drop_in") == 'KERNEL_CMDLINE[default]+=" resume=/dev/mapper/root resume_offset=4242"' ]] ||
  fail "setup keeps the device-mapper name of an encrypted root" "$(<"$drop_in")"
pass "setup names the resume device by filesystem UUID, or by its device-mapper name"

# An earlier remove could leave the drop-in behind, naming the deleted swapfile's offset.
machine
mkdir -p "$rtmp/limine-entry-tool.d"
printf '%s\n' 'KERNEL_CMDLINE[default]+=" resume=/dev/mapper/root resume_offset=1929151"' >"$drop_in"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force --no-rebuild || fail "setup over a leftover drop-in" "$(<"$rtmp/out")"
[[ $(<"$drop_in") == "$uuid_line" ]] || fail "setup rewrites a drop-in left by an earlier setup" "$(<"$drop_in")"
pass "setup rewrites a drop-in left by an earlier setup"

# The resume hook can survive an interrupted setup with missing or stale
# parameters. Repair them through the boot backend and rebuild only once.
for params in '' ' resume_offset=4242' ' resume= resume_offset=4242' ' resume=UUID=old resume_offset=' ' resume=UUID=old resume_offset=42420'; do
  machine "KERNEL_CMDLINE[default]+=\"$params\""
  SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "repair incomplete resume parameters" "$(<"$rtmp/out")"
  [[ $(<"$drop_in") == "$uuid_line" && $(<"$rtmp/rebuilds") == "$uuid_line" ]] ||
    fail "missing, empty and stale offsets are repaired and rebuilt" "$(<"$rtmp/out")"
  SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "rerun after resume repair" "$(<"$rtmp/out")"
  [[ $(<"$rtmp/rebuilds") == "$uuid_line" ]] || fail "a completed resume repair is not rebuilt again"
done
pass "missing, empty and stale resume parameters are repaired through the boot backend"

machine
mkdir -p "$rtmp/mkinitcpio.conf.d"
printf 'HOOKS+=(resume)\n' >"$rtmp/mkinitcpio.conf.d/omarchy_resume.conf"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --no-rebuild || fail "repair a missing resume drop-in offline" "$(<"$rtmp/out")"
[[ $(<"$drop_in") == "$uuid_line" && ! -s $rtmp/rebuilds ]] ||
  fail "--no-rebuild repairs a missing drop-in without rebuilding"
pass "--no-rebuild repairs a missing resume drop-in without rebuilding"

machine "$uuid_line"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force || fail "force an already configured setup" "$(<"$rtmp/out")"
[[ $(<"$rtmp/rebuilds") == "$uuid_line" && $(<"$rtmp/out") != *"Hibernation is already set up"* ]] ||
  fail "--force bypasses the already-configured guard and rebuilds"
pass "--force rebuilds an already configured setup"

for args in '--size 8G --force --no-rebuild' '--force --size 8G --no-rebuild' \
  '--no-rebuild --size 8G --force' '--force --no-rebuild --size=8G'; do
  machine
  : >"$rtmp/swap/swapfile.calls"
  read -ra argv <<<"$args"
  CREATE_SWAP=true SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup "${argv[@]}" ||
    fail "setup accepts $args" "$(<"$rtmp/out")"
  [[ $(<"$rtmp/swap/swapfile.calls") == "filesystem mkswapfile -s 8G $rtmp/swap/.omarchy-swap."*/swapfile && -f $rtmp/swap/swapfile ]] ||
    fail "--size is independent of argument order" "$(<"$rtmp/swap/swapfile.calls")"
done
for args in '--size' '--force --size --no-rebuild'; do
  machine
  read -ra argv <<<"$args"
  if SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup "${argv[@]}"; then
    fail "setup rejects a missing size value"
  fi
  [[ ! -e $drop_in && ! -s $rtmp/rebuilds ]] || fail "invalid size leaves resume configuration untouched"
done
pass "--size is order independent and rejects missing values"

# A machine set up before the swapfile was kept for hibernation alone swaps to it
# at every boot; a rerun stops that and installs what turns it on to hibernate.
machine "$uuid_line"
printf '# Btrfs swapfile for system hibernation\n%s\tnone\tswap\tdefaults,pri=0\t0 0\n' "$rtmp/swap/swapfile" >"$rtmp/fstab"
rm -rf "$rtmp/systemd" && mkdir -p "$rtmp/systemd" && : >"$rtmp/systemctl"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "setup converts an always-on swapfile" "$(<"$rtmp/out")"
grep -Fqx "$rtmp/swap/swapfile none swap noauto,pri=0 0 0" "$rtmp/fstab" &&
  [[ -f $rtmp/systemd/omarchy-hibernate-swap.service && -f $rtmp/systemd/systemd-logind.service.d/10-omarchy-hibernate-swap.conf ]] &&
  grep -Fqx "enable omarchy-hibernate-swap.service" "$rtmp/systemctl" ||
  fail "setup keeps an always-on swapfile for hibernation alone" "$(cat "$rtmp/fstab" "$rtmp/systemctl" "$rtmp/out")"
pass "setup keeps an always-on swapfile for hibernation alone"

machine "$uuid_line"
printf '%s none swap defaults,pri=0 0 0\n' "$rtmp/swap/swapfile" >"$rtmp/fstab"
rm -rf "$rtmp/systemd" && mkdir -p "$rtmp/systemd"
if OMARCHY_PATH="$rtmp/missing" SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup; then
  fail "setup reports a swapfile it could not set aside" "$(<"$rtmp/out")"
fi
grep -Fqx "$rtmp/swap/swapfile none swap defaults,pri=0 0 0" "$rtmp/fstab" ||
  fail "a failed install leaves the swapfile in use at boot" "$(<"$rtmp/fstab")"
pass "a failed install leaves the swapfile in use at boot"

# A failed offset or device lookup reports failure to unattended callers
# (--force --no-rebuild), writes neither hook nor drop-in, and stays retryable.
machine
mkdir -p "$rtmp/limine-entry-tool.d"
printf '%s\n' "$uuid_line" >"$drop_in"
if SWAP_SOURCE="/dev/nvme0n1p2[/@]" LOOKUP=fail setup --force --no-rebuild; then
  fail "a failed offset lookup reports failure"
fi
[[ ! -e $rtmp/mkinitcpio.conf.d/omarchy_resume.conf && ! -s $rtmp/rebuilds && $(<"$drop_in") == "$uuid_line" ]] ||
  fail "a failed offset lookup leaves no hook, no rebuild and the drop-in as it was" "$(<"$rtmp/out")"
if SWAP_SOURCE="" SWAP_UUID="" setup --force --no-rebuild; then
  fail "a failed device lookup reports failure"
fi
[[ ! -e $rtmp/mkinitcpio.conf.d/omarchy_resume.conf && ! -s $rtmp/rebuilds && $(<"$drop_in") == "$uuid_line" ]] ||
  fail "a failed device lookup leaves no hook, no rebuild and the drop-in as it was" "$(<"$rtmp/out")"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force || fail "setup after the lookup recovers" "$(<"$rtmp/out")"
[[ $(tail -n1 "$rtmp/rebuilds") == "$uuid_line" ]] || fail "the retry rebuilds with the resume parameters" "$(<"$rtmp/rebuilds")"
pass "a failed offset or device lookup reports failure and leaves setup retryable"

# A machine set up before: a rerun renames the device and rebuilds from the
# renamed drop-in, once. An empty offset is filled in first.
for line in 'KERNEL_CMDLINE[default]+=" resume=/dev/nvme1n1p2 resume_offset=4242"' \
  'KERNEL_CMDLINE[default]+=" resume=/dev/nvme1n1p2 resume_offset="'; do
  machine "$line"
  SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "setup reruns on '$line'" "$(<"$rtmp/out")"
  [[ $(<"$drop_in") == "$uuid_line" && $(tail -n1 "$rtmp/rebuilds") == "$uuid_line" ]] ||
    fail "a rerun renames '$line' and rebuilds the boot image from it" "$(<"$rtmp/rebuilds")"
  builds=$(wc -l <"$rtmp/rebuilds")
  SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "a second rerun succeeds" "$(<"$rtmp/out")"
  (( $(wc -l <"$rtmp/rebuilds") == builds )) || fail "a second rerun leaves a renamed drop-in alone"
done
pass "a rerun renames a kernel-name resume device once"

# If a kernel's image is not rebuilt, or the rebuild is interrupted, the drop-in
# is already renamed; the next run sees the pending rebuild and does it, once.
for result in skip interrupt; do
  machine 'KERNEL_CMDLINE[default]+=" resume=/dev/sda2 resume_offset=4242"'
  # A subshell, so the shell reporting the killed setup does not print to the log.
  if (SWAP_SOURCE="/dev/sda2[/@]" REBUILD_RESULT=$result setup) 2>/dev/null; then
    fail "setup reports a boot image it did not rebuild ($result)"
  fi
  : >"$rtmp/rebuilds"
  SWAP_SOURCE="/dev/sda2[/@]" setup || fail "a rerun after a failed rebuild succeeds ($result)" "$(<"$rtmp/out")"
  SWAP_SOURCE="/dev/sda2[/@]" setup || fail "a third run succeeds ($result)" "$(<"$rtmp/out")"
  [[ $(<"$rtmp/rebuilds") == "$uuid_line" ]] ||
    fail "the next run rebuilds the boot image a $result left behind, and only once" "$(<"$rtmp/rebuilds")"
done
pass "a rebuild that failed or was interrupted is retried on the next run"

# Encrypted installs are stable already, and a drop-in edited by hand belongs to
# whoever edited it.
for line in 'KERNEL_CMDLINE[default]+=" resume=/dev/mapper/root resume_offset=4242"' \
  $'KERNEL_CMDLINE[default]+=" resume=/dev/nvme0n1p2\tresume_offset=4242"'; do
  machine "$line"
  SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "setup on a drop-in it does not own" "$(<"$rtmp/out")"
  [[ $(<"$drop_in") == "$line" && ! -s $rtmp/rebuilds ]] || fail "setup leaves a drop-in it does not own alone" "$(<"$drop_in")"
done
pass "setup leaves device-mapper and hand-edited drop-ins alone"

# An ARM computer is set up like any other when its owner asks. No installer
# sets hibernation up by itself.
printf '#!/bin/bash\nexit 0\n' >"$rtmp/bin/omarchy-hw-aarch64"
machine
SWAP_SOURCE="/dev/mapper/root[/@]" setup --force --no-rebuild || fail "setup on an ARM computer" "$(<"$rtmp/out")"
[[ -f $drop_in && $(<"$drop_in") == 'KERNEL_CMDLINE[default]+=" resume=/dev/mapper/root resume_offset=4242"' ]] ||
  fail "setup sets hibernation up on an ARM computer" "$(<"$rtmp/out")"
grep -Fqx "$rtmp/swap/swapfile none swap noauto,pri=0 0 0" "$rtmp/fstab" &&
  [[ -f $rtmp/systemd/omarchy-hibernate-swap.service && -f $rtmp/systemd/systemd-logind.service.d/10-omarchy-hibernate-swap.conf ]] ||
  fail "fresh setup keeps the swapfile for hibernation alone" "$(cat "$rtmp/fstab" "$rtmp/out")"
printf '#!/bin/bash\nexit 1\n' >"$rtmp/bin/omarchy-hw-aarch64"
pass "an ARM computer gets hibernation when its owner asks"

# Existing configured machines must migrate on an ordinary rerun. Real file
# identity/content survive: no replacement allocation, even with no free space.
legacy_machine() {
  machine "$uuid_line"
  rm "$rtmp/swap"
  mv "$rtmp/fs/@swap" "$rtmp/fs/@/swap"
  ln -s "$rtmp/fs/@/swap" "$rtmp/swap"
  printf '/@/swap\n' >"$rtmp/mounted"
  printf 'UUID=%s %s btrfs defaults,subvol=/@/swap,subvolid=257 0 0\n' "$uuid" "$rtmp/swap" >"$rtmp/fstab"
  printf 'unrelated /data ext4 defaults 0 2\n' >>"$rtmp/fstab"
  printf 'preserve this swapfile\n' >"$rtmp/swap/swapfile"
}
legacy_machine
inode=$(stat -c %i "$rtmp/swap/swapfile")
FREE_BYTES=0 SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "normal rerun migrates nested swap" "$(<"$rtmp/out")"
[[ ! -d $rtmp/fs/@/swap && $(stat -c %i "$rtmp/swap/swapfile") == "$inode" &&
  $(<"$rtmp/swap/swapfile") == "preserve this swapfile" ]] || fail "migration preserves swapfile identity and data"
grep -q "subvol=@swap" "$rtmp/fstab" && ! grep -q 'subvolid=\|subvol=/@/swap' "$rtmp/fstab" ||
  fail "migration rewrites old mount options" "$(<"$rtmp/fstab")"
grep -Fxq 'unrelated /data ext4 defaults 0 2' "$rtmp/fstab" || fail "migration preserves unrelated fstab entries"
pass "ordinary rerun moves nested swap without replacing it and repairs fstab"

for operation in swapoff umount mv; do
  legacy_machine
  if FAIL_OPERATION=$operation SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force; then
    fail "migration stops when $operation fails"
  fi
  [[ -f $rtmp/fs/@/swap/swapfile && ! -d $rtmp/fs/@swap && $(<"$drop_in") == "$uuid_line" ]] ||
    fail "failed $operation preserves old swap and resume settings"
  SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force || fail "migration can retry after $operation fails" "$(<"$rtmp/out")"
done
pass "swapoff, unmount and rename failures preserve swap and allow retry"

# An interruption immediately after rename must still leave a bootable mount
# entry: subvolume IDs survive renames, unlike the old @/swap pathname.
legacy_machine
if FAIL_OPERATION=sync SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force; then
  fail "report interruption after moving swap"
fi
[[ -f $rtmp/fs/@swap/swapfile && ! -d $rtmp/fs/@/swap ]] &&
  grep -q 'subvolid=257' "$rtmp/fstab" && ! grep -q 'subvol=/@/swap' "$rtmp/fstab" ||
  fail "interrupted move leaves fstab on the stable ID"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "retry finalizes interrupted move" "$(<"$rtmp/out")"
grep -q 'subvol=@swap' "$rtmp/fstab" && ! grep -q subvolid= "$rtmp/fstab" || fail "retry finalizes persistent swap path"
pass "an interrupted rename leaves a valid subvolume-ID mount until retry"

for layout in unrelated ambiguous; do
  legacy_machine
  if [[ $layout == unrelated ]]; then
    printf '/other\n' >"$rtmp/mounted"
  else
    mkdir "$rtmp/fs/@swap"
  fi
  if SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force; then fail "refuse $layout swap layout"; fi
  [[ -f $rtmp/fs/@/swap/swapfile && $(<"$drop_in") == "$uuid_line" ]] || fail "refusal preserves existing swap and resume"
done
pass "unrelated mounts and ambiguous layouts are refused without overwriting swap"

# A matching subvolume name on a different filesystem is not our swap.
# Exercise the ordinary configured fast path, not only forced migration.
machine "$uuid_line"
cp "$rtmp/fstab" "$rtmp/fstab.before"
if ROOT_TEST_UUID=another-filesystem setup; then
  fail "configured fast path refuses an @swap mounted from another filesystem"
fi
cmp -s "$rtmp/fstab.before" "$rtmp/fstab" && [[ $(<"$drop_in") == "$uuid_line" ]] ||
  fail "foreign @swap refusal leaves mount and resume configuration unchanged"
pass "configured fast path verifies swap filesystem ownership"

for result in skip interrupt; do
  legacy_machine
  if (SWAP_SOURCE="/dev/nvme0n1p2[/@]" REBUILD_RESULT=$result setup --force) 2>/dev/null; then
    fail "forced migration reports a failed rebuild ($result)"
  fi
  [[ -f $rtmp/var-lib/hibernation-resume-rebuild && -f $rtmp/swap/swapfile ]] ||
    fail "migration records pending rebuild before changing configured swap"
  : >"$rtmp/rebuilds"
  SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "ordinary retry rebuilds migration ($result)" "$(<"$rtmp/out")"
  SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "completed migration remains idempotent"
  [[ $(<"$rtmp/rebuilds") == "$uuid_line" && ! -e $rtmp/var-lib/hibernation-resume-rebuild ]] ||
    fail "migration retry rebuilds exactly once"
done
pass "a forced migration's failed or interrupted rebuild is retried normally"

for size in garbage 0 -1 8GB 999999999999999999999999G; do
  legacy_machine
  if SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force --size "$size"; then fail "reject invalid size $size"; fi
  [[ -f $rtmp/fs/@/swap/swapfile && ! -d $rtmp/fs/@swap ]] || fail "invalid size leaves working swap untouched"
done
for operation in space mkswapfile; do
  machine
  rm "$rtmp/swap/swapfile"
  if [[ $operation == space ]]; then
    if FREE_BYTES=0 SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force --size 8G; then fail "reject insufficient space"; fi
  else
    if FAIL_OPERATION=mkswapfile SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force --size 8G; then fail "report creation failure"; fi
  fi
  [[ ! -f $drop_in && ! -f $rtmp/mkinitcpio.conf.d/omarchy_resume.conf && ! -f $rtmp/swap/swapfile ]] || fail "failed creation leaves resume unconfigured"
  [[ -z $(find -L "$rtmp/swap" -mindepth 1 -maxdepth 1 -name '.omarchy-swap.*' -print) ]] || fail "failed creation removes its partial allocation"
done
pass "invalid sizes, insufficient space and creation failures are reported safely"

# Removing hibernation must also drop the resume parameters (Limine's drop-in
# here, through omarchy-boot-cmdline) and pending rebuild marker so a later setup writes a fresh offset for the new swapfile.
sed -e "s|/etc/mkinitcpio.conf.d|$rtmp/mkinitcpio.conf.d|g" \
  -e "s|/etc/fstab|$rtmp/fstab|g" \
  -e "s|SWAP_SUBVOLUME=\"/swap\"|SWAP_SUBVOLUME=\"$rtmp/swap\"|g" \
  -e "s|/etc/.fstab|$rtmp/.fstab|g" \
  -e "s|/etc/systemd/system|$rtmp/systemd|g" \
  -e "s|/var/lib/omarchy|$rtmp/var-lib|g" \
  "$ROOT/bin/omarchy-hibernation-remove" >"$rtmp/remove"
printf '#!/bin/bash\nexit 0\n' >"$rtmp/bin/gum"

chmod +x "$rtmp/bin/gum" "$rtmp/bin/swapoff"
machine "$uuid_line"
mkdir -p "$rtmp/var-lib"
: >"$rtmp/var-lib/hibernation-resume-rebuild"
mkdir -p "$rtmp/systemd/systemd-logind.service.d"
: >"$rtmp/systemd/omarchy-hibernate-swap.service"
: >"$rtmp/systemd/systemd-logind.service.d/10-omarchy-hibernate-swap.conf"
env PATH="$rtmp/bin:$ROOT/bin:$PATH" SWAP_FILE_PATH="$rtmp/swap/swapfile" DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" \
  OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
  bash "$rtmp/remove" >"$rtmp/out" 2>&1 || fail "hibernation remove succeeds" "$(<"$rtmp/out")"
[[ ! -e $rtmp/mkinitcpio.conf.d/omarchy_resume.conf && ! -e $drop_in && ! -e $rtmp/var-lib/hibernation-resume-rebuild ]] ||
  fail "hibernation remove deletes resume hook, Limine drop-in, and pending rebuild marker"
[[ $(<"$rtmp/rebuilds") == "built-without-drop-in" ]] ||
  fail "hibernation remove deletes resume.conf before rebuilding the boot image" "$(<"$rtmp/rebuilds")"
[[ ! -e $rtmp/systemd/omarchy-hibernate-swap.service && ! -e $rtmp/systemd/systemd-logind.service.d/10-omarchy-hibernate-swap.conf ]] ||
  fail "hibernation remove deletes what turns the swapfile on to hibernate"
[[ ! -f $rtmp/mounted && ! -d $rtmp/fs/@swap ]] || fail "removal unmounts and deletes top-level swap"
! grep -q "subvol=@swap" "$rtmp/fstab" || fail "removal drops the saved mount"
pass "hibernation remove cleans up mount, subvolume, resume drop-in and rebuild marker"

# A machine an older remove left half-removed (no hook, stale resume.conf) is repaired too.
machine
mkdir -p "$rtmp/limine-entry-tool.d"
printf '%s\n' "$uuid_line" >"$drop_in"
env PATH="$rtmp/bin:$ROOT/bin:$PATH" SWAP_FILE_PATH="$rtmp/swap/swapfile" DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" \
  OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
  bash "$rtmp/remove" >"$rtmp/out" 2>&1 || fail "hibernation remove repairs a half-removed machine" "$(<"$rtmp/out")"
[[ ! -e $drop_in && $(<"$rtmp/rebuilds") == "built-without-drop-in" ]] ||
  fail "hibernation remove deletes a leftover resume.conf before rebuilding" "$(<"$rtmp/rebuilds")"
pass "hibernation remove repairs a machine left with only resume.conf"

# If deleting resume.conf fails, remove stops before rebuilding the boot image.
machine "$uuid_line"
cat >"$rtmp/bin/rm" <<'SH'
#!/bin/bash
for arg in "$@"; do
  [[ $arg == */limine-entry-tool.d/resume.conf ]] && exit 1
done
exec /usr/bin/rm "$@"
SH
chmod +x "$rtmp/bin/rm"
if env PATH="$rtmp/bin:$ROOT/bin:$PATH" SWAP_FILE_PATH="$rtmp/swap/swapfile" DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" \
  OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
  bash "$rtmp/remove" >"$rtmp/out" 2>&1; then
  rm -f "$rtmp/bin/rm"
  fail "hibernation remove reports failure when resume.conf cannot be deleted"
fi
/usr/bin/rm -f "$rtmp/bin/rm"
[[ ! -s $rtmp/rebuilds ]] ||
  fail "hibernation remove does not rebuild when resume.conf deletion fails" "$(<"$rtmp/rebuilds")"
pass "hibernation remove stops before rebuilding if resume.conf deletion fails"

# If only the pending rebuild marker remains after a partial failure, retry still rebuilds.
machine
mkdir -p "$rtmp/var-lib"
: >"$rtmp/var-lib/hibernation-resume-rebuild"
env PATH="$rtmp/bin:$ROOT/bin:$PATH" SWAP_FILE_PATH="$rtmp/swap/swapfile" DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" \
  OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
  bash "$rtmp/remove" >"$rtmp/out" 2>&1 || fail "hibernation remove retries when only rebuild marker remains" "$(<"$rtmp/out")"
[[ ! -e $rtmp/var-lib/hibernation-resume-rebuild && $(<"$rtmp/rebuilds") == "built-without-drop-in" ]] ||
  fail "hibernation remove clears a leftover rebuild marker and rebuilds" "$(<"$rtmp/rebuilds")"
pass "hibernation remove finishes cleanup when only the rebuild marker remains"

# Removal must retain a failed rebuild marker after deleting the file and
# parameters; a retry with only that marker left still completes the boot work.
machine "$uuid_line"
if env PATH="$rtmp/bin:$ROOT/bin:$PATH" SWAP_FILE_PATH="$rtmp/swap/swapfile" DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" REBUILD_RESULT=skip \
  OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
  bash "$rtmp/remove" >"$rtmp/out" 2>&1; then fail "remove reports a failed rebuild"; fi
[[ -f $rtmp/var-lib/hibernation-resume-rebuild && ! -d $rtmp/fs/@swap ]] || fail "failed removal keeps pending boot work"
env PATH="$rtmp/bin:$ROOT/bin:$PATH" SWAP_FILE_PATH="$rtmp/swap/swapfile" DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" \
  OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
  bash "$rtmp/remove" >"$rtmp/out" 2>&1 || fail "retry completes partial removal" "$(<"$rtmp/out")"
[[ ! -f $rtmp/var-lib/hibernation-resume-rebuild ]] || fail "successful removal retry clears pending work"
pass "removal retries a failed boot rebuild even after the swapfile is gone"

# If setup stopped after creating the swapfile and fstab entry (before writing
# hook or drop-in), remove still cleans them up without rebuilding initramfs.
machine
mkdir -p "$rtmp/swap"
: >"$rtmp/swap/swapfile"
printf '# Btrfs swapfile for system hibernation\n%s none swap defaults,pri=0 0 0\n' "$rtmp/swap/swapfile" >"$rtmp/fstab"
env PATH="$rtmp/bin:$ROOT/bin:$PATH" SWAP_FILE_PATH="$rtmp/swap/swapfile" DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" \
  OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
  bash "$rtmp/remove" >"$rtmp/out" 2>&1 || fail "hibernation remove cleans up partial swapfile/fstab setup" "$(<"$rtmp/out")"
[[ ! -e $rtmp/swap/swapfile && ! -s $rtmp/rebuilds ]] ||
  fail "hibernation remove deletes partial swapfile without unnecessary rebuild" "$(<"$rtmp/out")"
! grep -Fq "$rtmp/swap/swapfile" "$rtmp/fstab" ||
  fail "hibernation remove deletes partial fstab entry" "$(<"$rtmp/fstab")"
pass "hibernation remove cleans up a partial swapfile and fstab setup"
machine
cat >"$rtmp/bin/free" <<'EOF'
#!/bin/bash
if [[ ${LC_ALL:-} == "C" ]]; then
  printf 'Mem: 31Gi 1Gi 30Gi\n'
else
  printf '内存： 31Gi 1Gi 30Gi\n'
fi
EOF

cat >"$rtmp/bin/gum" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >"$PROMPT_LOG"
exit 1
EOF

chmod +x "$rtmp/bin/free" "$rtmp/bin/gum"

LC_ALL='' PROMPT_LOG="$rtmp/prompt" SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup ||
  fail "hibernation setup reaches the prompt when the kernel offers disk" "$(<"$rtmp/out")"
[[ $(<"$rtmp/prompt") == "confirm Use 31Gi on boot drive to make hibernation available?" ]] ||
  fail "hibernation setup reads memory size independently of the user's locale"
pass "hibernation setup reads memory size independently of the user's locale"

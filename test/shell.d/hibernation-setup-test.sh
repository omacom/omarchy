#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Resume device: the real command, with every system path it writes moved into
# a scratch directory, so these cases run without hibernation on the machine.
# The kernel parameters go through the real omarchy-boot-cmdline and
# omarchy-boot-rebuild on a Limine machine, pointed at the scratch directory.
rtmp=$(mktemp -d)
trap 'rm -rf "$rtmp"' EXIT
swap_file=$rtmp/storage/swapfile
mkdir -p "$rtmp/bin" "$rtmp/sys" "$rtmp/sleep"
sed "s|/proc/meminfo|$rtmp/meminfo|g" "$ROOT/bin/omarchy-hibernation-functions" >"$rtmp/omarchy-hibernation-functions"
sed -e "s|/sys/power/|$rtmp/sys/|g" \
  -e "s|/etc/mkinitcpio.conf.d|$rtmp/mkinitcpio.conf.d|g" \
  -e "s|/etc/fstab|$rtmp/fstab|g" \
  -e "s|\"/swap|\"$rtmp/storage|g" \
  -e "s|/usr/lib/systemd/system-sleep|$rtmp/sleep|g" \
  -e "s|/etc/systemd/system|$rtmp/systemd|g" \
  -e "s|/var/lib/omarchy|$rtmp/var-lib|g" \
  "$ROOT/bin/omarchy-hibernation-setup" >"$rtmp/setup"

for command in omarchy-hw-aarch64-apple omarchy-hw-aarch64 omarchy-sleep-disabled omarchy-cmd-missing gum; do
  printf '#!/bin/bash\nexit 1\n' >"$rtmp/bin/$command"
done
printf '#!/bin/bash\necho limine\n' >"$rtmp/bin/omarchy-boot-backend"
printf '#!/bin/bash\nexit 0\n' >"$rtmp/bin/omarchy-boot-sync-initcpio"
printf '#!/bin/bash\n[[ -f $1 && $(<"$1") == "swap" ]]\n' >"$rtmp/bin/swaplabel"
printf '#!/bin/bash\necho "$*" >>"${SYSTEMCTL_LOG:-/dev/null}"\n' >"$rtmp/bin/systemctl"
printf '#!/bin/bash\n[[ $SWAP_FAILURE != "chattr" ]]\n' >"$rtmp/bin/chattr"
cat >"$rtmp/bin/df" <<'SH'
#!/bin/bash
echo "     Avail"
case ${!#} in
  "${SWAP_FILE_PATH%/*/*}") echo "  $ROOT_BYTES" ;;
  "${SWAP_FILE_PATH%/*}") echo "  $SWAP_BYTES" ;;
  "${SWAP_FILE_PATH%/*}"/*/swapfile) echo "  ${REMAINING_BYTES:-10737418240}" ;;
  *) exit 1 ;;
esac
SH
cat >"$rtmp/bin/swapon" <<'SH'
#!/bin/bash
if [[ $1 == --show* ]]; then
  [[ $SWAP_FAILURE == "swapon" ]] || echo "$SWAP_FILE_PATH"
else
  echo swapon >>"$SWAP_LOG"
  if [[ $SWAP_FAILURE == "replaced" ]]; then
    mv "$SWAP_FILE_PATH" "$SWAP_FILE_PATH.old"
    echo unrelated >"$SWAP_FILE_PATH"
    exit 1
  fi
  [[ $SWAP_FAILURE != "swapon" ]]
fi
SH
cat >"$rtmp/bin/stat" <<'SH'
#!/bin/bash
if [[ ${!#} == "${SWAP_FILE_PATH%/*}" ]]; then
  case $* in
    *%T*) echo "${SWAP_FS:-btrfs}"; exit ;;
    *%i*) echo "${SWAP_INODE:-256}"; exit ;;
  esac
fi
exec /usr/bin/stat "$@"
SH
cat >"$rtmp/bin/btrfs" <<'SH'
#!/bin/bash
case "$1 $2" in
  "subvolume show") [[ -d $3 && ${SWAP_INODE:-256} == "256" && $SWAP_FAILURE != "show" ]] ;;
  "subvolume create")
    echo create >>"$SWAP_LOG"
    [[ $SWAP_FAILURE != "create" ]] && mkdir "$3" ;;
  "subvolume delete") rmdir "$3" ;;
  "filesystem mkswapfile")
    echo "$4" >>"$SWAP_LOG"
    echo partial >"$5"
    case $SWAP_FAILURE in
      allocate) exit 1 ;;
      interrupt) echo swap >"$5"; kill -TERM "$PPID"; exit 0 ;;
      partial) exit 0 ;;
      collision) echo unrelated >"$SWAP_FILE_PATH" ;;
    esac
    echo swap >"$5" ;;
  "inspect-internal map-swapfile")
    [[ $LOOKUP == "fail" ]] && exit 1
    echo 4242 ;;
  *) exit 1 ;;
esac
SH
printf '#!/bin/bash\n[[ -f ${!#} ]] || exit 1\n[[ $2 == SOURCE ]] && echo "$SWAP_SOURCE"\n[[ $2 == UUID ]] && echo "$SWAP_UUID"\nexit 0\n' >"$rtmp/bin/findmnt"

# Root ownership is not the test's to give.
cat >"$rtmp/bin/sudo" <<'SH'
#!/bin/bash
if [[ $PRIVATE_SWAP == "yes" && ${!#} == "$SWAP_FILE_PATH" ]]; then
  chmod 700 "${SWAP_FILE_PATH%/*}"
  trap 'chmod 000 "${SWAP_FILE_PATH%/*}"' EXIT
  "$@"
  exit $?
fi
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
uuid_line="KERNEL_CMDLINE[default]+=\" resume=UUID=$uuid resume_offset=4242\""
drop_in=$rtmp/limine-entry-tool.d/resume.conf

# Fresh state; given a drop-in line, a machine hibernation was set up on before.
machine() {
  rm -rf "$rtmp/limine-entry-tool.d" "$rtmp/mkinitcpio.conf.d" "$rtmp/var-lib" "$rtmp/storage" "$rtmp/systemd" "$rtmp/sleep/keyboard-backlight"
  : >"$rtmp/sys/image_size"
  printf 'freeze mem disk\n' >"$rtmp/sys/state"
  printf 'MemTotal:  41943040 kB\n' >"$rtmp/meminfo"
  mkdir "$rtmp/storage"
  echo swap >"$swap_file"
  : >"$rtmp/swap-log"
  : >"$rtmp/fstab"
  : >"$rtmp/rebuilds"
  if (($#)); then
    mkdir -p "$rtmp/limine-entry-tool.d" "$rtmp/mkinitcpio.conf.d"
    printf 'HOOKS+=(resume)\n' >"$rtmp/mkinitcpio.conf.d/omarchy_resume.conf"
    printf '%s\n' "$1" >"$drop_in"
  fi
}

setup() {
  env PATH="$rtmp/bin:$ROOT/bin:$PATH" SYSTEMCTL_LOG="$rtmp/systemctl" SWAP_FILE_PATH="$swap_file" SWAP_LOG="$rtmp/swap-log" SWAP_SOURCE="$SWAP_SOURCE" SWAP_UUID="${SWAP_UUID-$uuid}" \
    OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
    DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" REBUILD_RESULT="${REBUILD_RESULT:-ok}" \
    bash "$rtmp/setup" "$@" >"$rtmp/out" 2>&1
}

expect_swap_failure() {
  if SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup "$@"; then
    fail "setup must report a swapfile failure" "$(<"$rtmp/out")"
  fi
  [[ ! -s $rtmp/fstab && ! -e $rtmp/systemd && ! -e $rtmp/sleep/keyboard-backlight &&
    ! -e $drop_in && ! -e $rtmp/mkinitcpio.conf.d && ! -s $rtmp/rebuilds ]] ||
    fail "swapfile failure stops before configuring hibernation" "$(<"$rtmp/out")"
}

# A 40 GiB machine needs 50 GiB free. Even unattended setup must stop a
# byte below that boundary, before creating anything or asking for approval.
enough=$((50 * 1024 * 1024 * 1024))
machine
rm -rf "$rtmp/storage"
ROOT_BYTES=$((enough - 1)) expect_swap_failure --force --no-rebuild
ROOT_BYTES=unknown expect_swap_failure
printf 'MemTotal: unknown kB\n' >"$rtmp/meminfo"
ROOT_BYTES=$enough expect_swap_failure --force
[[ ! -s $rtmp/swap-log && ! -e $rtmp/storage ]] || fail "preflight runs before creating the swap subvolume"
printf 'MemTotal:  41943040 kB\n' >"$rtmp/meminfo"
ROOT_BYTES=$enough SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force --no-rebuild ||
  fail "setup succeeds with exactly 10 GiB to spare" "$(<"$rtmp/out")"
grep -Fxq "41943040k" "$rtmp/swap-log" && [[ -f $swap_file && $(<"$drop_in") == "$uuid_line" ]] ||
  fail "setup allocates the full RAM size at the boundary" "$(<"$rtmp/out")"
pass "a new swapfile must leave 10 GiB free even under --force --no-rebuild"

machine
rm "$swap_file"
SWAP_INODE=2 SWAP_BYTES=0 expect_swap_failure --force
[[ -d $rtmp/storage && ! -s $rtmp/swap-log ]] || fail "low space leaves the snapshot placeholder in place"
SWAP_INODE=2 SWAP_BYTES=$enough SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force --no-rebuild ||
  fail "setup replaces an empty snapshot placeholder" "$(<"$rtmp/out")"
grep -Fxq create "$rtmp/swap-log" && [[ -f $swap_file && $(<"$drop_in") == "$uuid_line" ]] ||
  fail "the restored swapfile is created in a new subvolume"
pass "setup recovers an empty swap directory after snapshot restore"

machine
rm "$swap_file"
SWAP_FAILURE=show SWAP_BYTES=$enough expect_swap_failure --force
[[ -s $rtmp/out ]] || fail "setup explains why it cannot verify the swap subvolume"
SWAP_FS=ext4 SWAP_INODE=300 SWAP_BYTES=$enough expect_swap_failure --force
echo keep >"$rtmp/storage/.keep"
SWAP_INODE=300 SWAP_BYTES=$enough expect_swap_failure --force
[[ $(<"$rtmp/storage/.keep") == "keep" && ! -s $rtmp/swap-log ]] || fail "setup preserves unrelated files and unverified subvolumes"
mv "$rtmp/storage" "$rtmp/other"
ln -s "$rtmp/other" "$rtmp/storage"
SWAP_BYTES=$enough expect_swap_failure --force
[[ -L $rtmp/storage && ! -s $rtmp/swap-log && -s $rtmp/out ]] || fail "setup reports and refuses a symlink"
pass "setup refuses unsafe swap directories without changing them"

machine
rm "$swap_file"
ROOT_BYTES=$enough SWAP_BYTES=0 expect_swap_failure --force
[[ ! -s $rtmp/swap-log && -d $rtmp/storage ]] || fail "setup checks the filesystem holding an existing swap subvolume"
SWAP_BYTES=$enough REMAINING_BYTES=$((10 * 1024 * 1024 * 1024 - 1)) expect_swap_failure --force
[[ $(<"$rtmp/swap-log") == "41943040k" && -z $(ls -A "$rtmp/storage") ]] ||
  fail "if allocation eats into the reserve, setup drops the staged file before activation"
SWAP_BYTES=$enough SWAP_FAILURE=swapon expect_swap_failure --force
[[ -d $rtmp/storage && -z $(ls -A "$rtmp/storage") ]] || fail "failed activation preserves an existing subvolume but not a new file"
SWAP_BYTES=$enough SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force || fail "setup can retry after activation fails" "$(<"$rtmp/out")"
[[ $(<"$rtmp/rebuilds") == "$uuid_line" ]] || fail "a retry rebuilds with the new swapfile"
pass "setup checks free space on the swap volume and can retry after activation fails"

for failure in create chattr allocate partial swapon; do
  machine
  rm -rf "$rtmp/storage"
  ROOT_BYTES=$enough SWAP_FAILURE=$failure expect_swap_failure --force
  [[ ! -e $rtmp/storage ]] || fail "setup cleans up its new swap subvolume after $failure fails" "$(<"$rtmp/out")"
done
pass "failed allocation or activation leaves no new swapfile or subvolume"

machine
rm "$swap_file"
mkdir "$rtmp/storage/.swapfile.omarchy.abcdef"
SWAP_BYTES=$enough SWAP_FAILURE=interrupt expect_swap_failure --force
[[ $(ls -A "$rtmp/storage") == ".swapfile.omarchy.abcdef" && -s $rtmp/swap-log ]] ||
  fail "interrupting allocation cleans only this run's private stage"
pass "interrupting allocation cleans only this run's private stage"

if (( EUID != 0 )); then
  machine
  # Only the sudo stub can see inside, like a root-owned 0700 /swap.
  chmod 000 "$rtmp/storage"
  status=0
  PRIVATE_SWAP=yes SWAP_BYTES=0 SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force --no-rebuild || status=$?
  chmod 700 "$rtmp/storage"
  (( status == 0 )) && [[ ! -s $rtmp/swap-log && $(<"$drop_in") == "$uuid_line" ]] ||
    fail "setup reuses a valid swapfile in a root-only subvolume" "$(<"$rtmp/out")"
  pass "setup reuses a valid swapfile in a root-only subvolume"
fi

machine
SWAP_BYTES=0 SWAP_FAILURE=swapon expect_swap_failure --force
[[ $(<"$swap_file") == "swap" && $(<"$rtmp/swap-log") == "swapon" ]] ||
  fail "an existing swapfile needs no extra space and survives failed activation"
for failure in collision replaced; do
  rm "$swap_file"
  SWAP_BYTES=$enough SWAP_FAILURE=$failure expect_swap_failure --force
  [[ $(<"$swap_file") == "unrelated" ]] || fail "setup leaves a file that appeared during allocation or activation alone"
done
pass "setup leaves existing files alone"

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

# A machine set up before the swapfile was kept for hibernation alone swaps to it
# at every boot; a rerun stops that and installs what turns it on to hibernate.
machine "$uuid_line"
printf '# Btrfs swapfile for system hibernation\n%s\tnone\tswap\tdefaults,pri=0\t0 0\n' "$swap_file" >"$rtmp/fstab"
rm -rf "$rtmp/systemd" && mkdir -p "$rtmp/systemd" && : >"$rtmp/systemctl"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "setup converts an always-on swapfile" "$(<"$rtmp/out")"
grep -Fqx "$swap_file none swap noauto,pri=0 0 0" "$rtmp/fstab" &&
  [[ -f $rtmp/systemd/omarchy-hibernate-swap.service && -f $rtmp/systemd/systemd-logind.service.d/10-omarchy-hibernate-swap.conf ]] &&
  grep -Fqx "enable omarchy-hibernate-swap.service" "$rtmp/systemctl" ||
  fail "setup keeps an always-on swapfile for hibernation alone" "$(cat "$rtmp/fstab" "$rtmp/systemctl" "$rtmp/out")"
pass "setup keeps an always-on swapfile for hibernation alone"

machine "$uuid_line"
printf '%s none swap defaults,pri=0 0 0\n' "$swap_file" >"$rtmp/fstab"
rm -rf "$rtmp/systemd" && mkdir -p "$rtmp/systemd"
if OMARCHY_PATH="$rtmp/missing" SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup; then
  fail "setup reports a swapfile it could not set aside" "$(<"$rtmp/out")"
fi
grep -Fqx "$swap_file none swap defaults,pri=0 0 0" "$rtmp/fstab" ||
  fail "a failed install leaves the swapfile in use at boot" "$(<"$rtmp/fstab")"
pass "a failed install leaves the swapfile in use at boot"

# A failed offset or device lookup warns without aborting unattended callers
# (--force --no-rebuild), writes neither hook nor drop-in, and stays retryable.
machine
mkdir -p "$rtmp/limine-entry-tool.d"
printf '%s\n' "$uuid_line" >"$drop_in"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" LOOKUP=fail setup --force --no-rebuild ||
  fail "a failed offset lookup does not abort unattended setup" "$(<"$rtmp/out")"
[[ ! -e $rtmp/mkinitcpio.conf.d/omarchy_resume.conf && ! -s $rtmp/rebuilds && $(<"$drop_in") == "$uuid_line" ]] ||
  fail "a failed offset lookup leaves no hook, no rebuild and the drop-in as it was" "$(<"$rtmp/out")"
SWAP_SOURCE="" SWAP_UUID="" setup --force --no-rebuild ||
  fail "a failed device lookup does not abort unattended setup" "$(<"$rtmp/out")"
[[ ! -e $rtmp/mkinitcpio.conf.d/omarchy_resume.conf && ! -s $rtmp/rebuilds && $(<"$drop_in") == "$uuid_line" ]] ||
  fail "a failed device lookup leaves no hook, no rebuild and the drop-in as it was" "$(<"$rtmp/out")"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup --force || fail "setup after the lookup recovers" "$(<"$rtmp/out")"
[[ $(tail -n1 "$rtmp/rebuilds") == "$uuid_line" ]] || fail "the retry rebuilds with the resume parameters" "$(<"$rtmp/rebuilds")"
pass "a failed offset or device lookup warns non-fatally and leaves setup retryable"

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
grep -Fqx "$swap_file none swap noauto,pri=0 0 0" "$rtmp/fstab" &&
  [[ -f $rtmp/systemd/omarchy-hibernate-swap.service && -f $rtmp/systemd/systemd-logind.service.d/10-omarchy-hibernate-swap.conf ]] ||
  fail "fresh setup keeps the swapfile for hibernation alone" "$(cat "$rtmp/fstab" "$rtmp/out")"
printf '#!/bin/bash\nexit 1\n' >"$rtmp/bin/omarchy-hw-aarch64"
pass "an ARM computer gets hibernation when its owner asks"

# Removing hibernation must also drop the resume parameters (Limine's drop-in
# here, through omarchy-boot-cmdline) and pending rebuild marker so a later setup writes a fresh offset for the new swapfile.
sed -e "s|/etc/mkinitcpio.conf.d|$rtmp/mkinitcpio.conf.d|g" \
  -e "s|/etc/fstab|$rtmp/fstab|g" \
  -e "s|SWAP_SUBVOLUME=\"/swap\"|SWAP_SUBVOLUME=\"$rtmp/swap\"|g" \
  -e "s|/etc/systemd/system|$rtmp/systemd|g" \
  -e "s|/run/omarchy-hibernate-swap|$rtmp/hibernate-swap|g" \
  -e "s|/var/lib/omarchy|$rtmp/var-lib|g" \
  "$ROOT/bin/omarchy-hibernation-remove" >"$rtmp/remove"
printf '#!/bin/bash\nexit 0\n' >"$rtmp/bin/gum"
printf '#!/bin/bash\nexit 0\n' >"$rtmp/bin/swapoff"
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
pass "hibernation remove cleans up the Limine resume drop-in and rebuild marker"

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

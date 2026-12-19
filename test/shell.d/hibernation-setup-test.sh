#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Resume device: the real command, with every system path it writes moved into
# a scratch directory, so these cases run without hibernation on the machine.
# The kernel parameters go through the real omarchy-boot-cmdline and
# omarchy-boot-rebuild on a Limine machine, pointed at the scratch directory.
rtmp=$(mktemp -d)
trap 'rm -rf "$rtmp"' EXIT
mkdir -p "$rtmp/bin" "$rtmp/sys" "$rtmp/sleep"
policy=$rtmp/sleep-policy/90-omarchy-kernel-upgrade.conf
installed=$rtmp/usr/lib/modules/$(uname -r)/modules.builtin
mkdir -p "${installed%/*}"
touch "$installed"
sed -e "s|/run/systemd/sleep.conf.d|$rtmp/sleep-policy|g" -e "s|/\$builtin|$rtmp/\$builtin|g" \
  "$ROOT/bin/omarchy-hibernation-kernel-guard" >"$rtmp/bin/omarchy-hibernation-kernel-guard"
sed -e "s|/\$builtin|$rtmp/\$builtin|g" \
  "$ROOT/bin/omarchy-hibernation-kernel-reconcile" >"$rtmp/bin/omarchy-hibernation-kernel-reconcile"
printf '#!/bin/bash\nexit 1\n' >"$rtmp/bin/systemd-detect-virt"
printf '#!/bin/bash\nexit "${PACMAN_STATUS:-0}"\n' >"$rtmp/bin/pacman"
sed -e "s|/sys/power/|$rtmp/sys/|g" \
  -e "s|/etc/mkinitcpio.conf.d|$rtmp/mkinitcpio.conf.d|g" \
  -e "s|/usr/bin/omarchy-hibernation-kernel-guard|$rtmp/bin/omarchy-hibernation-kernel-guard|g" \
  -e "s|/usr/bin/omarchy-hibernation-kernel-reconcile|$rtmp/bin/omarchy-hibernation-kernel-reconcile|g" \
  -e "s|/etc/pacman.d|$rtmp/pacman.d|g" \
  -e "s|/etc/fstab|$rtmp/fstab|g" \
  -e "s|/swap/swapfile|$rtmp/swapfile|g" \
  -e "s|/usr/lib/systemd/system-sleep|$rtmp/sleep|g" \
  -e "s|/etc/systemd/system|$rtmp/systemd|g" \
  -e "s|/etc/default/limine|$rtmp/default-limine|g" \
  -e "s|/var/lib/omarchy|$rtmp/var-lib|g" \
  "$ROOT/bin/omarchy-hibernation-setup" >"$rtmp/setup"

for command in omarchy-hw-aarch64-apple omarchy-hw-aarch64 omarchy-sleep-disabled omarchy-cmd-missing gum; do
  printf '#!/bin/bash\nexit 1\n' >"$rtmp/bin/$command"
done
printf '#!/bin/bash\necho limine\n' >"$rtmp/bin/omarchy-boot-backend"
printf '#!/bin/bash\nexit 0\n' >"$rtmp/bin/swaplabel"
printf '#!/bin/bash\necho "$*" >>"${SYSTEMCTL_LOG:-/dev/null}"\nif [[ $1 == disable ]]; then exit "${SYSTEMCTL_DISABLE_STATUS:-0}"; fi\n' >"$rtmp/bin/systemctl"
printf '#!/bin/bash\n[[ $1 == --show ]] && echo "$SWAP_FILE_PATH"\nexit 0\n' >"$rtmp/bin/swapon"
printf '#!/bin/bash\nif [[ $1 == inspect-internal ]]; then [[ ${LOOKUP:-} == fail ]] && exit 1; echo 4242; fi\nexit 0\n' >"$rtmp/bin/btrfs"
printf '#!/bin/bash\n[[ $2 == SOURCE ]] && echo "$SWAP_SOURCE"\n[[ $2 == UUID ]] && echo "$SWAP_UUID"\nexit 0\n' >"$rtmp/bin/findmnt"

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
uuid_line="KERNEL_CMDLINE[default]+=\" resume=UUID=$uuid resume_offset=4242\""
drop_in=$rtmp/limine-entry-tool.d/resume.conf

# Fresh state; given a drop-in line, a machine hibernation was set up on before.
machine() {
  rm -rf "$rtmp/limine-entry-tool.d" "$rtmp/mkinitcpio.conf.d" "$rtmp/var-lib"
  : >"$rtmp/sys/image_size"
  printf 'freeze mem disk\n' >"$rtmp/sys/state"
  : >"$rtmp/swapfile"
  : >"$rtmp/fstab"
  : >"$rtmp/rebuilds"
  if (($#)); then
    mkdir -p "$rtmp/limine-entry-tool.d" "$rtmp/mkinitcpio.conf.d"
    printf 'HOOKS+=(resume)\n' >"$rtmp/mkinitcpio.conf.d/omarchy_resume.conf"
    printf '%s\n' "$1" >"$drop_in"
  fi
}

setup() {
  env PATH="$rtmp/bin:$ROOT/bin:$PATH" SYSTEMCTL_LOG="$rtmp/systemctl" SWAP_FILE_PATH="$rtmp/swapfile" SWAP_SOURCE="$SWAP_SOURCE" SWAP_UUID="${SWAP_UUID-$uuid}" \
    OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
    DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" REBUILD_RESULT="${REBUILD_RESULT:-ok}" \
    OMARCHY_HIBERNATION_PAUSE_FILE="$policy" OMARCHY_HIBERNATION_SLEEP_HOOK="$rtmp/sleep/omarchy-hibernation-resume-kernel" OMARCHY_LIMINE_ESP="$rtmp/esp" OMARCHY_EFIVARS_DIR="$rtmp/efivars" \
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

# A machine set up before the swapfile was kept for hibernation alone swaps to it
# at every boot; a rerun stops that and installs what turns it on to hibernate.
machine "$uuid_line"
printf '# Btrfs swapfile for system hibernation\n%s\tnone\tswap\tdefaults,pri=0\t0 0\n' "$rtmp/swapfile" >"$rtmp/fstab"
rm -rf "$rtmp/systemd" && mkdir -p "$rtmp/systemd" && : >"$rtmp/systemctl"
SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup || fail "setup converts an always-on swapfile" "$(<"$rtmp/out")"
grep -Fqx "$rtmp/swapfile none swap noauto,pri=0 0 0" "$rtmp/fstab" &&
  [[ -f $rtmp/systemd/omarchy-hibernate-swap.service && -f $rtmp/systemd/systemd-logind.service.d/10-omarchy-hibernate-swap.conf ]] &&
  grep -Fqx "enable omarchy-hibernate-swap.service" "$rtmp/systemctl" &&
  grep -Fqx "enable --now omarchy-hibernation-reconcile.path" "$rtmp/systemctl" &&
  [[ -f $rtmp/systemd/omarchy-hibernation-reconcile.path && -f $rtmp/systemd/omarchy-hibernation-reconcile.service &&
    -f $rtmp/pacman.d/hooks/95-omarchy-hibernation-resume.hook && -x $rtmp/sleep/omarchy-hibernation-resume-kernel ]] ||
  fail "setup keeps an always-on swapfile for hibernation alone" "$(cat "$rtmp/fstab" "$rtmp/systemctl" "$rtmp/out")"
pass "setup keeps an always-on swapfile for hibernation alone"

machine "$uuid_line"
printf '%s none swap defaults,pri=0 0 0\n' "$rtmp/swapfile" >"$rtmp/fstab"
rm -rf "$rtmp/systemd" && mkdir -p "$rtmp/systemd"
if OMARCHY_PATH="$rtmp/missing" SWAP_SOURCE="/dev/nvme0n1p2[/@]" setup; then
  fail "setup reports a swapfile it could not set aside" "$(<"$rtmp/out")"
fi
grep -Fqx "$rtmp/swapfile none swap defaults,pri=0 0 0" "$rtmp/fstab" ||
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
grep -Fqx "$rtmp/swapfile none swap noauto,pri=0 0 0" "$rtmp/fstab" &&
  [[ -f $rtmp/systemd/omarchy-hibernate-swap.service && -f $rtmp/systemd/systemd-logind.service.d/10-omarchy-hibernate-swap.conf ]] ||
  fail "fresh setup keeps the swapfile for hibernation alone" "$(cat "$rtmp/fstab" "$rtmp/out")"
printf '#!/bin/bash\nexit 1\n' >"$rtmp/bin/omarchy-hw-aarch64"
pass "an ARM computer gets hibernation when its owner asks"

# Removing hibernation must also drop the resume parameters (Limine's drop-in
# here, through omarchy-boot-cmdline) and pending rebuild marker so a later setup writes a fresh offset for the new swapfile.
sed -e "s|/etc/mkinitcpio.conf.d|$rtmp/mkinitcpio.conf.d|g" \
  -e "s|/etc/pacman.d|$rtmp/pacman.d|g" \
  -e "s|/run/systemd/sleep.conf.d|$rtmp/sleep-policy|g" \
  -e "s|/etc/fstab|$rtmp/fstab|g" \
  -e "s|SWAP_SUBVOLUME=\"/swap\"|SWAP_SUBVOLUME=\"$rtmp/swap\"|g" \
  -e "s|/etc/systemd/system|$rtmp/systemd|g" \
  -e "s|/usr/lib/systemd/system-sleep|$rtmp/sleep|g" \
  -e "s|/var/lib/omarchy|$rtmp/var-lib|g" \
  "$ROOT/bin/omarchy-hibernation-remove" >"$rtmp/remove"
printf '#!/bin/bash\nexit 0\n' >"$rtmp/bin/gum"
printf '#!/bin/bash\nexit 0\n' >"$rtmp/bin/swapoff"
chmod +x "$rtmp/bin/gum" "$rtmp/bin/swapoff"
machine "$uuid_line"
kernel_hook=$rtmp/pacman.d/hooks/90-omarchy-hibernation-kernel.hook
mkdir -p "${policy%/*}" "${kernel_hook%/*}"
touch "$policy" "$kernel_hook" "${kernel_hook%/*}/95-omarchy-hibernation-resume.hook"
mkdir -p "$rtmp/sleep" "$rtmp/systemd/omarchy-hibernation-reconcile.path.d"
touch "$rtmp/sleep/omarchy-hibernation-resume-kernel" "$rtmp/systemd/omarchy-hibernation-reconcile.path" \
  "$rtmp/systemd/omarchy-hibernation-reconcile.service" "$rtmp/systemd/omarchy-hibernation-reconcile.path.d/esp.conf"
mkdir -p "$rtmp/var-lib"
: >"$rtmp/var-lib/hibernation-resume-rebuild"
mkdir -p "$rtmp/systemd/systemd-logind.service.d"
: >"$rtmp/systemd/omarchy-hibernate-swap.service"
: >"$rtmp/systemd/systemd-logind.service.d/10-omarchy-hibernate-swap.conf"
remove_hibernation() {
  env PATH="$rtmp/bin:$ROOT/bin:$PATH" SWAP_FILE_PATH="$rtmp/swap/swapfile" DROP_IN="$drop_in" REBUILD_LOG="$rtmp/rebuilds" \
    OMARCHY_BOOT_LIMINE_DROPINS="$rtmp/limine-entry-tool.d" OMARCHY_BOOT_CMDLINE_DIR="$rtmp/cmdline.d" \
    bash "$rtmp/remove" >"$rtmp/out" 2>&1
}
if SYSTEMCTL_DISABLE_STATUS=1 remove_hibernation; then
  fail "hibernation remove reports a swap service teardown failure"
fi
[[ -e $kernel_hook && -e $policy ]] || fail "failed removal leaves the kernel hook and pause active"
pass "hibernation stays paused when removal fails"
remove_hibernation || fail "hibernation remove succeeds" "$(<"$rtmp/out")"
[[ ! -e $kernel_hook && ! -e $policy ]] || fail "removing hibernation removes its kernel hook and pause"
[[ ! -e ${kernel_hook%/*}/95-omarchy-hibernation-resume.hook && ! -e $rtmp/sleep/omarchy-hibernation-resume-kernel &&
  ! -e $rtmp/systemd/omarchy-hibernation-reconcile.path && ! -e $rtmp/systemd/omarchy-hibernation-reconcile.service &&
  ! -e $rtmp/systemd/omarchy-hibernation-reconcile.path.d ]] ||
  fail "removing hibernation removes the resume hook, sleep hook and path unit"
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

# Exercise the ALPM target list and the transient policy without changing the host.
guard() { PATH="$rtmp/bin:$PATH" "$rtmp/bin/omarchy-hibernation-kernel-guard" "$@"; }
printf 'usr/lib/modules/other-kernel/modules.builtin\n' | guard
[[ ! -e $policy ]] || fail "an unrelated kernel upgrade leaves sleep available"
printf 'usr/lib/modules/%s/modules.builtin\n' "$(uname -r)" | guard
for mode in Hibernation HybridSleep SuspendThenHibernate; do
  grep -Fxq "Allow$mode=no" "$policy" || fail "kernel upgrade must disable $mode for this boot"
done
pass "only an update touching the running kernel pauses disk-backed sleep"
rm -f "$policy"
guard --check-installed
[[ ! -e $policy ]] || fail "installing the guard keeps the matching kernel available"
PACMAN_STATUS=1 guard --check-installed
[[ -e $policy ]] || fail "the first update also pauses hibernation if it already replaced the kernel"
pass "installing the hook detects an already replaced kernel"
rm "$policy"
machine
PACMAN_STATUS=1 SWAP_SOURCE="/dev/mapper/root[/@]" setup --force --no-rebuild || fail "setting up hibernation after an update" "$(<"$rtmp/out")"
[[ -f $policy ]] || fail "setting hibernation up again pauses it until the replaced kernel reboots"
pass "re-enabling hibernation before reboot restores the kernel pause"

# Resume entries on Limine, from a fixture limine.conf. The image is checked by
# lsinitcpio in reality; the stub reports what each fixture UKI holds. LoaderInfo
# is what the boot loader that started this boot writes about itself. The
# running command line, the probe's stamp and the lock stay in the scratch
# directory too.
esp=$rtmp/esp
efivars=$rtmp/efivars
mkdir -p "$esp/EFI/Linux" "$efivars"
export OMARCHY_PROC_CMDLINE=$rtmp/proc-cmdline OMARCHY_HIBERNATION_ONESHOT_STAMP=$rtmp/oneshot-ok OMARCHY_HIBERNATION_RESUME_LOCK=$rtmp/resume.lock
echo "quiet splash" >"$OMARCHY_PROC_CMDLINE"
efivar() { { printf '\x07\x00\x00\x00'; printf '%s' "$2" | iconv -f UTF-8 -t UTF-16LE; printf '\x00\x00'; } >"$efivars/$1-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"; }
efivar LoaderInfo "Limine 12.11.3"
cat >"$esp/limine.conf" <<'CONF'
/+Omarchy
  //linux-omarchy
  comment: Kernel version: 7.3.6-18-omarchy
  path: boot():/EFI/Linux/live-new.efi#abc
  //linux-old
  comment: Kernel version: 7.3.6-17-omarchy
  path: boot():/EFI/Linux/live-old.efi#abc
  //Snapshots
     ///2026-12-16 21:28:03
     ////linux-omarchy
     comment: Kernel version: 7.3.6-17-omarchy
     path: boot():/EFI/Linux/snap-old.efi#abc
     ///2026-12-10 08:00:00
     ////linux-omarchy
     comment: Kernel version: 7.3.6-17-omarchy
     path: boot():/EFI/Linux/snap-older.efi#abc
CONF
cp "$esp/limine.conf" "$rtmp/limine.conf.full"
touch "$esp"/EFI/Linux/{live-new,live-old,snap-old,snap-older}.efi
cat >"$rtmp/bin/lsinitcpio" <<'SH'
#!/bin/bash
case ${2##*/} in
  live-new.efi) echo "==> Kernel: 7.3.6-18-omarchy" ;;
  *) echo "==> Kernel: 7.3.6-17-omarchy" ;;
esac
[[ -z ${IMAGE_CMDLINE:-} ]] || echo "==> Command line: $IMAGE_CMDLINE"
[[ -n ${NO_RESUME:-} ]] || echo "  udev resume"
SH
printf '#!/bin/bash\n[[ -n ${FAKE_UNAME:-} ]] && echo "$FAKE_UNAME" || exec /usr/bin/uname "$@"\n' >"$rtmp/bin/uname"
printf '#!/bin/bash\nexit 0\n' >"$rtmp/bin/logger"
chmod +x "$rtmp/bin/lsinitcpio" "$rtmp/bin/uname" "$rtmp/bin/logger"
entry() {
  env PATH="$rtmp/bin:$ROOT/bin:$PATH" OMARCHY_LIMINE_ESP="$esp" OMARCHY_EFIVARS_DIR="$efivars" \
    "$ROOT/bin/omarchy-hibernation-resume-entry" "$@"
}
live=Omarchy/linux-old
snapshot="Omarchy/Snapshots/2026-12-16 21:28:03/linux-omarchy"

[[ $(entry find 7.3.6-17-omarchy) == "$live" ]] || fail "a live entry for the running kernel wins over snapshots" "$(entry find 7.3.6-17-omarchy)"
sed -i '/live-old.efi/s/.*/  path: boot():\/EFI\/Linux\/gone.efi#abc/' "$esp/limine.conf"
[[ $(entry find 7.3.6-17-omarchy) == "$snapshot" ]] || fail "the newest snapshot is chosen when no live entry has the kernel" "$(entry find 7.3.6-17-omarchy)"
if NO_RESUME=1 entry find 7.3.6-17-omarchy >/dev/null; then fail "an image without the resume hook is not an entry that can resume"; fi
if entry find 7.3.6-99-omarchy >/dev/null; then fail "only an exact kernel match qualifies"; fi
efivar LoaderInfo "systemd-boot 258"
if entry find 7.3.6-17-omarchy >/dev/null; then fail "no entry is offered when systemd-boot started the machine"; fi
rm "$efivars/LoaderInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"
if entry find 7.3.6-17-omarchy >/dev/null; then fail "no entry is offered without EFI boot loader information"; fi
efivar LoaderInfo "Limine 12.11.3"
[[ $(entry next-kernel) == 7.3.6-18-omarchy ]] || fail "the next boot loads the first kernel entry" "$(entry next-kernel)"
pass "resume entry selection: live over snapshot, newest first, exact kernel, resume hook, started by Limine"

# An entry must look for the image where this boot does: a snapshot from before
# the swapfile was made again carries a stale resume_offset.
older="Omarchy/Snapshots/2026-12-10 08:00:00/linux-omarchy"
cp "$esp/limine.conf" "$rtmp/limine.conf.saved"
echo "quiet resume=/dev/mapper/root resume_offset=100 splash" >"$OMARCHY_PROC_CMDLINE"
sed -i -e '/snap-old.efi/a\     cmdline: quiet resume=/dev/mapper/root resume_offset=99' \
  -e '/snap-older.efi/a\     cmdline: resume_offset=100 quiet resume=/dev/mapper/root' "$esp/limine.conf"
[[ $(entry find 7.3.6-17-omarchy) == "$older" ]] || fail "an entry with another resume_offset is skipped" "$(entry find 7.3.6-17-omarchy)"
sed -i '/snap-old.efi/{n;d}' "$esp/limine.conf"
[[ $(IMAGE_CMDLINE="resume=/dev/mapper/root resume_offset=100" entry find 7.3.6-17-omarchy) == "$snapshot" ]] ||
  fail "without a cmdline line the image's own command line counts"
[[ $(IMAGE_CMDLINE="quiet" entry find 7.3.6-17-omarchy) == "$older" ]] ||
  fail "an image whose command line has no resume parameters is skipped"
echo "resume=/dev/mapper/root resume_offset=100 quiet resume=/dev/mapper/root resume_offset=100" >"$OMARCHY_PROC_CMDLINE"
[[ $(IMAGE_CMDLINE="resume=/dev/mapper/root resume_offset=100" entry find 7.3.6-17-omarchy) == "$snapshot" ]] ||
  fail "a parameter repeated on this boot's command line still matches"
echo "quiet splash" >"$OMARCHY_PROC_CMDLINE"
[[ $(IMAGE_CMDLINE="quiet" entry find 7.3.6-17-omarchy) == "$snapshot" ]] ||
  fail "a boot without resume= compares nothing"
cp "$rtmp/limine.conf.saved" "$esp/limine.conf"
pass "resume entry selection: the entry's resume parameters match this boot's"

# The one-shot variable: attributes, then the entry as UTF-16LE with a NUL.
oneshot=$efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f
entry set Ab || fail "setting the one-shot entry"
[[ $(od -An -tx1 -v "$oneshot" | tr -d ' \n') == 07000000410062000000 ]] ||
  fail "the one-shot variable is attributes, UTF-16LE and a NUL" "$(od -An -tx1 -v "$oneshot")"
[[ $(entry pending) == Ab ]] || fail "the pending one-shot reads back" "$(entry pending)"
entry clear
[[ ! -e $oneshot && -z $(entry pending) ]] || fail "clearing removes the one-shot variable"
pass "the one-shot entry round-trips through set, pending and clear"

# A probe leaves nothing pending, reports a write that fails, never touches
# another tool's one-shot, and writes once per boot.
printf '#!/bin/bash\n[[ -n ${DD_FAIL:-} ]] && exit 1\nexec /usr/bin/dd "$@"\n' >"$rtmp/bin/dd"
chmod +x "$rtmp/bin/dd"
stamp=$OMARCHY_HIBERNATION_ONESHOT_STAMP
if DD_FAIL=1 entry probe Ab; then fail "a probe reports a one-shot that cannot be written"; fi
[[ ! -e $oneshot && ! -e $stamp ]] || fail "a failed probe leaves no one-shot and no stamp behind"
entry probe Ab || fail "a probe succeeds when the one-shot can be written"
[[ ! -e $oneshot && -e $stamp ]] || fail "a probe leaves no one-shot behind and records its success"
DD_FAIL=1 entry probe Ab || fail "a probe that succeeded this boot is not repeated"
rm -f "$stamp"
entry set omarchy-restore
DD_FAIL=1 entry probe Ab || fail "a probe leaves another tool's pending one-shot alone"
[[ $(entry pending) == omarchy-restore ]] || fail "a probe keeps another tool's one-shot" "$(entry pending)"
entry clear
# The sleep hook holds the lock while it finds and sets the entry.
flock "$OMARCHY_HIBERNATION_RESUME_LOCK" bash -c 'touch "$1"; sleep 1' _ "$rtmp/locked" &
until [[ -e $rtmp/locked ]]; do sleep 0.05; done
start=${EPOCHREALTIME/./}
entry probe Ab || fail "a probe waits for the lock and then succeeds"
(( ${EPOCHREALTIME/./} - start > 500000 )) || fail "a probe waits while the lock is held"
wait
rm -f "$stamp"
pass "probing the one-shot entry leaves nothing behind, respects a pending one, runs once per boot and waits for the lock"

# A BootNext other than this boot's entry (a boot-switch trial of systemd-boot)
# means the next boot is not Limine, so no one-shot is offered; BootNext equal to
# BootCurrent, or none, is no obstacle.
bootvar() { { printf '\x07\x00\x00\x00'; printf "$(printf '\\x%02x\\x%02x' $(($2 & 255)) $(($2 >> 8)))"; } >"$efivars/$1-8be4df61-93ca-11d2-aa0d-00e098032b8c"; }
bootvar BootCurrent 1
bootvar BootNext 1
[[ $(entry find 7.3.6-17-omarchy) == "$snapshot" ]] || fail "a BootNext equal to BootCurrent leaves the entry offered"
bootvar BootNext 2
if entry find 7.3.6-17-omarchy >/dev/null; then fail "no entry is offered while another boot entry is next"; fi
if entry set Ab; then fail "no one-shot is written while another boot entry is next"; fi
rm "$efivars/BootNext-8be4df61-93ca-11d2-aa0d-00e098032b8c"
[[ $(entry find 7.3.6-17-omarchy) == "$snapshot" ]] || fail "without BootNext the entry is offered"
rm "$efivars/BootCurrent-8be4df61-93ca-11d2-aa0d-00e098032b8c"
pass "a pending BootNext for another entry withholds the Limine one-shot"

# The sleep hook, run through the real entry command against the fixture.
sleep_hook=$rtmp/resume-sleep-hook
marker=$rtmp/resume-oneshot-marker
sed -e "s|^marker=.*|marker=$marker|" -e "s|^lock=.*|lock=$OMARCHY_HIBERNATION_RESUME_LOCK|" -e "s|^entry_command=.*|entry_command=$ROOT/bin/omarchy-hibernation-resume-entry|" \
  -e "s|^guard_command=.*|guard_command=$rtmp/bin/omarchy-hibernation-kernel-guard|" \
  "$ROOT/default/systemd/system-sleep/omarchy-hibernation-resume-kernel" >"$sleep_hook"
hook() {
  env PATH="$rtmp/bin:$ROOT/bin:$PATH" OMARCHY_LIMINE_ESP="$esp" OMARCHY_EFIVARS_DIR="$efivars" FAKE_UNAME="${RUNNING:-7.3.6-17-omarchy}" \
    SYSTEMD_SLEEP_ACTION="${2:-}" bash "$sleep_hook" "$1" suspend
}
for action in hibernate hybrid-sleep; do
  hook pre "$action"
  [[ $(entry pending) == "$snapshot" && $(<"$marker") == "$snapshot" ]] || fail "$action sets the one-shot when the next kernel differs" "$(entry pending)"
  hook post "$action"
  [[ -z $(entry pending) && ! -e $marker ]] || fail "waking without a reboot clears the one-shot we set after $action"
done
hook pre suspend
[[ -z $(entry pending) && ! -e $marker ]] || fail "plain suspend sets no one-shot"
RUNNING=7.3.6-18-omarchy hook pre hibernate
[[ -z $(entry pending) && ! -e $marker ]] || fail "no one-shot when the next boot loads the running kernel"
# Another tool's one-shot (omarchy-boot-sync's restore boot) is never ours to clear.
entry set omarchy-restore
hook post hibernate
[[ $(entry pending) == omarchy-restore ]] || fail "post leaves a one-shot it did not set" "$(entry pending)"
hook pre hibernate
entry set omarchy-restore
hook post hibernate
[[ $(entry pending) == omarchy-restore && ! -e $marker ]] || fail "post leaves a one-shot that replaced ours" "$(entry pending)"
entry clear
pass "the sleep hook sets the one-shot for hibernate and hybrid-sleep and clears only its own"

# A one-shot that can't be written can't veto this hibernation, so once the
# running kernel is replaced the hook pauses the later ones.
rm -f "$policy"
DD_FAIL=1 hook pre hibernate
[[ -z $(entry pending) && ! -e $marker ]] || fail "a failed one-shot leaves nothing set and no marker"
grep -Fxq "AllowHibernation=no" "$policy" || fail "a one-shot that fails to write pauses hibernation for later sleeps"
rm -f "$policy"
hook pre hibernate
[[ ! -e $policy ]] || fail "a one-shot that is written does not pause hibernation"
hook post hibernate
# No entry at sleep time (it went without a config change, or BootNext was set by hand).
RUNNING=7.3.6-99-omarchy hook pre hibernate
[[ -z $(entry pending) && ! -e $marker ]] || fail "no entry leaves nothing set and no marker"
grep -Fxq "AllowHibernation=no" "$policy" || fail "no entry at hibernate time pauses hibernation for later sleeps"
rm -f "$policy"
# A non-default kernel that is still installed can be picked at boot by hand.
for running in 7.3.6-99-omarchy 7.3.6-17-omarchy; do
  mkdir -p "$rtmp/usr/lib/modules/$running"
  touch "$rtmp/usr/lib/modules/$running/modules.builtin"
done
RUNNING=7.3.6-99-omarchy hook pre hibernate
[[ ! -e $policy ]] || fail "no entry for an installed non-default kernel keeps hibernation"
DD_FAIL=1 hook pre hibernate
[[ ! -e $policy && -z $(entry pending) ]] || fail "a failed one-shot for an installed kernel keeps hibernation"
rm -rf "$rtmp/usr/lib/modules/7.3.6-99-omarchy" "$rtmp/usr/lib/modules/7.3.6-17-omarchy"
pass "the sleep hook pauses hibernation when the one-shot cannot be written or no entry is found, once the kernel is replaced"

# Reconcile's probe holds the lock while it sets and clears the variable.
rm -f "$rtmp/locked"
flock "$OMARCHY_HIBERNATION_RESUME_LOCK" bash -c 'touch "$1"; sleep 1' _ "$rtmp/locked" &
until [[ -e $rtmp/locked ]]; do sleep 0.05; done
start=${EPOCHREALTIME/./}
hook pre hibernate
(( ${EPOCHREALTIME/./} - start > 500000 )) || fail "the sleep hook waits while the probe holds the lock"
wait
[[ $(entry pending) == "$snapshot" ]] || fail "the sleep hook sets the one-shot once the lock is free"
hook post hibernate
pass "the sleep hook waits for the probe's lock"

# Reconcile moves the pause both ways, as entries come and go without a transaction.
mkdir -p "$rtmp/sleep" "${policy%/*}"
cp "$sleep_hook" "$rtmp/sleep/omarchy-hibernation-resume-kernel"
chmod +x "$rtmp/sleep/omarchy-hibernation-resume-kernel"
reconcile() {
  env PATH="$rtmp/bin:$ROOT/bin:$PATH" OMARCHY_LIMINE_ESP="$esp" OMARCHY_EFIVARS_DIR="$efivars" \
    OMARCHY_HIBERNATION_PAUSE_FILE="$policy" OMARCHY_HIBERNATION_SLEEP_HOOK="$rtmp/sleep/omarchy-hibernation-resume-kernel" \
    "$@" "$rtmp/bin/omarchy-hibernation-kernel-reconcile" >"$rtmp/out" 2>&1
}
rm -f "$policy"
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=1
[[ ! -e $policy ]] && [[ $(<"$rtmp/out") == "Hibernation stays available"* ]] ||
  fail "a qualifying entry says hibernation stays available even when the pause was already lifted" "out: $(<"$rtmp/out")"
touch "$policy"
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=1
[[ ! -e $policy ]] && [[ $(<"$rtmp/out") == "Hibernation stays available"* ]] || fail "a qualifying entry lifts the pause" "policy: $(ls $policy 2>&1) out: $(<"$rtmp/out")"
# The entries rotate away.
printf '/+Omarchy\n  //linux-omarchy\n  comment: Kernel version: 7.3.6-18-omarchy\n  path: boot():/EFI/Linux/live-new.efi#abc\n' >"$esp/limine.conf"
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=1
grep -Fxq "AllowHibernation=no" "$policy" || fail "the pause returns when the last entry for the running kernel is gone"
cp "$rtmp/limine.conf.full" "$esp/limine.conf"
# Without the sleep hook nothing would point the next boot at the entry.
chmod -x "$rtmp/sleep/omarchy-hibernation-resume-kernel"
rm -f "$policy"
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=1
[[ -e $policy ]] || fail "hibernation stays paused when the sleep hook is not installed"
chmod +x "$rtmp/sleep/omarchy-hibernation-resume-kernel"
rm -f "$policy"
efivar LoaderInfo "systemd-boot 258"
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=1
[[ -e $policy ]] || fail "hibernation stays paused when Limine did not start this boot"
efivar LoaderInfo "Limine 12.11.3"
# A one-shot that can't be written can't be relied on, and the pause says so.
# The probe ran above; this is a new boot as far as it knows.
rm -f "$policy" "$stamp"
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=1 DD_FAIL=1
[[ -e $policy && $(<"$rtmp/out") != *"stays available"* ]] || fail "hibernation stays paused when the one-shot cannot be written" "out: $(<"$rtmp/out")"
rm -f "$policy"
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=1
[[ ! -e $policy && ! -e $efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f ]] || fail "a working one-shot lifts the pause and leaves nothing pending"
# A boot-switch trial puts another loader's entry in BootNext.
bootvar BootCurrent 1
bootvar BootNext 2
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=1
[[ -e $policy ]] || fail "hibernation stays paused while another loader's entry is next"
rm -f "$policy"
bootvar BootNext 1
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=1
[[ ! -e $policy ]] || fail "a BootNext equal to this boot leaves hibernation available"
rm -f "$efivars"/Boot{Current,Next}-8be4df61-93ca-11d2-aa0d-00e098032b8c
# Kernel still owned by its package (a reinstall, or a rebuild with the same
# release): the pause is left as the guard set it, and nothing is probed.
running_builtin=$rtmp/usr/lib/modules/7.3.6-17-omarchy/modules.builtin
mkdir -p "${running_builtin%/*}"
touch "$running_builtin" "$policy"
rm -f "$stamp"
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=0
[[ -e $policy && ! -e $stamp ]] || fail "an installed running kernel leaves the pause as it is"
rm -f "$policy"
reconcile FAKE_UNAME=7.3.6-17-omarchy PACMAN_STATUS=0
[[ ! -e $policy ]] || fail "an installed running kernel is left alone"
rm -f "$running_builtin"
pass "reconcile pauses and resumes hibernation as entries for the replaced kernel come and go"

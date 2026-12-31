#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if [[ -z ${APPLY_TMP_SANDBOX:-} ]]; then
  if unshare --user --map-root-user --mount true 2>/dev/null; then
    APPLY_TMP_SANDBOX=1 exec unshare --user --map-root-user --mount bash "$0"
  fi
  skip "no unprivileged user namespace; skipping /tmp on disk"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp"/{bin,etc/tmpfiles.d,etc/systemd/system}
[[ ! -d /etc/alternatives ]] || cp -rP /etc/alternatives "$test_tmp/etc/"
touch "$test_tmp/etc/fstab"

# The real command, writing to a disposable /etc and /run. Only the btrfs
# volume is replaced, by a directory.
cat >"$test_tmp/bin/findmnt" <<'SH'
#!/bin/bash
[[ ! -e $TEST_TMP/non-btrfs-live ]] || exit 1
echo '/dev/mapper/root[/@]'
SH
cat >"$test_tmp/bin/mount" <<'SH'
#!/bin/bash
[[ $* == "-t btrfs -o subvolid=5 /dev/mapper/root /run/omarchy-apply-tmp" ]]
SH
cat >"$test_tmp/bin/umount" <<'SH'
#!/bin/bash
if [[ $1 == "-l" ]]; then shift; fi
if [[ -d $1/@tmp ]]; then
  getfattr -n user.omarchy.tmp --only-values "$1/@tmp" >"$TEST_TMP/tag" 2>/dev/null
  stat -c %a "$1/@tmp" >"$TEST_TMP/mode"
  rm -rf "$1/@tmp"
fi
SH
cat >"$test_tmp/bin/btrfs" <<'SH'
#!/bin/bash
case "$1 $2" in
  "subvolume show") [[ -e ${@: -1}/.subvol ]] ;;
  "subvolume delete") rm -r "${@: -1}" ;;
  *) mkdir -p "${@: -1}" && : >"${@: -1}/.subvol" ;;
esac
SH
chmod +x "$test_tmp"/bin/*
mount --bind "$test_tmp/etc" /etc
mount -t tmpfs tmpfs /run

apply() {
  TEST_TMP=$test_tmp PATH="$test_tmp/bin:$PATH" "$ROOT/bin/omarchy-apply-tmp"
}

unchanged() {
  local before out status=0
  before=$(</etc/fstab)
  out=$(apply) || status=$?
  (( status == 0 )) && [[ -z $out && $(</etc/fstab) == "$before" ]] ||
    fail "$1" "exit=$status fstab=$(</etc/fstab)"
  pass "$1"
}

root_line='UUID=abc / btrfs rw,noatime,subvolid=256,compress=zstd:1,x-systemd.growfs,subvol=/@ 0 0'

printf '%s\ntmpfs /tmp tmpfs size=4G 0 0\n' "$root_line" >/etc/fstab
unchanged "a /tmp already in fstab is left alone"

printf '%s\ntmpfs /tmp/ tmpfs size=4G 0 0\n' "$root_line" >/etc/fstab
unchanged "a /tmp/ with trailing slash in fstab is left alone"

printf '%s\nUUID=abc /mnt/other btrfs rw,subvol=/@tmp 0 0\n' "$root_line" >/etc/fstab
unchanged "an existing @tmp mount in fstab is left alone"

echo 'UUID=abc / ext4 rw 0 1' >/etc/fstab
unchanged "a root that isn't btrfs is left alone"

echo "$root_line" >/etc/fstab
: >"$test_tmp/non-btrfs-live"
unchanged "a non-btrfs live root such as a snapshot overlay is left alone"
rm "$test_tmp/non-btrfs-live"

ln -s /dev/null /etc/systemd/system/tmp.mount
unchanged "a masked tmp.mount is left alone"
rm /etc/systemd/system/tmp.mount

# An ordinary directory at @tmp (not a btrfs subvolume) must not be added to fstab.
mkdir -p /run/omarchy-apply-tmp/@tmp
unchanged "an ordinary @tmp directory is left alone"

mkdir -p /run/omarchy-apply-tmp/@tmp
touch /run/omarchy-apply-tmp/@tmp/.subvol
unchanged "an unrelated @tmp subvolume is left alone"

[[ -n $(apply) ]] || fail "/tmp moves to disk"
[[ $(tail -n1 /etc/fstab) == $'UUID=abc\t/tmp\tbtrfs\trw,compress=zstd:1,relatime,nosuid,nodev,subvol=/@tmp\t0\t0' ]] ||
  fail "fstab mounts @tmp with relatime and without noatime or growfs" "$(</etc/fstab)"
[[ $(<"$test_tmp/tag") == "1" ]] || fail "factory reset can identify the managed subvolume"
[[ $(<"$test_tmp/mode") == 1777 ]] || fail "@tmp is world-writable and sticky"
pass "/tmp moves to disk with relatime and the root's other options"
unchanged "a second run changes nothing"

top=/run/omarchy-apply-tmp
mkdir -p "$top"
mount -t tmpfs tmpfs "$top"
rm "$test_tmp/bin/umount"
echo "$root_line" >/etc/fstab
(cd "$top" && apply) >/dev/null
[[ ! -d $top ]] || fail "a busy top-level mount must be detached"
pass "cleanup detaches the mount even with an open working directory"

echo "$root_line" >/etc/fstab
printf '#!/bin/bash\nexit 32\n' >"$test_tmp/bin/umount"
printf '#!/bin/bash\nexit 28\n' >"$test_tmp/bin/setfattr"
chmod +x "$test_tmp/bin/"{umount,setfattr}
if apply; then fail "a failed ownership tag must stop the move"; fi
[[ ! -e $top/@tmp && $(</etc/fstab) == "$root_line" ]] || fail "a failed tag must leave the name free for retry"
rm "$test_tmp/bin/setfattr"

out=$(apply) || fail "cleanup failure must not fail a completed move"
[[ $(getfattr --only-values -n user.omarchy.tmp "$top/@tmp" 2>/dev/null) == "1" ]] || fail "retry installs a tagged subvolume"
pass "a failed ownership tag can be retried"
[[ -n $out ]] || fail "the caller still needs the reboot notice"
pass "a failed unmount preserves the reboot notice and exit status"

# systemd-tmpfiles itself, on a copy of the root with the rules it now reads.
root=$test_tmp/root
mkdir -p "$root/tmp/build" "$root/tmp/.hidden" \
  "$root/tmp/com.google.Chrome.abc" "$root/tmp/org.chromium.Chromium.def"
touch "$root/tmp/build/file" "$root/tmp/.hidden/dot" \
  "$root/tmp/com.google.Chrome.abc/SingletonCookie" \
  "$root/tmp/org.chromium.Chromium.def/SingletonCookie"
# Unscoped --remove (without --boot) leaves live /tmp files untouched.
printf 'q /tmp 1777 root root 10d\n' >"$test_tmp/arch-tmp.conf"
systemd-tmpfiles --root="$root" --remove \
  "$test_tmp/arch-tmp.conf" /etc/tmpfiles.d/omarchy-tmp.conf "$ROOT/etc/tmpfiles.d/omarchy-chromium.conf" 2>/dev/null
[[ -e $root/tmp/build/file && -e $root/tmp/.hidden/dot ]] ||
  fail "non-boot --remove keeps live temp files"
pass "non-boot --remove keeps live temp files"
# With a 0s age, regular files age out while x keeps browser singleton dirs
# (and boot-only R! does not fire during --clean).
printf 'q /tmp 1777 root root 0\n' >"$test_tmp/age-now.conf"
systemd-tmpfiles --root="$root" --clean \
  "$test_tmp/age-now.conf" /etc/tmpfiles.d/omarchy-tmp.conf "$ROOT/etc/tmpfiles.d/omarchy-chromium.conf" 2>/dev/null
[[ ! -e $root/tmp/build/file &&
  -e $root/tmp/com.google.Chrome.abc/SingletonCookie &&
  -e $root/tmp/org.chromium.Chromium.def/SingletonCookie ]] ||
  fail "cleaning ages out old files while keeping browser singleton directories" "$(ls -A "$root/tmp")"
pass "cleaning keeps recent files and browser singleton directories"
touch "$root/tmp/leftover" "$root/tmp/.dotfile"
systemd-tmpfiles --root="$root" --create --remove --boot \
  "$test_tmp/arch-tmp.conf" /etc/tmpfiles.d/omarchy-tmp.conf "$ROOT/etc/tmpfiles.d/omarchy-chromium.conf" 2>/dev/null
[[ -d $root/tmp && -z $(ls -A "$root/tmp") ]] ||
  fail "booting empties /tmp including dotfiles and old browser directories" "$(ls -A "$root/tmp")"
pass "booting empties /tmp including dotfiles and old browser directories"

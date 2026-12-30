#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"

# omarchy update's boot check through the real omarchy-update-boot, dispatcher
# and platform detector, inside the sudo boundary fixture: every other update
# step is a stub that records itself, and sudo records its arguments. A fake
# boot package's update-verify records itself and exits with the status it is
# given.
require_platform_fixtures "omarchy update's boot check on platform fixtures"

copy_boundary_file bin/omarchy-update
rm "$SUDO_TEST_ROOT/bin/omarchy-update-boot"
for command in omarchy-update-boot omarchy-lifecycle-dispatch omarchy-hw-platform; do
  ln -sfn "$ROOT/bin/$command" "$SUDO_TEST_ROOT/bin/$command"
done
export OMARCHY_UPDATE_LOGGED=1

tmp=$boundary_tmp/boot
mkdir -p "$tmp"
for platform in aarch64-apple aarch64 x86; do
  fake_platform "$tmp/$platform" "$platform"
done

# A lifecycle root whose update-verify exits with $2.
boot_package() {
  local lifecycle=$1 verify=$2
  rm -rf "$lifecycle"
  mkdir -p "$lifecycle/usr/lib/omarchy/mac-boot"
  printf '#!/bin/bash\necho update-verify >>%q\necho "the boot files do not match" >&2\nexit %s\n' "$tmp/boot-ran" "$verify" \
    >"$lifecycle/usr/lib/omarchy/mac-boot/update-verify"
  chmod 755 "$lifecycle"/usr/lib/omarchy/mac-boot/*
  chmod -R go-w "$lifecycle"
}
boot_package "$tmp/passing" 0
boot_package "$tmp/failing" 9
boot_package "$tmp/unverified" 1
mkdir -p "$tmp/none" "$tmp/older/usr/lib/omarchy/mac-boot" "$tmp/older/var/lib/pacman/local/omarchy-mac-boot-20260921-10"

# omarchy update -y on platform $1 with the boot package in lifecycle root $2.
# The platform's uname goes beside the stubbed steps, first on the PATH.
run_update() {
  local platform=$1 lifecycle=$2
  reset_boundary
  rm -f "$tmp/boot-ran"
  /usr/bin/cp "$tmp/$platform/bin/uname" "$SUDO_TEST_ROOT/bin/uname"
  status=0
  OMARCHY_PROC_ROOT="$tmp/$platform/proc" OMARCHY_LIFECYCLE_ROOT="$lifecycle" \
    "$SUDO_TEST_ROOT/bin/omarchy-update" -y >"$tmp/out" 2>"$tmp/err" || status=$?
}

# The line number of the first event in the sudo log that starts with $1.
at() {
  grep -n -m 1 -F -- "$1" "$SUDO_TEST_LOG" | cut -d: -f1
}

reboot_offered() {
  grep -q '^step:omarchy-update-restart --reboot-only' "$SUDO_TEST_LOG"
}

# x86 and plain aarch64: the boot check is a no-op, even with a
# failing boot-package entrypoint on disk, and nothing asks for root.
for platform in x86 aarch64; do
  run_update "$platform" "$tmp/failing"
  (( status == 0 )) || fail "$platform: an update reports success" "status $status: $(cat "$tmp/err")"
  [[ ! -e $tmp/boot-ran ]] || fail "$platform: no boot-package entrypoint runs" "$(cat "$tmp/boot-ran")"
  ! grep -q 'omarchy-lifecycle-dispatch' "$SUDO_TEST_LOG" || fail "$platform: the boot check asks for no root" "$(cat "$SUDO_TEST_LOG")"
  [[ ! -s $tmp/err ]] || fail "$platform: the boot check prints nothing" "$(cat "$tmp/err")"
  reboot_offered || fail "$platform: the reboot is offered" "$(cat "$SUDO_TEST_LOG")"
done
pass "x86 and plain aarch64 updates are unchanged: no boot check runs, nothing asks for root and the reboot is offered"

# Apple: verify runs once the last package step, AUR, is done, under the
# update's one authorization, before the reboot offer.
run_update aarch64-apple "$tmp/passing"
(( status == 0 )) || fail "apple: an update whose boot check passes reports success" "status $status: $(cat "$tmp/err")"
[[ $(cat "$tmp/boot-ran") == "update-verify" ]] || fail "apple: verify runs once" "$(cat "$tmp/boot-ran")"
aur=$(at 'step:omarchy-update-aur-pkgs') verify=$(at 'sudo omarchy-lifecycle-dispatch update-verify') hook=$(at 'step:omarchy-hook post-update')
[[ -n $aur && -n $verify && -n $hook ]] && (( hook < aur && aur < verify )) ||
  fail "apple: verify follows AUR" "$(cat "$SUDO_TEST_LOG")"
! grep -q '^sudo -k$' "$SUDO_TEST_LOG" ||
  fail "apple: verification shares the update's authorization" "$(cat "$SUDO_TEST_LOG")"
reboot_offered || fail "apple: a verified update offers the reboot"
pass "apple: verify runs as root through the boot package, and a verified update offers the reboot"

# omarchy-update-boot takes no operation, so a caller still asking for a
# preflight is a usage error rather than a verification.
status=0
"$SUDO_TEST_ROOT/bin/omarchy-update-boot" preflight >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "omarchy-update-boot refuses an argument" "status $status"
pass "omarchy-update-boot refuses an argument"

# A failed verification lets the update finish its remaining steps, then fails
# it without offering the reboot.
run_update aarch64-apple "$tmp/unverified"
(( status == 1 )) || fail "apple: a failed verification fails the update" "status $status: $(cat "$tmp/err")"
! reboot_offered || fail "apple: a failed verification offers no reboot"
grep -q '^step:omarchy-update-stay-awake stop' "$SUDO_TEST_LOG" ||
  fail "apple: after a failed verification Stay Awake is released" "$(cat "$SUDO_TEST_LOG")"
grep -q 'the boot files do not match' "$tmp/err" && grep -q 'The update is not finished' "$tmp/err" ||
  fail "apple: a failed verification says why, and that the update is not finished" "$(cat "$tmp/err")"
! grep -q 'Something went wrong during the update' "$tmp/out" "$tmp/err" || fail "apple: a failed verification is not reported as a crash"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified" "$XDG_STATE_HOME/omarchy/boot-unverified"
pass "apple: a failed verification fails the update, explained, with no reboot offered"

# A Mac without the boot package at all predates it: the update warns that its
# boot files were not verified and finishes, asking for no root.
run_update aarch64-apple "$tmp/none"
(( status == 0 )) && reboot_offered || fail "apple without the boot package: the update finishes and offers the reboot" "status $status: $(cat "$tmp/err")"
grep -q 'update-verify on aarch64-apple needs omarchy-mac-boot' "$tmp/err" && grep -q 'The boot files were not verified' "$tmp/err" ||
  fail "apple without the boot package: the update says the boot files were not verified" "$(cat "$tmp/err")"
! grep -q 'omarchy-lifecycle-dispatch' "$SUDO_TEST_LOG" || fail "apple without the boot package: nothing asks for root"
pass "apple: without the boot package the update warns that the boot files were not verified"

if OMARCHY_PROC_ROOT="$tmp/aarch64-apple/proc" OMARCHY_LIFECYCLE_ROOT="$tmp/none" OMARCHY_UPDATE_BOOT_SKIPPED_FILE=/dev/full \
  "$SUDO_TEST_ROOT/bin/omarchy-update-boot" 2>"$tmp/err"; then
  fail "a skipped verifier reported success after losing the skip indication"
fi

# A boot package from before update-verify is one package update away.
run_update aarch64-apple "$tmp/older"
(( status == 1 )) && ! reboot_offered || fail "apple: a boot package without update-verify fails the update" "status $status: $(cat "$tmp/err")"
grep -q 'which omarchy-mac-boot 20260921-10 does not provide; update omarchy-mac-boot' "$tmp/err" ||
  fail "apple: a boot package without update-verify is named with its version" "$(cat "$tmp/err")"
pass "apple: a boot package without update-verify fails the update and asks for its update"

# Overlapping Apple Silicon updates: an earlier passing verifier must not erase
# a newer shared boot-unverified marker written while it ran, whether no marker
# existed before or a prior marker was atomically replaced.
rm -rf "$tmp/raced"
mkdir -p "$tmp/raced/usr/lib/omarchy/mac-boot"
cat >"$tmp/raced/usr/lib/omarchy/mac-boot/update-verify" <<EOF
#!/bin/bash
marker=${OMARCHY_SYSTEM_STATE_DIR@Q}/boot-unverified
tmp_marker=\$(mktemp ${OMARCHY_SYSTEM_STATE_DIR@Q}/.boot-unverified.race.XXXXXX)
chmod 0644 "\$tmp_marker"
mv -f "\$tmp_marker" "\$marker"
exit 0
EOF
chmod 755 "$tmp/raced/usr/lib/omarchy/mac-boot/update-verify"
chmod -R go-w "$tmp/raced"

rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified" "$XDG_STATE_HOME/omarchy/boot-unverified"
run_update aarch64-apple "$tmp/raced"
(( status == 1 )) && ! reboot_offered ||
  fail "apple race (initially absent): update must refuse reboot when a newer boot-unverified marker exists" "status $status: $(cat "$tmp/err")"
[[ -f $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
  fail "apple race (initially absent): passing update erased concurrent boot-unverified marker"

run_update aarch64-apple "$tmp/raced"
(( status == 1 )) && ! reboot_offered ||
  fail "apple race (replaced marker): update must refuse reboot when a newer boot-unverified marker exists" "status $status: $(cat "$tmp/err")"
[[ -f $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
  fail "apple race (replaced marker): passing update erased newly replaced boot-unverified marker"

run_update aarch64-apple "$tmp/passing"
(( status == 0 )) && reboot_offered || fail "apple clean repair: update should succeed and offer reboot" "status $status: $(cat "$tmp/err")"
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
  fail "apple clean repair: passing update with matching stamp did not clear boot-unverified"
pass "apple: passing verifier preserves concurrent boot-unverified failures, refuses reboot, and clears stale ones"

# If omarchy-mac-boot disappears between the pre-auth check and omarchy-update-boot,
# the skipped check must NOT clear an existing boot-unverified marker or offer a reboot.
rm -rf "$tmp/vanishing"
mkdir -p "$tmp/vanishing/usr/lib/omarchy/mac-boot"
printf '#!/bin/bash\nexit 0\n' >"$tmp/vanishing/usr/lib/omarchy/mac-boot/update-verify"
chmod 755 "$tmp/vanishing/usr/lib/omarchy/mac-boot/update-verify"
chmod -R go-w "$tmp/vanishing"
mkdir -p "$OMARCHY_SYSTEM_STATE_DIR"
: >"$OMARCHY_SYSTEM_STATE_DIR/boot-unverified"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-boot"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-boot" <<EOF
#!/bin/bash
rm -rf ${tmp@Q}/vanishing/usr/lib/omarchy/mac-boot
exec ${ROOT@Q}/bin/omarchy-update-boot "\$@"
EOF
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-boot"
run_update aarch64-apple "$tmp/vanishing"
ln -sfn "$ROOT/bin/omarchy-update-boot" "$SUDO_TEST_ROOT/bin/omarchy-update-boot"
(( status == 0 )) && ! reboot_offered && [[ -f $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
  fail "apple: skipped check after package removal cleared boot-unverified, failed, or offered reboot" "status $status: $(cat "$tmp/err")"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified"
pass "apple: a verifier removed mid-update finishes without clearing boot-unverified or offering a reboot"

# Exercise the sudo publication path against the fixture's shared directory.
sed -i "s|/var/lib/omarchy|$OMARCHY_SYSTEM_STATE_DIR|g" "$SUDO_TEST_ROOT/bin/omarchy-update"
for outcome in 1 0; do
  boot_package "$tmp/expired" "$outcome"
  sed -i '2i rm -f "$SUDO_TEST_CACHE"' "$tmp/expired/usr/lib/omarchy/mac-boot/update-verify"
  OMARCHY_SYSTEM_STATE_DIR="" run_update aarch64-apple "$tmp/expired"
  if (( outcome )); then
    (( status == 1 )) && [[ -f $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
      fail "expired authorization left a failed verifier invisible to other accounts"
  else
    (( status == 0 )) && [[ ! -e $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
      fail "expired authorization left a shared failure after repair"
  fi
done
pass "apple: a verifier that outlives authorization can publish both failure and repair"

# If expired sudo re-authorization before omarchy-update-boot is cancelled after
# package changes, a persistent boot-unverified warning must be recorded.
rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified" "$XDG_STATE_HOME/omarchy/boot-unverified"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs" <<'STUB'
#!/bin/bash
[[ ${1:-} != "--pending" ]] || exit 1
exit 0
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-aur-pkgs"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-mise"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-mise" <<'STUB'
#!/bin/bash
/usr/bin/rm -f "$SUDO_TEST_CACHE"
: >"$SUDO_TEST_ROOT/fail-reauth"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-mise"
rm -f "$SUDO_TEST_ROOT/bin/sudo"
cat >"$SUDO_TEST_ROOT/bin/sudo" <<'STUB'
#!/bin/bash
if [[ -e $SUDO_TEST_ROOT/fail-reauth && $* == "true" && ! -e $SUDO_TEST_CACHE ]]; then
  exit 1
fi
exec "$SUDO_TEST_ROOT/mock/sudo" "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/sudo"
rm -f "$SUDO_TEST_ROOT/fail-reauth"
OMARCHY_SYSTEM_STATE_DIR="" run_update aarch64-apple "$tmp/passing"
(( status == 1 )) && ! reboot_offered && [[ -f $XDG_STATE_HOME/omarchy/boot-unverified ]] ||
  fail "apple: cancelled re-auth before boot verify left no persistent boot-unverified warning" "status $status: $(cat "$tmp/err")"
rm -f "$XDG_STATE_HOME/omarchy/boot-unverified" "$SUDO_TEST_ROOT/fail-reauth"
pass "apple: cancelled re-authorization before boot verify records a persistent boot-unverified warning"

# If mktemp fails (e.g. full /tmp or invalid TMPDIR) during boot verification,
# omarchy-update must still persist boot-unverified instead of exiting early.
rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified" "$XDG_STATE_HOME/omarchy/boot-unverified"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-mise"
ln -s test-step "$SUDO_TEST_ROOT/bin/omarchy-update-mise"
cat >"$SUDO_TEST_ROOT/bin/mktemp" <<'STUB'
#!/bin/bash
if (( $# == 0 )); then
  exit 1
fi
exec /usr/bin/mktemp "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/mktemp"
run_update aarch64-apple "$tmp/passing"
rm -f "$SUDO_TEST_ROOT/bin/mktemp"
(( status == 1 )) && ! reboot_offered && [[ -f $OMARCHY_SYSTEM_STATE_DIR/boot-unverified ]] ||
  fail "apple: mktemp failure during boot verify left no boot-unverified marker" "status $status: $(cat "$tmp/err")"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/boot-unverified"
pass "apple: mktemp failure during boot verify persists boot-unverified instead of aborting silently"

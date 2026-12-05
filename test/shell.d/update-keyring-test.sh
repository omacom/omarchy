#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
log_file="$test_tmp/keyring.log"
mkdir -p "$stub_bin"

# Behavior is driven by env vars so each case can pick its failure point:
# KEYRING_TEST_PKG_MISSING     exit status of omarchy-pkg-missing (default 1: installed)
# KEYRING_TEST_LIST_FAIL_ON    which --list-keys call fails, counted per run (default: none)
# KEYRING_TEST_WKD_STATUS      exit status of the WKD lookup of Omarchy's key (default 0)
# KEYRING_TEST_REINSTALL_STATUS exit status of the archlinux-keyring refresh (default 0)
# KEYRING_TEST_WARN=1          pacman prints --needed's notice and another warning
# KEYRING_TEST_ALARM_TRUST     starting validity of the Arch Linux ARM key: f (trusted),
#                              - (imported by pacman's prompt, untrusted) or empty (absent)
# KEYRING_TEST_ALARM_FIX       validity populate/lsign leave behind (default f)
# KEYRING_TEST_ALARM_ADD_STATUS exit status of adding the shipped Arch Linux ARM key (default 0)
alarm_key=68B3537F39A313B3E574D06777193F152BDBE6A6

cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash

printf 'sudo' >>"$KEYRING_TEST_LOG"
for arg in "$@"; do
  printf '\t%s' "$arg" >>"$KEYRING_TEST_LOG"
done
printf '\n' >>"$KEYRING_TEST_LOG"

alarm_key=68B3537F39A313B3E574D06777193F152BDBE6A6
trust_file="$KEYRING_TEST_DIR/alarm-trust"

if [[ $1 == "gpg" && ${*: -1} == "$alarm_key" ]]; then
  trust=$(cat "$trust_file" 2>/dev/null)
  [[ -n $trust ]] || exit 2
  printf 'tru::1:0:0:3:1:5\npub:%s:4096:1:77193F152BDBE6A6:1390085363:::-:::scESC::::::23::0:\n' "$trust"
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--populate" && $3 == "archlinuxarm" ]]; then
  echo "${KEYRING_TEST_ALARM_FIX:-f}" >"$trust_file"
  exit 0
fi

# Adding the shipped key imports it untrusted; the file has to exist.
if [[ $1 == "pacman-key" && $2 == "--add" && $3 == */$alarm_key.asc ]]; then
  [[ -f $3 ]] || exit 1
  status=${KEYRING_TEST_ALARM_ADD_STATUS:-0}
  (( status != 0 )) || echo - >"$trust_file"
  exit "$status"
fi

if [[ $1 == "pacman-key" && $2 == "--lsign-key" && $3 == "$alarm_key" ]]; then
  echo "${KEYRING_TEST_ALARM_FIX:-f}" >"$trust_file"
  exit 0
fi

# The package's install script populates the keys it ships, which only trusts
# the key if populating does.
if [[ $1 == "pacman" && $* == *archlinuxarm-keyring* && $(cat "$trust_file" 2>/dev/null) != "f" ]]; then
  echo "${KEYRING_TEST_ALARM_FIX:-f}" >"$trust_file"
fi

if [[ $1 == "pacman" && $2 == -Sy* ]]; then
  if [[ $2 == "-Sy" && ${3:-} == "--noconfirm" && $# == 3 && ${KEYRING_TEST_SYNC_STATUS:-0} != 0 ]]; then
    exit "$KEYRING_TEST_SYNC_STATUS"
  fi
  touch "$KEYRING_TEST_DIR/synced"
fi

if [[ $1 == "pacman-key" && $2 == "--list-keys" ]]; then
  calls_file="$KEYRING_TEST_DIR/list-calls"
  calls=$(( $(cat "$calls_file" 2>/dev/null || echo 0) + 1 ))
  echo "$calls" >"$calls_file"
  if [[ ${KEYRING_TEST_LIST_FAIL_ON:-} == "$calls" ]]; then
    exit 1
  fi
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--add" ]]; then
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--lsign-key" ]]; then
  exit 0
fi

if [[ $1 == "pacman" && $* == *archlinux-keyring* ]]; then
  # What --needed prints for a keyring that is already current, plus a
  # warning that must still reach the person running the update.
  if [[ ${KEYRING_TEST_WARN:-0} == 1 ]]; then
    echo "warning: archlinux-keyring-20260909-1 is up to date -- skipping" >&2
    echo "warning: omarchy-keyring-20251027-1 is up to date -- skipping" >&2
    echo "warning: some other warning" >&2
    echo " there is nothing to do"
  fi
  exit "${KEYRING_TEST_REINSTALL_STATUS:-0}"
fi

exit 0
SH
chmod +x "$stub_bin/sudo"

cat >"$stub_bin/omarchy-pkg-missing" <<'SH'
#!/bin/bash

exit "${KEYRING_TEST_PKG_MISSING:-1}"
SH
chmod +x "$stub_bin/omarchy-pkg-missing"

# KEYRING_TEST_ARM=1: Arch Linux ARM's keyring is installed.
# KEYRING_TEST_PLATFORM: the platform (default x86).
cat >"$stub_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash

[[ ($* == "archlinuxarm-keyring" && ${KEYRING_TEST_ARM:-0} == 1) || " ${KEYRING_TEST_INSTALLED:-} " == *" $* "* ]]
SH
chmod +x "$stub_bin/omarchy-pkg-present"

# KEYRING_TEST_SYNC: the keyrings the sync databases carry once synced (default:
# the installed ones). Before a sync there are no databases to carry anything.
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash

printf 'pacman' >>"$KEYRING_TEST_LOG"
printf '\t%s' "$@" >>"$KEYRING_TEST_LOG"
printf '\n' >>"$KEYRING_TEST_LOG"
if ! (( $# == 3 )) || [[ $1 != "-Si" || $2 != "--" || -z $3 ]]; then
  echo "unexpected: pacman $*" >>"$KEYRING_TEST_DIR/unexpected"
  exit 99
fi
[[ -f $KEYRING_TEST_DIR/synced ]] && [[ " ${KEYRING_TEST_SYNC-${KEYRING_TEST_INSTALLED:-}} " == *" $3 "* ]]
SH
chmod +x "$stub_bin/pacman"

cat >"$stub_bin/omarchy-hw-aarch64" <<'SH'
#!/bin/bash

[[ ${KEYRING_TEST_PLATFORM:-x86} == aarch64* ]]
SH
chmod +x "$stub_bin/omarchy-hw-aarch64"

cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash

printf 'pkg-add\t%s\n' "$1" >>"$KEYRING_TEST_LOG"
exit 0
SH
chmod +x "$stub_bin/omarchy-pkg-add"

# Omarchy's key comes from its WKD, looked up by an unprivileged gpg.
cat >"$stub_bin/gpg" <<'SH'
#!/bin/bash

if [[ " $* " == *" --locate-external-keys "* ]]; then
  printf 'wkd\t%s\n' "${*: -1}" >>"$KEYRING_TEST_LOG"
  exit "${KEYRING_TEST_WKD_STATUS:-0}"
fi
[[ " $* " != *" --export "* ]] || echo "key"
exit 0
SH
printf '#!/bin/bash\nexit "${KEYRING_TEST_GPGCONF_STATUS:-0}"\n' >"$stub_bin/gpgconf"
chmod +x "$stub_bin/gpg" "$stub_bin/gpgconf"

cat >"$stub_bin/pacman-conf" <<'SH'
#!/bin/bash

[[ $1 == DBPath ]] || exit 99
printf '%s/\n' "$KEYRING_TEST_DIR/package db"
SH
chmod +x "$stub_bin/pacman-conf"

# The platform's keyrings list is read at a fixed path; the test runs a copy
# rewritten to read a fixture there.
platform_keyrings="$test_tmp/platform-keyrings"
sed "s|/usr/share/omarchy-platform/keyrings|$platform_keyrings|" "$ROOT/bin/omarchy-update-keyring" >"$test_tmp/omarchy-update-keyring"
chmod +x "$test_tmp/omarchy-update-keyring"

run_keyring() {
  printf '%s\n' "${KEYRING_TEST_ALARM_TRUST-f}" >"$test_tmp/alarm-trust"
  rm -f "$test_tmp/synced"
  KEYRING_TEST_LOG="$log_file" \
    KEYRING_TEST_DIR="$test_tmp" \
    OMARCHY_PATH="$ROOT" \
    PATH="$stub_bin:$PATH" \
    "$test_tmp/omarchy-update-keyring" "$@"
}

# An existing database lock stops the refresh without touching the lock.
lock="$test_tmp/package db/db.lck"
mkdir -p "${lock%/*}"
printf 'lock fixture\n' >"$lock"
: >"$log_file"
if run_keyring >"$test_tmp/locked.out" 2>&1; then
  fail "update-keyring stops when the package database is locked"
fi
grep -Fq "$lock" "$test_tmp/locked.out" ||
  fail "update-keyring reports the configured lock path" "$(cat "$test_tmp/locked.out")"
grep -Fq "package manager" "$test_tmp/locked.out" ||
  fail "update-keyring explains what to check before retrying" "$(cat "$test_tmp/locked.out")"
[[ $(cat "$lock") == "lock fixture" && ! -s $log_file ]] ||
  fail "update-keyring leaves the lock alone and does not start package work"
rm "$lock"
pass "update-keyring reports the database lock without removing it"

# Everything healthy: the key and package are present, the reinstall works.
: >"$log_file"
rm -f "$test_tmp/list-calls"
# stderr goes through a pipe read to EOF: the script's filtering grep runs in a
# process substitution, which can still be writing after the script exits.
KEYRING_TEST_WARN=1 run_keyring 2>&1 >"$test_tmp/ok.out" | cat >"$test_tmp/ok.err"

grep -F "Keys are correct" "$test_tmp/ok.out" >/dev/null ||
  fail "update-keyring reports success when the keyring is healthy" "$(cat "$test_tmp/ok.out")"
pass "update-keyring reports success when the keyring is healthy"

grep -Eq $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring$' "$log_file" ||
  fail "update-keyring refreshes the Arch and Omarchy keyrings, installing only newer ones" "$(cat "$log_file")"
! grep -Eq $'^(sudo\tpacman\t-Sy(\t--noconfirm)?$|pacman\t)' "$log_file" ||
  fail "update-keyring syncs and looks up nothing more without platform keyrings" "$(cat "$log_file")"
pass "update-keyring refreshes the Arch and Omarchy keyrings, installing only newer ones"

if grep -F "is up to date" "$test_tmp/ok.err" >/dev/null || ! grep -Fx "warning: some other warning" "$test_tmp/ok.err" >/dev/null; then
  fail "update-keyring hides only the up-to-date notice of a current keyring" "$(cat "$test_tmp/ok.err")"
fi
pass "update-keyring hides only the up-to-date notice of a current keyring"

# An aarch64 machine keeps Arch Linux ARM's keyring current alongside Arch's.
: >"$log_file"
rm -f "$test_tmp/list-calls"
for platform in aarch64-apple aarch64; do
  : >"$log_file"
  rm -f "$test_tmp/list-calls"
  KEYRING_TEST_ARM=1 KEYRING_TEST_PLATFORM=$platform run_keyring >"$test_tmp/arm.out"
  grep -Eq $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tarchlinuxarm-keyring$' "$log_file" ||
    fail "update-keyring also refreshes Arch Linux ARM's keyring on $platform" "$(cat "$log_file")"
done
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_ARM=1 run_keyring >"$test_tmp/x86.out"
grep -Eq $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring$' "$log_file" ||
  fail "x86 refreshes only Arch's keyring, even with Arch Linux ARM's installed" "$(cat "$log_file")"
pass "aarch64 machines also refresh Arch Linux ARM's keyring where it is installed, x86 never"

# The platform package's list adds the installed keyrings it names, such as a
# platform repository's own, with no platform branch here.
printf '%s\n' '# Example' '' example-keyring archlinuxarm-keyring other-keyring example-keyring >"$platform_keyrings"
printf 'final-keyring' >>"$platform_keyrings"
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_ARM=1 KEYRING_TEST_PLATFORM=aarch64-apple KEYRING_TEST_INSTALLED="example-keyring final-keyring" KEYRING_TEST_SYNC="example-keyring final-keyring other-keyring archlinuxarm-keyring" run_keyring >"$test_tmp/platform.out"
grep -Eq $'^sudo\tpacman\t-S\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tarchlinuxarm-keyring\texample-keyring\tfinal-keyring$' "$log_file" ||
  fail "update-keyring refreshes the installed keyrings the platform names, once each" "$(cat "$log_file")"
pass "update-keyring refreshes the installed keyrings the platform names, once each"

for listed in 'example-keyring;reboot' '../example-keyring' 'example' '-Syu-keyring' 'example-keyring extra'; do
  printf '%s\n%s\n' "$listed" example-keyring >"$platform_keyrings"
  : >"$log_file"
  rm -f "$test_tmp/list-calls"
  KEYRING_TEST_INSTALLED=example-keyring run_keyring >"$test_tmp/invalid.out" 2>&1 ||
    fail "update-keyring carries on past a platform list line naming $listed" "$(cat "$test_tmp/invalid.out")"
  grep -qF "skipping $listed" "$test_tmp/invalid.out" ||
    fail "update-keyring warns about $listed" "$(cat "$test_tmp/invalid.out")"
  grep -Eq $'^sudo\tpacman\t-S\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\texample-keyring$' "$log_file" ||
    fail "update-keyring skips $listed and still refreshes the valid keyrings, and nothing else" "$(cat "$log_file")"
done
pass "update-keyring skips a platform list line naming anything but a keyring package, with a warning"

# A pacman.conf that dropped a platform repository before the platform package
# caught up leaves its installed keyring with nothing to install it from.
printf '%s\n' retired-keyring example-keyring >"$platform_keyrings"
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_INSTALLED="example-keyring retired-keyring" KEYRING_TEST_SYNC=example-keyring run_keyring >"$test_tmp/retired.out" 2>&1 ||
  fail "update-keyring carries on past an installed keyring no repository carries" "$(cat "$test_tmp/retired.out")"
grep -qF "Warning: skipping retired-keyring in $platform_keyrings: no configured repository carries it" "$test_tmp/retired.out" ||
  fail "update-keyring warns about a keyring no repository carries" "$(cat "$test_tmp/retired.out")"
grep -Eq $'^sudo\tpacman\t-S\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\texample-keyring$' "$log_file" ||
  fail "update-keyring refreshes only the platform keyrings a repository carries" "$(cat "$log_file")"
sync_line=$(grep -m1 -n $'^sudo\tpacman\t-Sy\t--noconfirm$' "$log_file" | cut -d: -f1 || true)
lookup_line=$(grep -m1 -n $'^pacman\t-Si' "$log_file" | cut -d: -f1 || true)
[[ -n $sync_line && -n $lookup_line ]] && (( sync_line < lookup_line )) ||
  fail "update-keyring syncs the databases before looking up a platform keyring" "$(cat "$log_file")"
(( $(grep -c $'^sudo\tpacman\t-Sy' "$log_file" || true) == 1 )) ||
  fail "update-keyring syncs the databases once when platform keyrings are checked" "$(cat "$log_file")"

# Every platform keyring retired: only Arch's and Omarchy's are refreshed.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_INSTALLED="example-keyring retired-keyring" KEYRING_TEST_SYNC="" run_keyring >"$test_tmp/retired-all.out" 2>&1 ||
  fail "update-keyring carries on when no repository carries any platform keyring" "$(cat "$test_tmp/retired-all.out")"
grep -Eq $'^sudo\tpacman\t-S\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring$' "$log_file" ||
  fail "update-keyring refreshes Arch's and Omarchy's keyrings when every platform keyring is retired" "$(cat "$log_file")"

# A failed pre-sync stops before any platform keyring lookup or install.
: >"$log_file"
rm -f "$test_tmp/list-calls"
sync_fail_status=0
KEYRING_TEST_INSTALLED="example-keyring" KEYRING_TEST_SYNC_STATUS=23 run_keyring >"$test_tmp/sync-fail.out" 2>&1 || sync_fail_status=$?
(( sync_fail_status == 23 )) ||
  fail "update-keyring propagates failure when the pre-lookup database sync fails" "status=$sync_fail_status"
grep -Eq $'^sudo\tpacman\t-Sy\t--noconfirm$' "$log_file" ||
  fail "update-keyring attempts the pre-lookup database sync before failing" "$(cat "$log_file")"
! grep -Eq $'^(pacman\t-Si|sudo\tpacman\t-Sy?\t--needed)' "$log_file" ||
  fail "update-keyring stops before lookup or install when pre-sync fails" "$(cat "$log_file")"
if grep -F "Keys are correct" "$test_tmp/sync-fail.out" >/dev/null; then
  fail "update-keyring does not report success when pre-sync fails" "$(cat "$test_tmp/sync-fail.out")"
fi
rm -f "$platform_keyrings"
pass "update-keyring skips an installed platform keyring no configured repository carries, with a warning"

# Key and package missing: the full populate path runs and verifies at the end,
# even when stopping the lookup's gpg daemons fails.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_PKG_MISSING=0 KEYRING_TEST_GPGCONF_STATUS=1 run_keyring >"$test_tmp/populate.out" 2>&1 ||
  fail "update-keyring populates a missing keyring even when stopping gpg's daemons fails" "$(cat "$test_tmp/populate.out")"

grep -F "Keys are correct" "$test_tmp/populate.out" >/dev/null ||
  fail "update-keyring populates a missing keyring and reports success" "$(cat "$test_tmp/populate.out")"
for expected in $'^wkd\tpkgs@omarchy.org$' $'pacman-key\t--add' 'lsign-key' $'pkg-add\tomarchy-keyring'; do
  grep -Eq "$expected" "$log_file" ||
    fail "update-keyring populates a missing keyring and reports success" "$(cat "$log_file")"
done
pass "update-keyring populates a missing keyring and reports success"

# A failed WKD lookup must stop the script, not end in "Keys are correct".
: >"$log_file"
rm -f "$test_tmp/list-calls"
mkdir -p "$test_tmp/scratch"
if KEYRING_TEST_PKG_MISSING=0 KEYRING_TEST_WKD_STATUS=1 KEYRING_TEST_GPGCONF_STATUS=1 TMPDIR="$test_tmp/scratch" run_keyring >"$test_tmp/recv.out" 2>&1; then
  fail "update-keyring fails when the WKD lookup fails"
fi
[[ -z $(ls -A "$test_tmp/scratch") ]] ||
  fail "update-keyring removes its temporary keyring when the WKD lookup fails" "$(ls -A "$test_tmp/scratch")"
if grep -F "Keys are correct" "$test_tmp/recv.out" >/dev/null; then
  fail "update-keyring fails when the WKD lookup fails" "$(cat "$test_tmp/recv.out")"
fi
if grep -q 'lsign-key' "$log_file"; then
  fail "update-keyring stops at the failed lookup instead of signing anyway" "$(cat "$log_file")"
fi
pass "update-keyring fails when the WKD lookup fails"

# A failed archlinux-keyring reinstall must not end in success either.
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_REINSTALL_STATUS=1 run_keyring >"$test_tmp/reinstall.out" 2>&1; then
  fail "update-keyring fails when the archlinux-keyring reinstall fails"
fi
if grep -F "Keys are correct" "$test_tmp/reinstall.out" >/dev/null; then
  fail "update-keyring fails when the archlinux-keyring reinstall fails" "$(cat "$test_tmp/reinstall.out")"
fi
pass "update-keyring fails when the archlinux-keyring reinstall fails"

# The closing check is what backs the success line: the first --list-keys
# passes (key present, populate skipped), the verifying one fails.
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_LIST_FAIL_ON=2 run_keyring >"$test_tmp/verify.out" 2>&1; then
  fail "update-keyring fails when the final key check fails"
fi
if grep -F "Keys are correct" "$test_tmp/verify.out" >/dev/null; then
  fail "update-keyring fails when the final key check fails" "$(cat "$test_tmp/verify.out")"
fi
pass "update-keyring fails when the final key check fails"

# x86 never asks after Arch Linux ARM's key.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_ALARM_TRUST= run_keyring >"$test_tmp/x86-alarm.out"
if grep -Eq 'archlinuxarm|gpg' "$log_file"; then
  fail "update-keyring leaves Arch Linux ARM's key alone on x86" "$(cat "$log_file")"
fi
pass "update-keyring leaves Arch Linux ARM's key alone on x86"

# aarch64 with the key trusted: nothing is bootstrapped again.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_ARM=1 KEYRING_TEST_PLATFORM=aarch64 run_keyring >"$test_tmp/arm-ok.out"
if grep -Eq $'pacman-key\t--(populate|add|lsign-key)\t(archlinuxarm|'"$alarm_key"'|.*/'"$alarm_key"'\.asc)' "$log_file"; then
  fail "update-keyring does not re-bootstrap a trusted Arch Linux ARM key" "$(cat "$log_file")"
fi
pass "update-keyring does not re-bootstrap a trusted Arch Linux ARM key"

# aarch64, package installed but never populated: populate it from the package
# before the refresh, whose packages that key signs.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_ARM=1 KEYRING_TEST_PLATFORM=aarch64 KEYRING_TEST_ALARM_TRUST= run_keyring >"$test_tmp/arm-populate.out"
grep -F "Keys are correct" "$test_tmp/arm-populate.out" >/dev/null ||
  fail "update-keyring populates an installed Arch Linux ARM keyring" "$(cat "$test_tmp/arm-populate.out")"
populate_line=$(grep -nE $'^sudo\tpacman-key\t--populate\tarchlinuxarm$' "$log_file" | cut -d: -f1 || true)
refresh_line=$(grep -nE $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tarchlinuxarm-keyring$' "$log_file" | cut -d: -f1 || true)
[[ -n $populate_line && -n $refresh_line ]] && (( populate_line < refresh_line )) ||
  fail "update-keyring populates an installed Arch Linux ARM keyring before the refresh" "$(cat "$log_file")"
pass "update-keyring populates an installed Arch Linux ARM keyring before the refresh"

# aarch64, package missing and the key only imported by pacman's prompt: add
# the copy Omarchy ships, sign it, then install the package with the refresh.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_PLATFORM=aarch64 KEYRING_TEST_ALARM_TRUST=- run_keyring >"$test_tmp/arm-recv.out"
grep -F "Keys are correct" "$test_tmp/arm-recv.out" >/dev/null ||
  fail "update-keyring bootstraps a missing Arch Linux ARM keyring" "$(cat "$test_tmp/arm-recv.out")"
for expected in $'^sudo\tpacman-key\t--add\t'"$ROOT/default/pacman/keys/$alarm_key"'\.asc$' \
  $'^sudo\tpacman-key\t--lsign-key\t'"$alarm_key"'$' \
  $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tarchlinuxarm-keyring$'; do
  grep -Eq "$expected" "$log_file" ||
    fail "update-keyring bootstraps a missing Arch Linux ARM keyring" "$(cat "$log_file")"
done
pass "update-keyring bootstraps a missing Arch Linux ARM keyring"

# A key that cannot be added stops before signing anything or touching
# archlinux-keyring.
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_PLATFORM=aarch64 KEYRING_TEST_ALARM_TRUST= KEYRING_TEST_ALARM_ADD_STATUS=1 \
  run_keyring >"$test_tmp/arm-recv-fail.out" 2>&1; then
  fail "update-keyring fails when the Arch Linux ARM key cannot be added"
fi
if grep -Eq $'lsign-key\t'"$alarm_key"$'|archlinux-keyring' "$log_file"; then
  fail "update-keyring fails when the Arch Linux ARM key cannot be added" "$(cat "$log_file")"
fi
pass "update-keyring fails when the Arch Linux ARM key cannot be added"

# A key that is present but still not trusted at the end must not pass: that
# is the state pacman reports as "unknown trust".
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_ARM=1 KEYRING_TEST_PLATFORM=aarch64 KEYRING_TEST_ALARM_TRUST=- KEYRING_TEST_ALARM_FIX=- \
  run_keyring >"$test_tmp/arm-untrusted.out" 2>&1; then
  fail "update-keyring fails while the Arch Linux ARM key is untrusted"
fi
if grep -F "Keys are correct" "$test_tmp/arm-untrusted.out" >/dev/null; then
  fail "update-keyring fails while the Arch Linux ARM key is untrusted" "$(cat "$test_tmp/arm-untrusted.out")"
fi
pass "update-keyring fails while the Arch Linux ARM key is untrusted"

[[ ! -s $test_tmp/unexpected ]] || fail "update-keyring calls pacman only to look up a platform keyring" "$(cat "$test_tmp/unexpected")"
pass "update-keyring calls pacman only to look up a platform keyring, after a sync"

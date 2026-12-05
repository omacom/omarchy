#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

unset GUM_STATUS
unset OMARCHY_UPDATE_FORCE
unset TEST_AVAILABLE_BYTES
unset TEST_DF_INVALID

source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
test_tmp="$boundary_tmp"
stub_bin="$SUDO_TEST_ROOT/bin"
test_home="$SUDO_TEST_HOME"
runtime_dir="$test_tmp/runtime"
snapshot_marker="$test_tmp/snapshot"
gum_marker="$test_tmp/gum"
system_pkgs_marker="$test_tmp/system-pkgs"
mkdir -p "$runtime_dir"
for command in omarchy-update omarchy-update-requires-free-space omarchy-update-confirm; do
  rm -f "$stub_bin/$command"
  copy_boundary_file "bin/$command"
done

run_update() {
  SUDO_TEST_HOME="$test_home" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  LC_ALL=C \
  OMARCHY_UPDATE_LOGGED=1 \
  TEST_AVAILABLE_BYTES=${TEST_AVAILABLE_BYTES:-$((9 * 1024 * 1024 * 1024))} \
  TEST_DF_INVALID=${TEST_DF_INVALID:-0} \
  TEST_CACHE_BYTES=${TEST_CACHE_BYTES:-} \
  TEST_PENDING=${TEST_PENDING:-} \
  OMARCHY_SNAPPER_CONFIG_PATH=${OMARCHY_SNAPPER_CONFIG_PATH:-$test_tmp/no-snapper} \
  SYSTEM_PKGS_MARKER="$system_pkgs_marker" \
  SNAPSHOT_MARKER="$snapshot_marker" \
  GUM_MARKER="$gum_marker" \
  GUM_STATUS=${GUM_STATUS:-1} \
    "$SUDO_TEST_ROOT/bin/omarchy-update" "$@"
}

write_stub() {
  local name="$1"
  local body="$2"

  rm -f "$stub_bin/$name"
  cat >"$stub_bin/$name" <<SH
#!/bin/bash
$body
SH
  chmod +x "$stub_bin/$name"
}

write_stub df '
if [[ $1 == "--output=source" ]]; then
  if [[ ${!#} != "/" && -n ${TEST_CACHE_BYTES:-} ]]; then
    [[ $TEST_CACHE_BYTES != "missing" ]] || exit 1
    printf "Filesystem\ncache-fs\n"
  else
    printf "Filesystem\nroot-fs\n"
  fi
elif (( ${TEST_DF_INVALID:-0} )); then
  printf "Avail\nunknown\n"
elif [[ ${!#} != "/" && -n ${TEST_CACHE_BYTES:-} ]]; then
  printf "Avail\n%s\n" "$TEST_CACHE_BYTES"
else
  printf "Avail\n%s\n" "$TEST_AVAILABLE_BYTES"
fi'

write_stub pacman-conf 'printf "/pkg-cache\n"'

write_stub gum '
printf "%s\n" "$*" >>"$GUM_MARKER"
if [[ ${1:-} == "confirm" ]]; then
  exit "$GUM_STATUS"
fi
exit 0'

# TEST_PENDING is the pending upgrade, one "name download-bytes
# installed-bytes old-installed-bytes" per line.
write_stub pacman '
if [[ $1 == "-Sup" ]]; then
  while read -r name download _; do
    [[ -n $name ]] && echo "omarchy-target core/$name $download"
  done <<<"$TEST_PENDING"
fi
exit 0'

write_stub expac '
while read -r name _ new_size old_size; do
  [[ -n $name ]] || continue
  if [[ $1 == "-S" ]]; then
    echo "$new_size"
  else
    echo "$old_size"
  fi
done <<<"$TEST_PENDING"
exit 0'

write_stub omarchy-snapshot '
touch "$SNAPSHOT_MARKER"
exit 0'

for command in \
  omarchy-cmd-present \
  omarchy-toggle-idle \
  pkexec \
  systemd-inhibit \
  omarchy-update-dev \
  omarchy-update-pkg-prune \
  omarchy-update-legacy-mac-check \
  omarchy-update-keyring \
  omarchy-update-apple-graphics \
  omarchy-migrate \
  omarchy-update-aur-pkgs \
  omarchy-restart-browser \
  omarchy-update-mise \
  omarchy-update-orphan-pkgs \
  omarchy-update-boot \
  omarchy-hook \
  omarchy-update-analyze-logs \
  omarchy-restart-shell \
  omarchy-shell \
  omarchy-update-restart; do
  write_stub "$command" 'exit 0'
done
write_stub omarchy-update-system-pkgs 'touch "$SYSTEM_PKGS_MARKER"'
write_stub omarchy-update-available 'exit 1'
write_stub omarchy-done 'exit 0'
write_stub pkexec 'exec "$@"'

set +e
TEST_AVAILABLE_BYTES=$((9 * 1024 * 1024 * 1024)) \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-update-requires-free-space" >/dev/null
status=$?
set -e
(( status == 1 )) || fail "free-space helper exits non-zero when disk space is low"
pass "free-space helper reports low disk space through its exit status"

set +e
output=$(run_update -y)
status=$?
set -e
(( status == 1 )) || fail "non-interactive update exits non-zero with low disk space"
[[ $output == *"You need at least 10 GiB free to safely update Omarchy."* ]] || fail "low disk space emits a warning"
[[ ! -f $gum_marker ]] || fail "non-interactive update does not prompt for low disk space"
[[ ! -f $snapshot_marker ]] || fail "non-interactive update stops before snapshotting with low disk space"
pass "non-interactive update stops with low disk space"

rm -f "$snapshot_marker" "$gum_marker"
set +e
output=$(run_update)
status=$?
set -e
(( status == 1 )) || fail "interactive update exits non-zero with low disk space"
[[ $output == *"You need at least 10 GiB free to safely update Omarchy."* ]] || fail "interactive low-space update explains the requirement"
[[ ! -f $gum_marker ]] || fail "interactive update stops before confirmation with low disk space"
[[ ! -f $snapshot_marker ]] || fail "interactive update stops before snapshotting with low disk space"
pass "interactive update stops before confirmation with low disk space"

rm -f "$snapshot_marker" "$gum_marker"
output=$(OMARCHY_UPDATE_FORCE=1 run_update -y)
[[ -z $output ]] || fail "forced update does not emit the free-space warning"
[[ ! -f $gum_marker ]] || fail "forced non-interactive update does not prompt"
[[ -f $snapshot_marker ]] || fail "forced update continues with low disk space"
pass "forced update skips the free-space requirement"

rm -f "$snapshot_marker" "$gum_marker"
output=$(TEST_AVAILABLE_BYTES=$((10 * 1024 * 1024 * 1024)) run_update -y)
[[ $output != *"You need at least 10 GiB free"* ]] || fail "space equal to the threshold does not produce a warning"
[[ -f $snapshot_marker ]] || fail "space equal to the threshold allows the update"
pass "disk-space threshold includes the exact boundary"

rm -f "$snapshot_marker" "$gum_marker"
GUM_STATUS=0 TEST_AVAILABLE_BYTES=$((10 * 1024 * 1024 * 1024)) run_update >/dev/null
grep -q "confirm --affirmative Yes --negative No Continue with update?" "$gum_marker" ||
  fail "interactive update with enough space uses the normal confirmation prompt"
[[ -f $snapshot_marker ]] || fail "accepting the normal confirmation starts the update"
pass "interactive update keeps the normal confirmation prompt when space is sufficient"

rm -f "$snapshot_marker"
output=$(TEST_DF_INVALID=1 run_update -y)
[[ -z $output ]] || fail "failed disk-space detection remains silent"
[[ -f $snapshot_marker ]] || fail "failed disk-space detection does not block the update"
pass "failed disk-space detection silently continues"

# 11 GiB clears the 10 GiB floor, but the snapshot keeps every replaced file,
# so 6 GiB of downloads and 5 GiB of new packages need 12 GiB with the reserve.
rm -f "$snapshot_marker" "$system_pkgs_marker"
touch "$test_tmp/snapper-root"
set +e
output=$(TEST_AVAILABLE_BYTES=$((11 * 1024 * 1024 * 1024)) \
  TEST_PENDING="cuda $((6 * 1024 * 1024 * 1024)) $((5 * 1024 ** 3)) $((9 * 1024 ** 3 / 2))" \
  OMARCHY_SNAPPER_CONFIG_PATH="$test_tmp/snapper-root" run_update -y)
status=$?
set -e
(( status == 1 )) || fail "an upgrade too big for the disk does not stop the update"
[[ $output == *"This update needs about 12 GiB free (6 GiB to download, 5 GiB to install), but only 11 GiB is free."* ]] ||
  fail "an upgrade too big for the disk does not say how much space it needs" "$output"
[[ $output != *"Something went wrong"* ]] || fail "an upgrade too big for the disk also reports a generic failure"
[[ ! -f $system_pkgs_marker ]] || fail "an upgrade too big for the disk still reaches pacman"
pass "an upgrade bigger than the free space stops before pacman downloads it"

# Without a snapshot, replaced files are freed: only the 0.5 GiB of growth counts.
rm -f "$system_pkgs_marker"
TEST_AVAILABLE_BYTES=$((11 * 1024 * 1024 * 1024)) \
  TEST_PENDING="cuda $((6 * 1024 * 1024 * 1024)) $((5 * 1024 ** 3)) $((9 * 1024 ** 3 / 2))" run_update -y >/dev/null ||
  fail "an upgrade that fits without a snapshot stops the update"
[[ -f $system_pkgs_marker ]] || fail "an upgrade that fits without a snapshot does not reach pacman"
pass "without a snapshot, only the packages' growth counts against the free space"

rm -f "$system_pkgs_marker"
status=0
output=$(TEST_AVAILABLE_BYTES=$((100 * 1024 ** 3)) TEST_CACHE_BYTES=$((5 * 1024 ** 3)) \
  TEST_PENDING="cuda $((6 * 1024 ** 3)) $((5 * 1024 ** 3)) $((9 * 1024 ** 3 / 2))" \
  OMARCHY_SNAPPER_CONFIG_PATH="$test_tmp/snapper-root" run_update -y) || status=$?
(( status == 1 )) || fail "an undersized separate package cache does not stop the update"
[[ $output == *"6 GiB free on /pkg-cache, but only 5 GiB is free"* ]] ||
  fail "the warning does not identify the cache and its download requirement" "$output"
[[ ! -f $system_pkgs_marker ]] || fail "the update still reaches pacman with an undersized cache"
pass "a separate cache warning identifies the cache and its download requirement"

status=0
output=$(TEST_AVAILABLE_BYTES=$((11 * 1024 ** 3)) TEST_CACHE_BYTES=missing \
  TEST_PENDING="cuda $((6 * 1024 ** 3)) $((5 * 1024 ** 3)) $((9 * 1024 ** 3 / 2))" \
  OMARCHY_SNAPPER_CONFIG_PATH="$test_tmp/snapper-root" run_update -y) || status=$?
(( status == 1 )) || fail "an upgrade with a missing cache leaves no space for downloads on root"
[[ ! -f $system_pkgs_marker ]] || fail "an upgrade still reaches pacman without room to recreate the cache on root"
pass "a missing cache still counts downloads against root"

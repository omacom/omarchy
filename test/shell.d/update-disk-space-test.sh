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
prune_marker="$test_tmp/prune"
aur_prune_marker="$test_tmp/aur-prune"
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
  TEST_RECOVERS_WITH=${TEST_RECOVERS_WITH:-} \
  PRUNE_MARKER="$prune_marker" \
  AUR_PRUNE_MARKER="$aur_prune_marker" \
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
if (( TEST_DF_INVALID )); then
  printf "Avail\nunknown\n"
elif [[ $TEST_RECOVERS_WITH == "pacman" && -e $PRUNE_MARKER ]] ||
     [[ $TEST_RECOVERS_WITH == "aur" && -e $AUR_PRUNE_MARKER ]]; then
  printf "Avail\n%s\n" "$((10 * 1024 * 1024 * 1024))"
else
  printf "Avail\n%s\n" "$TEST_AVAILABLE_BYTES"
fi'

write_stub gum '
printf "%s\n" "$*" >>"$GUM_MARKER"
if [[ ${1:-} == "confirm" ]]; then
  exit "$GUM_STATUS"
fi
exit 0'

write_stub omarchy-update-pkg-prune '
[[ -e $SUDO_TEST_CACHE ]] || exit 1
touch "$PRUNE_MARKER"'

write_stub omarchy-snapshot '
touch "$SNAPSHOT_MARKER"
exit 0'

for command in \
  omarchy-cmd-present \
  omarchy-toggle-idle \
  pkexec \
  systemd-inhibit \
  omarchy-update-dev \
  omarchy-update-legacy-mac-check \
  omarchy-update-repo-priority \
  omarchy-update-keyring \
  omarchy-update-system-pkgs \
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

rm -f "$snapshot_marker" "$gum_marker" "$prune_marker"
reset_boundary
GUM_STATUS=1 run_update >/dev/null || fail "declining the update should return normally"
[[ -f $gum_marker ]] || fail "low-space update lets the user decline"
[[ ! -e $prune_marker && ! -e $SUDO_TEST_CACHE && ! -e $snapshot_marker ]] ||
  fail "declining leaves the cache and authorization untouched"
pass "declining a low-space update does not prune"

rm -f "$snapshot_marker" "$gum_marker" "$prune_marker"
output=$(TEST_RECOVERS_WITH=pacman GUM_STATUS=0 run_update)
[[ -f $prune_marker && -f $snapshot_marker ]] || fail "pacman cache pruning can make room for the update"
[[ $output != *"You need at least 10 GiB free"* ]] || fail "a recovered update does not warn about free space"
pass "an authorized update can recover space from old pacman packages"

write_stub omarchy-update-aur-prune '
[[ -e $PRUNE_MARKER && -e $SUDO_TEST_CACHE ]] || exit 1
touch "$AUR_PRUNE_MARKER"'

rm -f "$snapshot_marker" "$prune_marker" "$aur_prune_marker"
output=$(TEST_RECOVERS_WITH=aur run_update -y)
[[ -f $aur_prune_marker && -f $snapshot_marker ]] || fail "AUR pruning can make room for the update"
[[ $output != *"You need at least 10 GiB free"* ]] || fail "a recovered update does not warn about free space"
pass "an authorized update can recover space from old AUR packages"

rm -f "$snapshot_marker" "$prune_marker" "$aur_prune_marker"
if output=$(run_update -y); then
  fail "update with insufficient space after both prunes stops"
fi
[[ -f $aur_prune_marker && ! -e $snapshot_marker ]] || fail "the gate stops before the snapshot when AUR pruning is insufficient"
[[ $output == *"You need at least 10 GiB free"* ]] || fail "insufficient cleanup still emits the warning"
pass "the free-space gate still blocks when neither cache can make enough room"

rm -f "$snapshot_marker" "$prune_marker" "$aur_prune_marker"
TEST_RECOVERS_WITH=pacman run_update -y >/dev/null
[[ ! -e $aur_prune_marker && -f $snapshot_marker ]] || fail "AUR pruning is skipped when pacman pruning makes enough room"
pass "the low-space AUR prune runs only when it is needed"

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

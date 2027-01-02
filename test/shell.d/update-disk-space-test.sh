#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

unset GUM_STATUS
unset OMARCHY_UPDATE_FORCE
unset TEST_AVAILABLE_BYTES
unset TEST_ESP_AVAILABLE_BYTES
unset TEST_DF_INVALID
unset OMARCHY_TEST_LIMINE_DEFAULT

source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
test_tmp="$boundary_tmp"
stub_bin="$SUDO_TEST_ROOT/bin"
test_home="$SUDO_TEST_HOME"
runtime_dir="$test_tmp/runtime"
snapshot_marker="$test_tmp/snapshot"
gum_marker="$test_tmp/gum"
limine_default="$test_tmp/limine-default"
printf 'ESP_PATH="/boot"\n' >"$limine_default"
export OMARCHY_TEST_LIMINE_DEFAULT="$limine_default"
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
  TEST_ESP_AVAILABLE_BYTES=${TEST_ESP_AVAILABLE_BYTES:-} \
  TEST_ESP_NEEDS_SUDO=${TEST_ESP_NEEDS_SUDO:-0} \
  TEST_DF_INVALID=${TEST_DF_INVALID:-0} \
  OMARCHY_TEST_LIMINE_DEFAULT=${OMARCHY_TEST_LIMINE_DEFAULT:-} \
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
path=/
for arg; do
  case $arg in
    -*) ;;
    *) path=$arg ;;
  esac
done

if (( TEST_DF_INVALID )); then
  printf "Avail\nunknown\n"
elif [[ -n ${TEST_ESP_AVAILABLE_BYTES:-} && $path != / ]]; then
  if (( ${TEST_ESP_NEEDS_SUDO:-0} )) && [[ ${SUDO_DF_ALLOWED:-} != "1" ]]; then
    # /boot is 0700, so an unprivileged df cannot reach the ESP below it.
    exit 1
  fi
  printf "Avail\n%s\n" "$TEST_ESP_AVAILABLE_BYTES"
else
  printf "Avail\n%s\n" "$TEST_AVAILABLE_BYTES"
fi'

# Route only `sudo -n df` to the df stub, and only with a cached sudo ticket,
# so the ESP probe can model a 0700 /boot without touching the boundary sudo.
rm -f "$stub_bin/sudo"
cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
if [[ ${1:-} == "-n" && ${2:-} == "df" ]]; then
  [[ -e $SUDO_TEST_CACHE ]] || exit 1
  SUDO_DF_ALLOWED=1 exec "${@:2}"
fi
exec "$SUDO_TEST_ROOT/mock/sudo" "$@"
STUB
chmod +x "$stub_bin/sudo"

write_stub gum '
printf "%s\n" "$*" >>"$GUM_MARKER"
if [[ ${1:-} == "confirm" ]]; then
  exit "$GUM_STATUS"
fi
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
  omarchy-update-restart \
  omarchy-update-stay-awake \
  omarchy-update-status \
  omarchy-update-lock; do
  write_stub "$command" 'exit 0'
done
write_stub omarchy-update-available 'exit 1'
write_stub omarchy-done 'exit 0'
write_stub pkexec 'exec "$@"'
# The ESP floor is skipped when omarchy-boot-backend reports systemd-boot.
# Pin Limine so the short-ESP cases still exercise that check.
write_stub omarchy-boot-backend 'echo limine'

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

expected_boot_warning=$(LC_ALL=C PATH="$ROOT/bin:$PATH" omarchy-i18n update.lowBootFreeSpace 100 /boot)
expected_efi_warning=$(LC_ALL=C PATH="$ROOT/bin:$PATH" omarchy-i18n update.lowBootFreeSpace 100 /efi)

rm -f "$snapshot_marker" "$gum_marker"
set +e
output=$(
  TEST_AVAILABLE_BYTES=$((10 * 1024 * 1024 * 1024)) \
  TEST_ESP_AVAILABLE_BYTES="    $((100 * 1024 * 1024))" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-update-requires-free-space" 2>&1
)
status=$?
set -e
(( status == 0 )) || fail "free-space helper keeps going when the ESP is short"
[[ $output == *"$expected_boot_warning"* ]] || fail "low ESP space names the mountpoint"
pass "free-space helper warns about low ESP space without blocking"

rm -f "$snapshot_marker" "$gum_marker"
set +e
output=$(
  TEST_AVAILABLE_BYTES=$((10 * 1024 * 1024 * 1024)) \
  TEST_ESP_AVAILABLE_BYTES=$((100 * 1024 * 1024)) \
  run_update -y 2>&1
)
status=$?
set -e
(( status == 0 )) || fail "non-interactive update continues with a short ESP"
[[ $output == *"$expected_boot_warning"* ]] || fail "short ESP emits a warning"
[[ -f $snapshot_marker ]] || fail "short ESP still reaches pruning and snapshotting"
pass "short ESP warns but lets pruning and snapshot sync reclaim space"

printf 'ESP_PATH="/efi"\n' >"$limine_default"
rm -f "$snapshot_marker" "$gum_marker"
set +e
output=$(
  TEST_AVAILABLE_BYTES=$((10 * 1024 * 1024 * 1024)) \
  TEST_ESP_AVAILABLE_BYTES=$((100 * 1024 * 1024)) \
  OMARCHY_TEST_LIMINE_DEFAULT="$limine_default" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-update-requires-free-space" 2>&1
)
status=$?
set -e
(( status == 0 )) || fail "free-space helper honors ESP_PATH from limine defaults"
[[ $output == *"$expected_efi_warning"* ]] || fail "ESP_PATH is used in the warning"
pass "ESP check follows ESP_PATH from /etc/default/limine"

# A 0700 /boot hides the ESP from an unprivileged df; the helper retries with
# sudo -n so Apple Silicon Limine installs are still covered.
printf 'ESP_PATH="/boot"\n' >"$limine_default"
rm -f "$snapshot_marker" "$gum_marker"
touch "$SUDO_TEST_CACHE"
set +e
output=$(
  TEST_AVAILABLE_BYTES=$((10 * 1024 * 1024 * 1024)) \
  TEST_ESP_AVAILABLE_BYTES=$((100 * 1024 * 1024)) \
  TEST_ESP_NEEDS_SUDO=1 \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-update-requires-free-space" 2>&1
)
status=$?
set -e
rm -f "$SUDO_TEST_CACHE"
(( status == 0 )) || fail "free-space helper survives an unreadable ESP mountpoint"
[[ $output == *"$expected_boot_warning"* ]] || fail "the sudo probe covers a 0700 /boot"
pass "ESP check falls back to sudo -n when /boot is not readable"

# During omarchy-update, the ESP check runs after authorize_update so a 0700
# /boot is still checked even when no sudo ticket was cached beforehand.
rm -f "$snapshot_marker" "$gum_marker" "$SUDO_TEST_CACHE"
set +e
output=$(
  TEST_AVAILABLE_BYTES=$((10 * 1024 * 1024 * 1024)) \
  TEST_ESP_AVAILABLE_BYTES=$((100 * 1024 * 1024)) \
  TEST_ESP_NEEDS_SUDO=1 \
  run_update -y 2>&1
)
status=$?
set -e
rm -f "$SUDO_TEST_CACHE"
(( status == 0 )) || fail "update continues after probing a 0700 /boot post-auth"
[[ $output == *"$expected_boot_warning"* ]] || fail "update warns about a short ESP behind a 0700 /boot after sudo auth"
pass "update checks a 0700 /boot ESP after sudo authorization"

# Without a cached sudo ticket the standalone helper skips the probe silently.
rm -f "$snapshot_marker" "$gum_marker"
set +e
output=$(
  TEST_AVAILABLE_BYTES=$((10 * 1024 * 1024 * 1024)) \
  TEST_ESP_AVAILABLE_BYTES=$((100 * 1024 * 1024)) \
  TEST_ESP_NEEDS_SUDO=1 \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-update-requires-free-space" 2>&1
)
status=$?
set -e
(( status == 0 )) || fail "free-space helper skips an unprobed ESP"
[[ -z $output ]] || fail "a skipped ESP probe stays silent"
pass "ESP check skips silently without a cached sudo ticket"

write_stub omarchy-boot-backend 'echo systemd-boot'
rm -f "$snapshot_marker" "$gum_marker"
output=$(
  TEST_AVAILABLE_BYTES=$((10 * 1024 * 1024 * 1024)) \
  TEST_ESP_AVAILABLE_BYTES=$((100 * 1024 * 1024)) \
  run_update -y 2>&1
)
[[ $output != *"$expected_boot_warning"* ]] || fail "systemd-boot update does not apply the Limine ESP floor"
[[ -f $snapshot_marker ]] || fail "systemd-boot update continues with a short ESP"
pass "systemd-boot leaves ESP free space to omarchy-boot-sync"

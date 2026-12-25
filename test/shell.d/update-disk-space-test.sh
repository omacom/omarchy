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
else
  printf "Avail\n%s\n" "$TEST_AVAILABLE_BYTES"
fi'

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

# --- Metered-network confirmation checks ---

metered_bin="$test_tmp/metered-bin"
metered_home="$test_tmp/metered-home"
mkdir -p "$metered_bin" "$metered_home"

# Traffic leaves by $TEST_ROUTE_DEV (wlan0 unless a VPN is up), and the main
# table's defaults are eth0 at metric 600 and wlan0 at 100. With
# $TEST_V4_EMPTY, IPv4 is unreachable (an IPv6-only link) and the IPv6
# lookups answer with $TEST_ROUTE6_DEV / $TEST_ROUTE6_DEFAULT instead. Only
# wlan0 is a NetworkManager link, with metering and profile from the
# environment. gum prints the box it was handed and answers with $GUM_ANSWER.
cat >"$metered_bin/ip" <<'STUB'
#!/bin/bash
if [[ ${TEST_V4_EMPTY:-0} == "1" ]]; then
  case "$*" in
    'route get 1.1.1.1' | '-o route show default') exit 1 ;;
  esac
fi
if [[ $* == "route get 1.1.1.1" ]]; then
  echo "1.1.1.1 dev ${TEST_ROUTE_DEV:-wlan0} src 192.0.2.10 uid 1000"
elif [[ $* == "-o route show default" ]]; then
  echo "default via 198.51.100.1 dev eth0 proto dhcp metric 600"
  echo "default via 192.0.2.1 dev wlan0 proto dhcp metric 100"
elif [[ $* == "-6 route get 2001:4860:4860::8888" ]]; then
  if [[ ${TEST_V6_EMPTY:-0} != "1" ]]; then
    [[ -n ${TEST_ROUTE6_DEV:-wlan0} ]] && echo "2001:4860:4860::8888 dev ${TEST_ROUTE6_DEV:-wlan0} src 2001:db8::10 uid 1000"
  fi
elif [[ $* == "-6 -o route show default" ]]; then
  if [[ ${TEST_V6_EMPTY:-0} != "1" ]]; then
    [[ -n ${TEST_ROUTE6_DEFAULT:-wlan0} ]] && echo "default via 2001:db8::1 dev ${TEST_ROUTE6_DEFAULT:-wlan0} proto static metric 100"
  fi
fi
STUB
cat >"$metered_bin/nmcli" <<'STUB'
#!/bin/bash
# usb0 is a second NetworkManager link when $TEST_USB0_UUID names its profile.
if [[ $5 == "usb0" && -n ${TEST_USB0_UUID:-} ]]; then
  case $2 in
    GENERAL.METERED) echo "yes (guessed)" ;;
    GENERAL.CON-UUID) echo "$TEST_USB0_UUID" ;;
    GENERAL.CONNECTION) echo "$TEST_USB0_NAME" ;;
  esac
  exit 0
fi
[[ $5 == "wlan0" ]] || exit 10
case $2 in
  GENERAL.METERED) echo "$TEST_METERED" ;;
  GENERAL.CON-UUID) echo "$TEST_UUID" ;;
  GENERAL.CONNECTION) echo "$TEST_NAME" ;;
esac
STUB
cat >"$metered_bin/gum" <<'STUB'
#!/bin/bash
if [[ $1 == "style" ]]; then
  printf '%s\n' "$@"
else
  [[ $GUM_ANSWER == "yes" ]]
fi
STUB
chmod +x "$metered_bin"/*

remembered="$metered_home/.local/state/omarchy/update-metered-networks"
catalog="$ROOT/default/i18n/en/cli.json"
metered_network_template=$(jq -er '."update.meteredNetwork"' "$catalog")
metered_hint=$(jq -er '."update.meteredHint"' "$catalog")
metered_remember_failed=$(jq -er '."update.meteredRememberFailed"' "$catalog")

confirm() {
  HOME="${TEST_HOME:-$metered_home}" PATH="$metered_bin:$ROOT/bin:$PATH" \
    OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$metered_home/.config/omarchy/language" \
    TEST_METERED="$1" TEST_UUID="$2" TEST_NAME="$3" GUM_ANSWER="$4" \
    bash "$ROOT/bin/omarchy-update-confirm" >"$test_tmp/metered-out" 2>&1
}

confirm_declined() {
  local status=0
  confirm "$@" || status=$?
  (( status == 1 ))
}

metered_warning_for() {
  printf '%s' "${metered_network_template//%1/$1}"
}

warned() {
  grep -Fq -- "$(metered_warning_for "$1")" "$test_tmp/metered-out" &&
    grep -Fq -- "$metered_hint" "$test_tmp/metered-out"
}

warned_at_all() {
  grep -Fq -- "$metered_hint" "$test_tmp/metered-out" ||
    grep -Fq -- "$(metered_warning_for "$1")" "$test_tmp/metered-out"
}

confirm "no (guessed)" home-uuid "Home" yes || fail "an update on an unmetered network is not confirmed"
! warned_at_all "Home" || fail "an unmetered network warns about data"
[[ ! -e $remembered ]] || fail "an unmetered network is remembered as acknowledged"
pass "an unmetered network gets the ordinary prompt"

confirm_declined "yes (guessed)" phone-uuid "Redmi Note 13" no || fail "declining on a hotspot still continues"
warned "Redmi Note 13" || fail "a hotspot does not warn about data" "$(cat "$test_tmp/metered-out")"
[[ ! -e $remembered ]] || fail "a declined hotspot is remembered as acknowledged"
pass "a hotspot warns, and declining it remembers nothing"

confirm "yes (guessed)" phone-uuid "Redmi Note 13" yes || fail "continuing on a hotspot does not continue"
grep -qx "phone-uuid" "$remembered" || fail "continuing on a hotspot does not remember it"
pass "continuing on a hotspot remembers that network"

confirm "yes (guessed)" phone-uuid "Redmi Note 13" yes || fail "a remembered hotspot is not confirmed"
! warned_at_all "Redmi Note 13" || fail "a remembered hotspot warns again"
(( $(wc -l <"$remembered") == 1 )) || fail "a remembered hotspot is recorded twice"
pass "a remembered hotspot never warns again"

confirm "yes" friend-uuid "Pixel 8" yes || fail "an explicitly metered network is not confirmed"
warned "Pixel 8" || fail "a different metered network does not warn" "$(cat "$test_tmp/metered-out")"
pass "a different metered network still warns once"

confirm_declined "yes (guessed)" colon-uuid 'Cafe\:Upstairs' no || fail "declining an escaped-name hotspot still continues"
warned "Cafe:Upstairs" || fail "the warning shows nmcli's escaped colons" "$(cat "$test_tmp/metered-out")"
pass "the warning unescapes the network name"

TEST_ROUTE_DEV=tailscale0 confirm "yes (guessed)" vpn-uuid "Galaxy A54" yes || fail "a hotspot behind a VPN is not confirmed"
warned "Galaxy A54" || fail "a full-tunnel VPN hides the hotspot underneath it" "$(cat "$test_tmp/metered-out")"
pass "a hotspot behind a full-tunnel VPN still warns"

# An IPv6-only link has no IPv4 default route; the warning must look at the
# IPv6 routes instead of skipping the check.
TEST_V4_EMPTY=1 confirm_declined "yes (guessed)" v6-uuid "Poco X6" no || fail "declining an IPv6-only metered network still continues"
warned "Poco X6" || fail "an IPv6-only metered network does not warn" "$(cat "$test_tmp/metered-out")"
pass "an IPv6-only metered network still warns"

TEST_V4_EMPTY=1 confirm "yes (guessed)" v6-uuid "Poco X6" yes || fail "an IPv6-only metered network is not confirmed"
grep -qx "v6-uuid" "$remembered" || fail "an IPv6-only metered network is not remembered" "$(cat "$remembered" 2>/dev/null)"
TEST_V4_EMPTY=1 confirm "yes (guessed)" v6-uuid "Poco X6" yes || fail "a remembered IPv6-only network is not confirmed" "$(cat "$test_tmp/metered-out")"
! warned_at_all "Poco X6" || fail "a remembered IPv6-only network warns again" "$(cat "$test_tmp/metered-out")"
pass "an IPv6-only metered network is remembered after confirming"

# IPv4 leaves by a hotspot already confirmed, IPv6 by a different metered
# link: the remembered one must not hide the other.
TEST_ROUTE6_DEV=usb0 TEST_ROUTE6_DEFAULT=usb0 TEST_USB0_UUID=tether-uuid TEST_USB0_NAME="USB Tether" \
  confirm_declined "yes (guessed)" phone-uuid "Redmi Note 13" no || fail "declining a second family's metered link still continues"
warned "USB Tether" || fail "a remembered IPv4 network hides an unremembered IPv6 one" "$(cat "$test_tmp/metered-out")"
pass "a remembered network does not hide another family's metered link"

readonly_home="$test_tmp/readonly-home"
mkdir -p "$readonly_home"
chmod a-w "$readonly_home"
status=0
TEST_HOME="$readonly_home" confirm "yes (guessed)" ro-uuid "Phone" yes || status=$?
chmod u+w "$readonly_home"
(( status == 0 )) || fail "failing to remember a network cancels the confirmed update" "$(cat "$test_tmp/metered-out")"
grep -Fq -- "$metered_remember_failed" "$test_tmp/metered-out" || fail "a failed save is not reported" "$(cat "$test_tmp/metered-out")"
pass "a failed save still continues the update"

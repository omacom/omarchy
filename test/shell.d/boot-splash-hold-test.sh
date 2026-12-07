#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# default/splash/hold keeps the boot splash's displays open from its stop until
# a session's compositor has them. Its functions run here against a fixture
# /proc and /dev/dri, with the splash's sway, logind and the event stream as the
# test sets them.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

hold=$ROOT/default/splash/hold
source "$hold"
proc=$test_tmp/proc
dri=$test_tmp/dev/dri
drm=$test_tmp/sys/class/drm

mkdir -p "$dri"
touch "$dri/card0" "$dri/card1" "$dri/card2" "$dri/renderD128" "$test_tmp/other"

# Process $1, in cgroup $2, with fd $3 open on $4, fd $5 on $6, and so on.
process() {
  local pid=$1
  mkdir -p "$proc/$pid/fd"
  echo "$2" >"$proc/$pid/cgroup"
  shift 2
  while (( $# )); do
    ln -sfn "$2" "$proc/$pid/fd/$1"
    shift 2
  done
}

pidof_target="omarchy-splashd"
pidof() {
  local arg
  for arg in "$@"; do
    if [[ $arg == "$pidof_target" ]]; then
      echo "100 200"
      return 0
    fi
  done
  return 1
}

# The splash's omarchy-splashd (or legacy sway fallback), started by the
# initramfs in the root cgroup, which systemd moves into init.scope as it
# starts, has both GPUs open (one twice) and a render node; a process some unit
# started has the third card.
process 200 "0::/system.slice/kiosk.service" 3 "$dri/card2"
for pidof_target in omarchy-splashd sway; do
  for cgroup in "0::/" "0::/init.scope" $'1:net_cls:/\n0::/init.scope'; do
    process 100 "$cgroup" 3 "$dri/card1" 4 "$dri/card0" 5 "$dri/card1" 6 "$dri/renderD128" 7 "$test_tmp/other"
    found=$(splash_devices | tr '\n' ' ')
    [[ $found == "$dri/card0 $dri/card1 " ]] ||
      fail "every card the splash draws on is held, and only those" "$pidof_target in $cgroup, found: $found"
  done
done
pidof_target="omarchy-splashd"
pass "every card the splash draws on is held for omarchy-splashd and legacy sway, and only those"

# NVIDIA DRM cards are skipped so sway's exit triggers drm_lastclose before
# Hyprland modesets, while non-NVIDIA cards on hybrid systems stay held.
drivers=$test_tmp/sys/bus/pci/drivers
mkdir -p "$drm/card0/device" "$drm/card1/device" "$drm/card2/device" \
  "$drivers/i915" "$drivers/nvidia" "$drivers/nvidia-drm"
ln -sfn "$drivers/i915" "$drm/card0/device/driver"
ln -sfn "$drivers/nvidia" "$drm/card1/device/driver"
ln -sfn "$drivers/nvidia-drm" "$drm/card2/device/driver"
rm -rf "$proc/100"
process 100 "0::/init.scope" 3 "$dri/card0" 4 "$dri/card1" 5 "$dri/card2"
found=$(splash_devices | tr '\n' ' ')
[[ $found == "$dri/card0 " ]] ||
  fail "hold skips nvidia and nvidia-drm cards on hybrid systems" "found: $found"

rm -rf "$proc/100"
process 100 "0::/init.scope" 3 "$dri/card1"
found=$(splash_devices | tr '\n' ' ')
[[ -z $found ]] ||
  fail "hold skips nvidia-only systems so drm_lastclose runs" "found: $found"
rm -rf "$drm"
pass "hold skips nvidia and nvidia-drm cards"

# The one DROP_MASTER error the holder goes on from is EINVAL, a file that isn't
# the master. On any other, as a plain file's ENOTTY, it gives up rather than
# keep a file that may be.
exec {fd}<"$dri/card0"
if drop_master "$fd:$dri/card0" 2>/dev/null; then
  fail "a file whose DRM master can't be dropped is not held"
fi
exec {fd}<&-
pass "a file whose DRM master can't be dropped is not held"

adopt=$test_tmp/adopt

# The holder waiting for a session to take card0 and card1 from logind (pid
# 300), its events read from $1 and its time limit $2 seconds, in a process of
# its own given 5 seconds.
holder_waits() {
  timeout 5 bash -c '. "$1"; proc=$2; nodes=("$3" "$4"); logind=300 adopt=$5 cap=$6; exec {events}<>"$7"; wait_for_session' \
    _ "$hold" "$proc" "$dri/card0" "$dri/card1" "$adopt" "${2:-20}" "$1"
}

# A session's compositor takes the GPUs one at a time: the first one ends the
# adoption, but the holder keeps the other until it is taken too.
process 300 "0::/system.slice/systemd-logind.service" 20 "$dri/card0"
touch "$adopt"
echo "$dri/card0 OPEN" >"$test_tmp/one-event"
out=$(holder_waits "$test_tmp/one-event") || fail "the holder lets go when its watch ends" "$out"
[[ ! -e $adopt ]] || fail "the first display a session takes ends the adoption" "$out"
[[ $out == *"a session has taken $dri/card0"* && $out != *"every display"* ]] ||
  fail "the holder keeps the displays a session hasn't taken yet" "$out"
pass "the first display a session takes ends the adoption, and the others stay held"

process 300 "0::/system.slice/systemd-logind.service" 21 "$dri/card1"
out=$(holder_waits /dev/null) || fail "the holder lets go once a session has every display" "$out"
[[ $out == *"letting go: a session has every display"* ]] || fail "the holder lets go once a session has every display" "$out"
pass "the holder lets go once a session has every display"

# With no session coming, and no event, it lets go at its time limit.
rm -f "$proc/300/fd/"*
mkfifo "$test_tmp/events"
out=$(holder_waits "$test_tmp/events" 1) || fail "the holder lets go at its time limit when no session comes" "still holding after 5 s"
[[ $out == *"no session took"* ]] || fail "the holder lets go at its time limit when no session comes" "$out"
pass "the holder lets go at its time limit when no session comes"

# When the splash already exited before hold starts (e.g. Escape or simpledrm
# unbind in the real root), hold notifies systemd and exits 0 without creating
# the adoption marker.
fake_bin=$test_tmp/bin
hold_fixture=$test_tmp/hold
mkdir -p "$fake_bin"
sed -e "s|/run/omarchy-splash-hold/adopt|$adopt|g" \
    -e "s|/run/omarchy-splash/session.pid|$test_tmp/session.pid|g" \
    -e "s|^proc=/proc$|proc=$proc|" \
    -e "s|^dri=/dev/dri$|dri=$dri|" \
    -e "s|^drm=/sys/class/drm$|drm=$drm|" \
    "$hold" >"$hold_fixture"
grep -qF "$adopt" "$hold_fixture" || fail "hold fixture writes its adoption marker in the test dir"
for assignment in "proc=$proc" "dri=$dri" "drm=$drm"; do
  grep -qxF "$assignment" "$hold_fixture" || fail "hold fixture uses $assignment"
done
cat >"$fake_bin/pidof" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$fake_bin/systemd-notify" <<SH
#!/bin/bash
printf '%s\n' "\$*" >"$test_tmp/notified"
SH
chmod +x "$fake_bin/pidof" "$fake_bin/systemd-notify"
rm -f "$adopt" "$test_tmp/notified" "$test_tmp/session.pid"
out=$(PATH="$fake_bin:$PATH" bash "$hold_fixture" 2>&1) ||
  fail "hold exits 0 when the splash is no longer running" "$out"
[[ $out == *"the splash is no longer running; nothing to hold"* ]] ||
  fail "hold logs when the splash is no longer running" "$out"
[[ $(cat "$test_tmp/notified" 2>/dev/null) == "--ready" ]] ||
  fail "hold notifies systemd --ready before exiting when nothing is held" "$(cat "$test_tmp/notified" 2>/dev/null)"
[[ ! -e $adopt ]] ||
  fail "hold does not create the adoption marker when nothing is held"
sleep 10 &
live_session=$!
echo "$live_session" >"$test_tmp/session.pid"
rm -f "$adopt" "$test_tmp/notified"
out=$(PATH="$fake_bin:$PATH" bash "$hold_fixture" 2>&1) ||
  fail "hold exits 0 when the splash is running without a display" "$out"
kill "$live_session" 2>/dev/null || true
wait "$live_session" 2>/dev/null || true
[[ $out == *"the splash is running but has no holdable display; nothing to hold"* ]] ||
  fail "hold distinguishes a running splash with no holdable display" "$out"
[[ $(cat "$test_tmp/notified" 2>/dev/null) == "--ready" ]] ||
  fail "hold notifies systemd --ready for a running splash with no open display" "$(cat "$test_tmp/notified" 2>/dev/null)"
[[ ! -e $adopt ]] ||
  fail "hold does not create the adoption marker for a running splash with no open display"
pass "hold notifies systemd and exits 0 when the splash has no display open"

# A socket pathname can be watched but cannot be opened as a file. Give the
# splash one of those alongside a card logind can take.
perl -MIO::Socket::UNIX -MSocket=SOCK_STREAM -e '
  IO::Socket::UNIX->new(Type => SOCK_STREAM, Local => $ARGV[0], Listen => 1) or die $!
' "$dri/card3"
process 100 "0::/init.scope" 3 "$dri/card0" 4 "$dri/card3"
process 300 "0::/system.slice/systemd-logind.service" 20 "$dri/card0"
cat >"$fake_bin/pidof" <<'SH'
#!/bin/bash
case $1 in
  omarchy-splashd) echo 100 ;;
  systemd-logind) echo 300 ;;
  *) exit 1 ;;
esac
SH
cat >"$fake_bin/inotifywait" <<'SH'
#!/bin/bash
echo "Watches established." >&2
SH
cat >"$fake_bin/perl" <<'SH'
#!/bin/bash
# The fixture's regular file stands in for a DRM card with no master to drop.
[[ $# == 4 && -f /proc/self/fd/${4%%:*} ]]
SH
chmod +x "$fake_bin/inotifywait" "$fake_bin/perl"

rm -f "$adopt" "$test_tmp/notified"
out=$(PATH="$fake_bin:$PATH" bash "$hold_fixture" 2>&1) ||
  fail "hold keeps the openable card after another card fails to open" "$out"
[[ $(cat "$test_tmp/notified") == "--ready" ]] || fail "hold notifies systemd with one card held" "$out"
[[ $out == *"holding $dri/card0 for the next compositor"* && $out == *"letting go: a session has every display"* ]] ||
  fail "hold waits only for cards it opened" "$out"
pass "hold keeps the openable card and waits only for it"

rm -f "$proc/100/fd/3" "$adopt" "$test_tmp/notified"
out=$(PATH="$fake_bin:$PATH" bash "$hold_fixture" 2>&1) ||
  fail "hold exits successfully when every open fails" "$out"
[[ $out == *"could not open any splash display"* ]] ||
  fail "hold reaches the open-failure path when every open fails" "$out"
[[ $(cat "$test_tmp/notified") == "--ready" && ! -e $adopt ]] ||
  fail "hold notifies systemd without adopting a display when every open fails" "$out"
pass "hold notifies systemd without adopting a display when every open fails"

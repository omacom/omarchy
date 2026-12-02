#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

sleep_monitor="$ROOT/bin/omarchy-system-sleep-monitor"
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
mock_omarchy="$tmpdir/omarchy"
producer_pid_file="$tmpdir/producer-pid"
lock_log="$tmpdir/lock-log"
mkdir -p "$mock_bin" "$mock_omarchy/bin"

# Like logind, refuse a delay inhibitor between PrepareForSleep(true) and
# PrepareForSleep(false), and release it when the inhibited command exits.
cat >"$mock_bin/systemd-inhibit" <<'SH'
#!/bin/bash

if [[ -e $SLEEPING ]]; then
  echo refused >>"$LOCK_LOG"
  exit 1
fi
echo inhibit >>"$LOCK_LOG"

while [[ $1 == --* ]]; do
  shift
done

"$@"
status=$?
echo release >>"$LOCK_LOG"
exit "$status"
SH

# One sleep once the inhibitor is held: the operation runs until the delay
# inhibitor is released, then logind announces the wake. The stream ends once
# the inhibitor is taken again, and stalls if a step never happens.
cat >"$mock_bin/dbus-monitor" <<'SH'
#!/bin/bash

echo "$$" >"$PRODUCER_PID_FILE"
await() {
  for _ in {1..200}; do
    (( $(grep -cx "$1" "$LOCK_LOG" 2>/dev/null) >= $2 )) && return 0
    sleep 0.01
  done
  exec sleep 30
}
await inhibit 1
touch "$SLEEPING"
printf '   boolean true\n'
await release 1
rm -f "$SLEEPING"
printf '   boolean false\n'
await inhibit 2
SH

cat >"$mock_omarchy/bin/omarchy-system-sleep-lock" <<'SH'
#!/bin/bash

echo locked >>"$LOCK_LOG"
SH

chmod +x \
  "$mock_bin/systemd-inhibit" \
  "$mock_bin/dbus-monitor" \
  "$mock_omarchy/bin/omarchy-system-sleep-lock"
ln -s "$sleep_monitor" "$mock_omarchy/bin/omarchy-system-sleep-monitor"
: >"$lock_log"

read_monotonic_ms
start_ms=$REPLY
status=0
OMARCHY_PATH="$mock_omarchy" \
  PATH="$mock_bin:$PATH" \
  PRODUCER_PID_FILE="$producer_pid_file" \
  LOCK_LOG="$lock_log" \
  SLEEPING="$tmpdir/sleeping" \
  "$sleep_monitor" || status=$?
read_monotonic_ms
elapsed_ms=$((REPLY - start_ms))

events=$(<"$lock_log")
[[ ${events%%$'\n'*} == "inhibit" && $events == *$'\nlocked\n'* ]] ||
  fail "sleep monitor invokes the lock helper for a sleep event" "$events"
pass "sleep monitor invokes the lock helper for a sleep event"

(( elapsed_ms < 2000 )) ||
  fail "sleep monitor releases the inhibitor after locking" "elapsed: ${elapsed_ms}ms"
pass "sleep monitor releases the inhibitor after locking"

# Exiting to release the inhibitor left the restart to systemd, which fired
# while logind still refused it, so every wake failed the unit (#7280).
[[ $events == $'inhibit\nlocked\nrelease\ninhibit\nrelease' ]] ||
  fail "sleep monitor takes the inhibitor again once logind reports the wake" "$events"
pass "sleep monitor takes the inhibitor again once logind reports the wake"

(( status != 0 )) ||
  fail "sleep monitor exits non-zero when its event stream ends"
pass "sleep monitor exits non-zero when its event stream ends"

producer_pid=$(<"$producer_pid_file")
if kill -0 "$producer_pid" 2>/dev/null; then
  fail "sleep monitor reaps its event producer" "producer still running: $producer_pid"
fi
pass "sleep monitor reaps its event producer"

# Terminating the monitor must also clean up the producer instead of orphaning
# it under the user systemd instance.
cat >"$mock_bin/dbus-monitor" <<'SH'
#!/bin/bash

sleep 0.1
echo "$$" >"$PRODUCER_PID_FILE"
exec sleep 30
SH
chmod +x "$mock_bin/dbus-monitor"
rm -f "$producer_pid_file"

OMARCHY_PATH="$mock_omarchy" \
  PATH="$mock_bin:$PATH" \
  PRODUCER_PID_FILE="$producer_pid_file" \
  LOCK_LOG="$lock_log" \
  SLEEPING="$tmpdir/sleeping" \
  "$sleep_monitor" &
monitor_pid=$!

for _ in {1..100}; do
  [[ -s $producer_pid_file ]] && break
  sleep 0.01
done
if [[ ! -s $producer_pid_file ]]; then
  kill "$monitor_pid" 2>/dev/null || true
  wait "$monitor_pid" 2>/dev/null || true
  fail "sleep monitor starts its event producer"
fi

producer_pid=$(<"$producer_pid_file")
kill "$monitor_pid"
wait "$monitor_pid" 2>/dev/null || true

if kill -0 "$producer_pid" 2>/dev/null; then
  kill "$producer_pid" 2>/dev/null || true
  fail "sleep monitor cleans up its producer when terminated" "producer still running: $producer_pid"
fi
pass "sleep monitor cleans up its producer when terminated"

# A second sleep that starts the moment the first one ends is refused the
# inhibitor too. The monitor lets it pass and takes the inhibitor after it.
# A fresh log keeps the stopped monitor's last writes out of these cases.
lock_log="$tmpdir/lock-log-2"
cat >"$mock_bin/busctl" <<'SH'
#!/bin/bash

if [[ -e $SLEEPING ]]; then
  echo preparing >>"$LOCK_LOG"
  echo "b true"
else
  echo "b false"
fi
SH

cat >"$mock_bin/dbus-monitor" <<'SH'
#!/bin/bash

await() {
  for _ in {1..200}; do
    (( $(grep -cx "$1" "$LOCK_LOG" 2>/dev/null) >= $2 )) && return 0
    sleep 0.01
  done
  exec sleep 30
}
await inhibit 1
touch "$SLEEPING"
printf '   boolean true\n'
await release 1
printf '   boolean false\n   boolean true\n'
await preparing 1
rm -f "$SLEEPING"
printf '   boolean false\n'
await inhibit 2
SH
chmod +x "$mock_bin/busctl" "$mock_bin/dbus-monitor"
: >"$lock_log"

read_monotonic_ms
start_ms=$REPLY
OMARCHY_PATH="$mock_omarchy" \
  PATH="$mock_bin:$PATH" \
  LOCK_LOG="$lock_log" \
  SLEEPING="$tmpdir/sleeping" \
  "$sleep_monitor" || status=$?
read_monotonic_ms
elapsed_ms=$((REPLY - start_ms))

events=$(<"$lock_log")
[[ $events == $'inhibit\nlocked\nrelease\nrefused\npreparing\ninhibit\nrelease' ]] && (( elapsed_ms < 2000 )) ||
  fail "sleep monitor takes the inhibitor after a sleep that beat it" "$events (${elapsed_ms}ms)"
pass "sleep monitor takes the inhibitor after a sleep that beat it"

# At startup nothing is locked yet, so a refused inhibitor fails the unit for
# systemd to restart rather than letting a sleep pass unlocked.
cat >"$mock_bin/dbus-monitor" <<'SH'
#!/bin/bash

exec sleep 30
SH
touch "$tmpdir/sleeping"
: >"$lock_log"

read_monotonic_ms
start_ms=$REPLY
status=0
OMARCHY_PATH="$mock_omarchy" \
  PATH="$mock_bin:$PATH" \
  LOCK_LOG="$lock_log" \
  SLEEPING="$tmpdir/sleeping" \
  "$sleep_monitor" || status=$?
read_monotonic_ms
elapsed_ms=$((REPLY - start_ms))
rm -f "$tmpdir/sleeping"

(( status != 0 && elapsed_ms < 2000 )) ||
  fail "sleep monitor fails when its first inhibitor is refused" "status $status after ${elapsed_ms}ms"
pass "sleep monitor fails when its first inhibitor is refused"

#!/bin/bash

source "$(dirname "$0")/base-test.sh"

require_command jq

TEST_HOME=$(mktemp -d)
FAKE_OMARCHY=$(mktemp -d)
trap 'rm -rf "$TEST_HOME" "$FAKE_OMARCHY"' EXIT

mkdir -p "$FAKE_OMARCHY/bin"

cat >"$FAKE_OMARCHY/bin/omarchy-agent-usage-good" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$HOME/good.calls"
echo '{"schemaVersion":1,"id":"good","name":"Good Agent","totalPrompts":3}'
EOF

cat >"$FAKE_OMARCHY/bin/omarchy-agent-usage-noisy" <<'EOF'
#!/bin/bash
echo "this is not json"
EOF

cat >"$FAKE_OMARCHY/bin/omarchy-agent-usage-skipped" <<'EOF'
#!/bin/bash
echo '{"id":"skipped"}'
EOF

# The updater itself lives in the same namespace as the collectors it globs.
cat >"$FAKE_OMARCHY/bin/omarchy-agent-usage-update" <<'EOF'
#!/bin/bash
echo '{"id":"update"}'
EOF

chmod +x "$FAKE_OMARCHY/bin/"omarchy-agent-usage-*

usage_dir="$TEST_HOME/.local/state/omarchy/agents/usage"

HOME="$TEST_HOME" OMARCHY_PATH="$FAKE_OMARCHY" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" --except skipped 2>/dev/null && fail "update reports a failing collector"
pass "update reports a failing collector"

[[ $(jq -r '.name' "$usage_dir/good.json") == "Good Agent" ]] ||
  fail "update writes each collector's record to the usage directory"
pass "update writes each collector's record to the usage directory"

[[ ! -e $usage_dir/noisy.json ]] ||
  fail "update refuses records that are not valid JSON"
pass "update refuses records that are not valid JSON"

[[ ! -e $usage_dir/skipped.json ]] ||
  fail "update skips agents excluded with --except"
pass "update skips agents excluded with --except"

[[ ! -e $usage_dir/update.json ]] ||
  fail "update does not treat itself as a collector"
pass "update does not treat itself as a collector"

# A second panel refresh must not start another set of full local scans while
# the first refresh still holds the updater lock.
exec {update_lock_fd}>"$usage_dir/.update.lock"
flock -n "$update_lock_fd" || fail "test could not hold the updater lock"
rm -f "$TEST_HOME/good.calls"
HOME="$TEST_HOME" OMARCHY_PATH="$FAKE_OMARCHY" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" 2>/dev/null ||
  fail "a concurrent refresh is skipped successfully"
[[ ! -e $usage_dir/skipped.json ]] || fail "a concurrent refresh does not start collectors"
pass "a concurrent refresh does not start collectors"

# An account operation carries an explicit scope and --force. Preserve it by
# waiting for the active scan, then collecting with the requested arguments.
real_flock=$(command -v flock)
flock_bin="$TEST_HOME/flock-bin"
flock_wait="$TEST_HOME/flock-wait"
mkdir -p "$flock_bin"
mkfifo "$flock_wait"
exec {flock_wait_fd}<>"$flock_wait"
cat >"$flock_bin/flock" <<'EOF'
#!/bin/bash
if [[ ${1:-} != "-n" ]]; then
  printf 'waiting\n' >"$FAKE_FLOCK_WAIT"
fi
exec "$FAKE_REAL_FLOCK" "$@"
EOF
chmod +x "$flock_bin/flock"
PATH="$flock_bin:$PATH" FAKE_REAL_FLOCK="$real_flock" FAKE_FLOCK_WAIT="$flock_wait" \
  HOME="$TEST_HOME" OMARCHY_PATH="$FAKE_OMARCHY" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" --force good 2>/dev/null &
queued_update_pid=$!
IFS= read -r -t 10 -u "$flock_wait_fd" lock_waiting || fail "the explicit refresh reaches the contested lock"
exec {flock_wait_fd}>&-
kill -0 "$queued_update_pid" 2>/dev/null || fail "an explicit refresh waits for the active scan"
[[ ! -e $TEST_HOME/good.calls ]] || fail "a queued refresh does not overlap the active scan"
pass "an explicit refresh waits for the active scan"
flock -u "$update_lock_fd"
exec {update_lock_fd}>&-
wait "$queued_update_pid" || fail "the queued explicit refresh succeeds"
[[ $(<"$TEST_HOME/good.calls") == "--force" ]] || fail "the queued refresh preserves its force flag and agent scope"
pass "the queued refresh preserves its force flag and agent scope"

HOME="$TEST_HOME" OMARCHY_PATH="$FAKE_OMARCHY" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" skipped 2>/dev/null ||
  fail "update succeeds when the requested collectors all pass"
pass "update succeeds when the requested collectors all pass"

[[ -e $usage_dir/skipped.json && ! -e $usage_dir/noisy.json ]] ||
  fail "update with agent arguments only runs the named collectors"
pass "update with agent arguments only runs the named collectors"

rm -rf "$usage_dir"
if output=$(HOME="$TEST_HOME" OMARCHY_PATH="$FAKE_OMARCHY" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" --except '' 2>&1); then
  fail "update refuses an empty --except"
fi
[[ $output == "--except needs an agent" && ! -e $usage_dir/good.json ]] ||
  fail "update refuses an empty --except before collecting anything" "$output"
pass "update refuses an empty --except before collecting anything"

# Collectors take turns rather than all scanning at once, and one that fails
# while others are still queued behind it is still reported.
POOL="$TEST_HOME/pool"
mkdir -p "$POOL/bin" "$POOL/running"
for i in 1 2 3 4 5 6; do
  cat >"$POOL/bin/omarchy-agent-usage-slow$i" <<COLLECTOR
#!/bin/bash
touch "$POOL/running/\$\$"
ls "$POOL/running" | wc -l >>"$POOL/counts"
sleep 0.2
rm "$POOL/running/\$\$"
(( $i == 1 )) && exit 1
echo '{"id":"slow$i"}'
COLLECTOR
done
chmod +x "$POOL/bin/"omarchy-agent-usage-*

rm -rf "$usage_dir"
HOME="$TEST_HOME" OMARCHY_PATH="$POOL" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" 2>/dev/null &&
  fail "update reports a collector that failed while others waited their turn"
most=$(sort -n "$POOL/counts" | tail -1)
written=$(find "$usage_dir" -name 'slow*.json' | wc -l)
(( most <= 2 && written == 5 )) ||
  fail "update runs two collectors at a time and still runs them all" "most at once: $most, records: $written"
pass "update runs two collectors at a time and still runs them all"

HOME="$TEST_HOME" OMARCHY_PATH="$POOL" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" --except slow1 2>/dev/null ||
  fail "update succeeds when every collector that waited its turn passed"
pass "update succeeds when every collector that waited its turn passed"

# The refresh gives way to whatever is in the foreground, and the collectors
# do the scanning, so they have to inherit that.
IDLE="$TEST_HOME/idle"
mkdir -p "$IDLE/bin"
cat >"$IDLE/bin/omarchy-agent-usage-idle" <<COLLECTOR
#!/bin/bash
chrt -p \$\$ >"$IDLE/cpu"
ionice -p \$\$ >"$IDLE/io"
echo '{"id":"idle"}'
COLLECTOR
# The alert after them holds the lock account commands wait on, so it must not.
cat >"$IDLE/bin/omarchy-agent-account-state" <<STATE
#!/bin/bash
chrt -p \$\$ >"$IDLE/\$1"
STATE
chmod +x "$IDLE/bin/"*
mkdir -p "$TEST_HOME/.local/state/omarchy/agents/accounts"
touch "$TEST_HOME/.local/state/omarchy/agents/accounts/claude.json"

HOME="$TEST_HOME" OMARCHY_PATH="$IDLE" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" 2>/dev/null ||
  fail "update runs a collector at idle priority"
[[ $(<"$IDLE/cpu") == *SCHED_IDLE* && $(<"$IDLE/io") == idle* ]] ||
  fail "update runs its collectors at idle CPU and I/O priority" "$(<"$IDLE/cpu") / $(<"$IDLE/io")"
pass "update runs its collectors at idle CPU and I/O priority"

[[ $(<"$IDLE/alert") == *SCHED_OTHER* ]] ||
  fail "update leaves the limit alert at normal priority" "$(<"$IDLE/alert")"
pass "update leaves the limit alert at normal priority"

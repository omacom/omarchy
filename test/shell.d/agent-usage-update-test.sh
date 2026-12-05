#!/bin/bash

source "$(dirname "$0")/base-test.sh"

require_command jq

TEST_HOME=$(mktemp -d)
FAKE_OMARCHY=$(mktemp -d)
trap 'rm -rf "$TEST_HOME" "$FAKE_OMARCHY"' EXIT

mkdir -p "$FAKE_OMARCHY/bin"

cat >"$FAKE_OMARCHY/bin/omarchy-agent-usage-good" <<'EOF'
#!/bin/bash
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

# Every monitor's bar asks for the same refresh at once; one run serves them all.
SHARED="$TEST_HOME/shared"
mkdir -p "$SHARED/bin"
cat >"$SHARED/bin/omarchy-agent-usage-shared" <<COLLECTOR
#!/bin/bash
echo run >>"$SHARED/runs"
deadline=\$(( SECONDS + 5 ))
until [[ -e "$SHARED/release" ]]; do
  (( SECONDS < deadline )) || exit 1
  sleep 0.02
done
[[ ! -e "$SHARED/fail" ]] || exit 1
echo '{"id":"shared"}'
COLLECTOR
chmod +x "$SHARED/bin/"*

# The account-state fixture above belongs to the priority check.
rm -f "$TEST_HOME/.local/state/omarchy/agents/accounts/claude.json"
rmdir "$TEST_HOME/.local/state/omarchy/agents/accounts"
for scenario in scheduled failed explicit mixed interrupted; do
  rm -f "$SHARED/runs" "$SHARED/release" "$SHARED/fail" "$usage_dir/shared.json"
  args=(--scheduled --limits-only shared)
  expected_runs=1 expected_status=0
  if [[ $scenario == "failed" ]]; then
    touch "$SHARED/fail"
    expected_status=1
  elif [[ $scenario == "explicit" ]]; then
    args=(--limits-only shared)
    expected_runs=3
  elif [[ $scenario == "mixed" ]]; then
    expected_runs=3
  elif [[ $scenario == "interrupted" ]]; then
    expected_runs=2
  fi

  waiters=()
  for monitor in 1 2 3; do
    if [[ $scenario == "mixed" ]] && (( monitor == 2 )); then
      args=(--limits-only shared)
    fi
    HOME="$TEST_HOME" OMARCHY_PATH="$SHARED" XDG_STATE_HOME="" \
      "$ROOT/bin/omarchy-agent-usage-update" "${args[@]}" 2>/dev/null &
    waiters+=($!)
    deadline=$(( SECONDS + 5 ))
    if (( monitor == 1 )); then
      until [[ -s $SHARED/runs ]]; do
        (( SECONDS < deadline )) || fail "$scenario collector started"
        sleep 0.02
      done
    else
      until ps -o args= --ppid "${waiters[-1]}" | grep -qE '^flock [0-9]+$'; do
        (( SECONDS < deadline )) || fail "$scenario follower waited for the active refresh"
        sleep 0.02
      done
    fi
  done
  if [[ $scenario == "interrupted" ]]; then
    kill -KILL "${waiters[0]}"
    wait "${waiters[0]}" 2>/dev/null || true
    waiters=("${waiters[@]:1}")
  fi
  touch "$SHARED/release"
  for waiter in "${waiters[@]}"; do
    status=0
    wait "$waiter" || status=$?
    (( status == expected_status )) || fail "$scenario caller returns the refresh outcome" "exit: $status"
  done
  runs=$(wc -l <"$SHARED/runs")
  (( runs == expected_runs )) || fail "$scenario runs the expected number of collectors" "collector runs: $runs"
  if (( expected_status == 0 )); then
    [[ -e $usage_dir/shared.json ]] || fail "$scenario writes the usage record"
  fi
  pass "$scenario waits for and reports the right refresh"
done

# A collector that leaves a daemon running must not keep the next refresh waiting.
cat >"$SHARED/bin/omarchy-agent-usage-shared" <<COLLECTOR
#!/bin/bash
sleep 5 >/dev/null 2>&1 &
echo \$! >"$SHARED/daemon"
echo '{"id":"shared"}'
COLLECTOR

HOME="$TEST_HOME" OMARCHY_PATH="$SHARED" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" 2>/dev/null
HOME="$TEST_HOME" OMARCHY_PATH="$SHARED" XDG_STATE_HOME="" \
  timeout 2 "$ROOT/bin/omarchy-agent-usage-update" 2>/dev/null
status=$?
kill "$(<"$SHARED/daemon")" 2>/dev/null
(( status == 0 )) ||
  fail "update doesn't wait on a daemon a collector left behind" "exit: $status"
pass "update doesn't wait on a daemon a collector left behind"

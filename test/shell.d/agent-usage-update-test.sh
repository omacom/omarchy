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

EXTRA_PIDS=()
PID_FILES=()
cleanup() {
  local f pid
  for f in "${PID_FILES[@]}"; do
    [[ -f $f ]] || continue
    while IFS= read -r pid; do
      [[ -n $pid ]] && kill -KILL "$pid" 2>/dev/null || true
    done <"$f"
  done
  (( ${#EXTRA_PIDS[@]} > 0 )) && kill -KILL "${EXTRA_PIDS[@]}" 2>/dev/null || true
  rm -rf "$TEST_HOME" "$FAKE_OMARCHY"
}
trap cleanup EXIT

pid_running() {
  local pid="$1" stat rest
  [[ -d /proc/$pid ]] || return 1
  IFS= read -r stat 2>/dev/null <"/proc/$pid/stat" || return 1
  rest="${stat##*) }"
  [[ ${rest%% *} != "Z" ]]
}

wait_gone() {
  local pid="$1" deadline=$(( SECONDS + $2 + 1 ))
  while pid_running "$pid" && (( SECONDS < deadline )); do
    sleep 0.05
  done
  ! pid_running "$pid"
}

# A collector that runs past its timeout is stopped with its process group,
# writes nothing, and keeps its previous record while other collectors succeed.
HANG="$TEST_HOME/hang"
mkdir -p "$HANG/bin"
cat >"$HANG/bin/omarchy-agent-usage-good" <<'COLLECTOR'
#!/bin/bash
echo '{"id":"good"}'
COLLECTOR
cat >"$HANG/bin/omarchy-agent-usage-hang" <<COLLECTOR
#!/bin/bash
echo \$\$ >"$HANG/self"
sleep 9 &
echo \$! >"$HANG/child"
setsid sleep 9 &
echo \$! >"$HANG/detached"
bash -c 'trap "" TERM; echo \$\$ >"$HANG/stubborn"; exec sleep 9' &
echo '{"id":"hang","fresh":true}'
wait
COLLECTOR
chmod +x "$HANG/bin/"omarchy-agent-usage-*
PID_FILES+=("$HANG/self" "$HANG/child" "$HANG/detached" "$HANG/stubborn")

rm -rf "$usage_dir"
mkdir -p "$usage_dir"
echo '{"id":"hang","kept":true}' >"$usage_dir/hang.json"
start=$EPOCHREALTIME
hang_code=0
HOME="$TEST_HOME" OMARCHY_PATH="$HANG" XDG_STATE_HOME="" OMARCHY_AGENT_USAGE_COLLECTOR_TIMEOUT=1 \
  "$ROOT/bin/omarchy-agent-usage-update" 2>"$HANG/err" || hang_code=$?
end=$EPOCHREALTIME
elapsed_ms=$(( (${end/[.,]/} - ${start/[.,]/}) / 1000 ))

(( hang_code == 1 )) ||
  fail "update stops a collector that runs past its timeout and keeps its last record" "exit status: $hang_code"
(( elapsed_ms < 7000 )) ||
  fail "update stops a collector that runs past its timeout and keeps its last record" "took ${elapsed_ms}ms"
grep -Fxq "omarchy-agent-usage-update: hang collector timed out after 1s" "$HANG/err" ||
  fail "update stops a collector that runs past its timeout and keeps its last record" "stderr: $(<"$HANG/err")"
jq -e '.kept == true and (has("fresh") | not)' "$usage_dir/hang.json" >/dev/null ||
  fail "update stops a collector that runs past its timeout and keeps its last record" "hang.json: $(<"$usage_dir/hang.json")"
[[ $(jq -r '.id' "$usage_dir/good.json" 2>/dev/null) == "good" ]] ||
  fail "update stops a collector that runs past its timeout and keeps its last record" "good.json missing or wrong"
[[ -s $HANG/self && -s $HANG/child && -s $HANG/stubborn ]] ||
  fail "update stops a collector that runs past its timeout and keeps its last record" "collector did not record pids"
wait_gone "$(<"$HANG/self")" 5 ||
  fail "update stops a collector that runs past its timeout and keeps its last record" "hang collector still running"
wait_gone "$(<"$HANG/child")" 5 ||
  fail "update stops a collector that runs past its timeout and keeps its last record" "plain sleep child still running"
wait_gone "$(<"$HANG/stubborn")" 5 ||
  fail "update stops a collector that runs past its timeout and keeps its last record" "TERM-ignoring child still running"
[[ -z $(find "$usage_dir" -maxdepth 1 -name '.*.??????') ]] ||
  fail "update stops a collector that runs past its timeout and keeps its last record" "temp file left behind"
[[ -s $HANG/detached ]] && kill -KILL "$(<"$HANG/detached")" 2>/dev/null || true
pass "update stops a collector that runs past its timeout and keeps its last record"

# Once the refresh deadline has passed, no further collectors start; those
# already running finish and skipped collectors keep their last record.
LATE="$TEST_HOME/late"
mkdir -p "$LATE/bin"
for name in a b c d; do
  cat >"$LATE/bin/omarchy-agent-usage-$name" <<COLLECTOR
#!/bin/bash
sleep 3
echo '{"id":"$name","fresh":true}'
COLLECTOR
done
chmod +x "$LATE/bin/"omarchy-agent-usage-*

rm -rf "$usage_dir"
mkdir -p "$usage_dir"
echo '{"id":"d","kept":true}' >"$usage_dir/d.json"
late_code=0
HOME="$TEST_HOME" OMARCHY_PATH="$LATE" XDG_STATE_HOME="" OMARCHY_AGENT_USAGE_DEADLINE=2 \
  "$ROOT/bin/omarchy-agent-usage-update" 2>"$LATE/err" || late_code=$?

(( late_code == 1 )) ||
  fail "update starts no more collectors once it is out of time" "exit status: $late_code"
grep -Fxq "omarchy-agent-usage-update: out of time, skipped c d" "$LATE/err" ||
  fail "update starts no more collectors once it is out of time" "stderr: $(<"$LATE/err")"
jq -e '.fresh == true' "$usage_dir/a.json" >/dev/null ||
  fail "update starts no more collectors once it is out of time" "a.json not fresh"
jq -e '.fresh == true' "$usage_dir/b.json" >/dev/null ||
  fail "update starts no more collectors once it is out of time" "b.json not fresh"
[[ ! -e $usage_dir/c.json ]] ||
  fail "update starts no more collectors once it is out of time" "c.json was written"
jq -e '.kept == true and (has("fresh") | not)' "$usage_dir/d.json" >/dev/null ||
  fail "update starts no more collectors once it is out of time" "d.json: $(<"$usage_dir/d.json")"
pass "update starts no more collectors once it is out of time"

# SIGTERM stops running collectors (including one ignoring TERM and a
# TERM-ignoring child) before returning 143 and leaves no temp file or record.
TERM_TREE="$TEST_HOME/term"
mkdir -p "$TERM_TREE/bin"
for name in a b c; do
  {
    echo '#!/bin/bash'
    [[ $name == "b" ]] && echo "trap '' TERM"
    echo "echo \$\$ >>\"$TERM_TREE/pids\""
    echo "sleep 30 &"
    echo "echo \$! >>\"$TERM_TREE/pids\""
    [[ $name == "a" ]] && echo "bash -c 'trap \"\" TERM; echo \$\$ >\"$TERM_TREE/stubborn\"; exec sleep 30' &"
    echo "wait"
  } >"$TERM_TREE/bin/omarchy-agent-usage-$name"
done
chmod +x "$TERM_TREE/bin/"omarchy-agent-usage-*
PID_FILES+=("$TERM_TREE/pids" "$TERM_TREE/stubborn")

rm -rf "$usage_dir"
env HOME="$TEST_HOME" OMARCHY_PATH="$TERM_TREE" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" >/dev/null 2>&1 &
updater_pid=$!
EXTRA_PIDS+=("$updater_pid")

ready_deadline=$(( SECONDS + 10 + 1 ))
while (( SECONDS < ready_deadline )); do
  if [[ -f $TERM_TREE/pids ]] && (( $(wc -l <"$TERM_TREE/pids") >= 4 )) && [[ -s $TERM_TREE/stubborn ]]; then
    break
  fi
  sleep 0.05
done
[[ -f $TERM_TREE/pids ]] && (( $(wc -l <"$TERM_TREE/pids") == 4 )) && [[ -s $TERM_TREE/stubborn ]] ||
  fail "a stopped update has stopped its collectors by the time it returns" "collectors did not reach ready state"

kill -TERM "$updater_pid"
term_code=0
wait "$updater_pid" || term_code=$?

still_alive=()
while IFS= read -r pid; do
  [[ -n $pid ]] && pid_running "$pid" && still_alive+=("$pid")
done <"$TERM_TREE/pids"

(( term_code == 143 )) ||
  fail "a stopped update has stopped its collectors by the time it returns" "exit status: $term_code"
(( ${#still_alive[@]} == 0 )) ||
  fail "a stopped update has stopped its collectors by the time it returns" "still running: ${still_alive[*]}"
(( $(wc -l <"$TERM_TREE/pids") == 4 )) ||
  fail "a stopped update has stopped its collectors by the time it returns" "collector c started"
[[ -z $(find "$usage_dir" -maxdepth 1 -name '.*.??????') ]] ||
  fail "a stopped update has stopped its collectors by the time it returns" "temp file left behind"
! compgen -G "$usage_dir/*.json" >/dev/null ||
  fail "a stopped update has stopped its collectors by the time it returns" "record written"
wait_gone "$(<"$TERM_TREE/stubborn")" 2 ||
  fail "a stopped update has stopped its collectors by the time it returns" "TERM-ignoring child still running"
pass "a stopped update has stopped its collectors by the time it returns"

# A published record is a private snapshot that a lingering background writer
# left behind by the collector cannot modify.
LW="$TEST_HOME/late-writer"
mkdir -p "$LW/bin"
cat >"$LW/bin/omarchy-agent-usage-lw" <<'COLLECTOR'
#!/bin/bash
echo '{"id":"lw"}'
(sleep 1; echo garbage) &
COLLECTOR
chmod +x "$LW/bin/omarchy-agent-usage-lw"

rm -rf "$usage_dir"
lw_code=0
(umask 022; HOME="$TEST_HOME" OMARCHY_PATH="$LW" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" 2>/dev/null) || lw_code=$?
(( lw_code == 0 )) ||
  fail "update publishes a record a lingering writer cannot change" "exit status: $lw_code"
sleep 1.5
[[ $(<"$usage_dir/lw.json") == '{"id":"lw"}' ]] ||
  fail "update publishes a record a lingering writer cannot change" "content: $(<"$usage_dir/lw.json")"
[[ $(stat -c %a "$usage_dir/lw.json") == "600" ]] ||
  fail "update publishes a record a lingering writer cannot change" "mode: $(stat -c %a "$usage_dir/lw.json")"
pass "update publishes a record a lingering writer cannot change"

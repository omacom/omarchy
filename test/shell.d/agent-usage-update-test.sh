#!/bin/bash

source "$(dirname "$0")/base-test.sh"
source "$(dirname "$0")/agents-core.sh"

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

FLAGS="$TEST_HOME/flags"
mkdir -p "$FLAGS/bin"
cat >"$FLAGS/bin/omarchy-agent-usage-custom" <<COLLECTOR
#!/bin/bash
echo "\$*" >"$FLAGS/seen"
echo '{"id":"custom"}'
COLLECTOR
chmod +x "$FLAGS/bin/omarchy-agent-usage-custom"

for flag in --refresh --force --limits-only; do
  HOME="$TEST_HOME" OMARCHY_PATH="$FLAGS" XDG_STATE_HOME="" \
    "$ROOT/bin/omarchy-agent-usage-update" $flag custom 2>/dev/null ||
    fail "update $flag runs a custom collector"
  expected=$flag
  [[ $flag == "--refresh" ]] && expected="--force"
  [[ $(<"$FLAGS/seen") == "$expected" ]] ||
    fail "update $flag passes $expected to a custom collector" "$(<"$FLAGS/seen")"
  pass "update $flag passes $expected to a custom collector"
done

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


# Built-in Go collectors must also run at SCHED_IDLE and idle I/O priority
# (including their child processes) while keeping alert at SCHED_OTHER.
BUILTIN_IDLE="$TEST_HOME/builtin-idle"
mkdir -p "$BUILTIN_IDLE/bin" "$BUILTIN_IDLE/fakebin" "$TEST_HOME/.copilot"
cat >"$BUILTIN_IDLE/bin/omarchy-agent-usage-copilot" <<'WRAP'
#!/bin/bash
exec omarchy-agents-core usage collect copilot "$@"
WRAP
cat >"$BUILTIN_IDLE/bin/omarchy-agent-account-state" <<'STATE'
#!/bin/bash
chrt -p $$ >"$BUILTIN_IDLE/$1"
STATE
cat >"$BUILTIN_IDLE/fakebin/gh" <<'FAKE'
#!/bin/bash
chrt -p $$ >"$BUILTIN_IDLE/builtin-cpu"
ionice -p $$ >"$BUILTIN_IDLE/builtin-io"
exit 1
FAKE
chmod +x "$BUILTIN_IDLE/bin/"* "$BUILTIN_IDLE/fakebin/gh"

HOME="$TEST_HOME" OMARCHY_PATH="$BUILTIN_IDLE" XDG_STATE_HOME="" \
  XDG_CONFIG_HOME="" XDG_CACHE_HOME="" COPILOT_HOME="" \
  GH_TOKEN="" GITHUB_TOKEN="" COPILOT_QUOTA_TOKEN="" \
  BUILTIN_IDLE="$BUILTIN_IDLE" PATH="$BUILTIN_IDLE/fakebin:$PATH" \
  "$ROOT/bin/omarchy-agent-usage-update" --force copilot claude 2>/dev/null ||
  fail "update runs built-in Go collector at idle priority"
[[ -s $BUILTIN_IDLE/builtin-cpu && $(<"$BUILTIN_IDLE/builtin-cpu") == *SCHED_IDLE* && $(<"$BUILTIN_IDLE/builtin-io") == idle* ]] ||
  fail "update runs built-in Go collectors at idle CPU and I/O priority" "$(cat "$BUILTIN_IDLE/builtin-cpu" 2>/dev/null) / $(cat "$BUILTIN_IDLE/builtin-io" 2>/dev/null)"
pass "update runs built-in Go collectors at idle CPU and I/O priority"
[[ $(<"$BUILTIN_IDLE/alert") == *SCHED_OTHER* ]] ||
  fail "update leaves limit alert at normal priority after built-in Go collectors" "$(<"$BUILTIN_IDLE/alert")"
pass "update leaves limit alert at normal priority after built-in Go collectors"

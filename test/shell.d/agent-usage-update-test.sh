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

# Record the dispatch decisions, including collectors that would write an
# empty record. A new sign-in or transcript must count on the very next poll.
panel="$TEST_HOME/panel"
mkdir -p "$panel/bin"
for agent in grok cursor grokbot fireworks muse zai custom; do
  cat >"$panel/bin/omarchy-agent-usage-$agent" <<'EOF'
#!/bin/bash
echo "${0##*-}" >>"$HOME/calls"
echo '{"ready":false,"limits":[]}'
EOF
done
chmod +x "$panel/bin/"*

poll() {
  local expected="$1"
  shift
  : >"$panel/calls"
  env -i HOME="$panel" PATH="$PATH" OMARCHY_PATH="$panel" OMARCHY_AGENT_USAGE_PANEL=1 "$@" ||
    fail "panel refresh succeeds"
  local calls
  calls=$(LC_ALL=C sort "$panel/calls" | paste -sd ' ')
  [[ $calls == "$expected" ]] || fail "expected collectors: $expected" "$calls"
}

update="$ROOT/bin/omarchy-agent-usage-update"
poll custom "$update"
poll "custom grok" GROK_HOME="$panel/elsewhere" "$update" --limits-only
poll "cursor custom grokbot" CURSOR_AUTH_TOKEN=test "$update"
poll "custom fireworks muse zai" OPENCODE_DB="$panel/other.db" "$update"
mkdir -p "$panel/config/omarchy/agents"
touch "$panel/config/omarchy/agents/zai.json"
poll "custom zai" XDG_CONFIG_HOME="$panel/config" "$update"
mkdir -p "$panel/.claude/projects"
poll "custom zai" "$update"
mkdir -p "$panel/.pi/profiles/work/agent/sessions"
poll "custom muse zai" "$update" --except fireworks
pass "panel skips unused collectors but discovers credentials and shared stores on the next refresh"

poll grok "$update" --limits-only grok
poll "cursor custom fireworks grok grokbot muse zai" "$update" --force
poll "cursor custom fireworks grok grokbot muse zai" OMARCHY_AGENT_USAGE_PANEL=0 "$update"
pass "named, forced and command-line updates still run collectors without sources"

state="$panel/.local/state/omarchy/agents"
echo '{"ready":true,"limits":[{}]}' >"$state/usage/grok.json"
poll "custom fireworks grok muse zai" "$update"
poll "custom fireworks muse zai" "$update"
mkdir -p "$state/accounts"
touch "$state/accounts/grok.json"
cat >"$panel/bin/omarchy-agent-account-state" <<'EOF'
#!/bin/bash
echo "$*" >>"$HOME/accounts"
EOF
chmod +x "$panel/bin/omarchy-agent-account-state"
poll "custom fireworks grok muse zai" "$update" --limits-only
[[ $(<"$panel/accounts") == $'refresh\nalert grok' ]] || fail "panel refreshes and alerts registered accounts"
pass "the panel refreshes a stale record after sign-out and always polls registered accounts"

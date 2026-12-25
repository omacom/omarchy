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

# A used-up limit that comes back is announced once, early or not. An account
# switch, a spent credit, a failed check or a dip to 99% is not a reset.
RESETS="$TEST_HOME/resets"
mkdir -p "$RESETS/bin" "$RESETS/state/omarchy/agents/usage"
cat >"$RESETS/bin/omarchy-notification-send" <<NOTIFY
#!/bin/bash
echo "\${@: -2:1} | \${@: -1}" >>"$RESETS/sent"
NOTIFY
cat >"$RESETS/bin/systemd-run" <<TIMER
#!/bin/bash
echo "\$*" >>"$RESETS/timers"
TIMER
chmod +x "$RESETS/bin/"*
ln -s "$ROOT/bin/omarchy-i18n" "$RESETS/bin/omarchy-i18n"
later=$(date -u -d '+3 days' -Iseconds)
due=$(date -u -d '+2 minutes' -Iseconds)

# percent, resetsAt, account, free resets; "stale" as the fifth drops the
# credits the way a failed Codex check does.
reset_round() {
  local percent="$1" resets_at="$2" account="${3-me}" credits="${4:-0}" extra
  if [[ ${5:-} == "stale" ]]; then
    extra='"limitsStale":true'
  else
    extra="\"resetCredits\":{\"available\":$credits}"
  fi
  printf '{"id":"codex","name":"Codex","accountName":"%s","limits":[{"label":"Weekly (7-day)","percent":%s,"resetsAt":"%s"}],%s}\n' \
    "$account" "$percent" "$resets_at" "$extra" >"$RESETS/state/omarchy/agents/usage/codex.json"
  PATH="$RESETS/bin:$PATH" XDG_STATE_HOME="$RESETS/state" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-agent-reset-alert" codex
}
sent() { [[ -f $RESETS/sent ]] && cat "$RESETS/sent"; rm -f "$RESETS/sent"; }
i18n() { OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-i18n" "$@"; }

reset_round 1 "$later"
[[ $(<"$RESETS/timers") == *"--on-calendar=@"*"omarchy-agent-usage-update --limits-only codex" ]] ||
  fail "a used-up limit gets a check for when it's due" "$(<"$RESETS/timers")"
pass "a used-up limit gets a check for when it's due"

reset_round 0.01 "$later"
early_pattern=$(i18n agents.limitResetEarly "Weekly (7-day)" "__DUR__")
early_prefix=${early_pattern%%__DUR__*}
early_suffix=${early_pattern#*__DUR__}
[[ $(sent) == "$(i18n agents.limitsBack Codex) | ${early_prefix}"*"${early_suffix}" ]] ||
  fail "a limit reset before it was due is announced as early"
pass "a limit reset before it was due is announced as early"

reset_round 1 "$due"
reset_round 0 ""
[[ $(sent) == "$(i18n agents.limitsBack Codex) | $(i18n agents.limitReset "Weekly (7-day)")" ]] ||
  fail "a limit back when it was due is announced as reset, not early"
pass "a limit back when it was due is announced as reset, not early"

reset_round 1 "$later" me 1
[[ $(sent) == "$(i18n --count 1 agents.freeResetsArrived 1 Codex) | " ]] ||
  fail "a new free reset credit is announced"
pass "a new free reset credit is announced"

reset_round 1 "$later" me 1 stale
reset_round 1 "$later" me 1
reset_round 0.99 "$later" me 1
reset_round 0 "$later" me 0
reset_round 1 "$later" me 0
reset_round 0 "$later" someone-else 0
[[ -z $(sent) ]] ||
  fail "a failed check, a dip to 99%, a spent credit or an account switch is not announced" "$(sent)"
pass "a failed check, a dip to 99%, a spent credit or an account switch is not announced"

reset_round 1 "$later" someone-else
reset_round 0 "$later" ""
[[ $(sent) == "$(i18n agents.limitsBack Codex) | "* ]] ||
  fail "a record that can't name its account still announces the reset"
pass "a record that can't name its account still announces the reset"

# A state file it can't read is started over rather than breaking every run,
# and credits first seen after a failed check aren't new.
printf '{"codex":{"account":"me","spent":{"Weekly (7-day)":7},"credits":"lots"}}' >"$RESETS/state/omarchy/agents/limit-resets.json"
reset_round 1 "$later" me 0 stale ||
  fail "a state it can't read doesn't fail the run"
reset_round 1 "$later" me 2
reset_round 0.01 "$later" me 2
[[ $(sent) == "$(i18n agents.limitsBack Codex) | "* ]] ||
  fail "a state it can't read is started over, and known credits aren't announced" "$(sent)"
pass "a state it can't read is started over, and known credits aren't announced"

# A stale check after a window's old reset time must not announce a reset,
# and an unset OMARCHY_PATH still schedules the real update command path.
past=$(date -u -d '-2 minutes' -Iseconds)
reset_round 1 "$later" me 1
: >"$RESETS/sent"
: >"$RESETS/timers"
printf '{"id":"codex","name":"Codex","accountName":"me","limits":[{"label":"Weekly (7-day)","percent":1,"resetsAt":"%s"}],"limitsStale":true}\n' "$past" >"$RESETS/state/omarchy/agents/usage/codex.json"
PATH="$RESETS/bin:$PATH" XDG_STATE_HOME="$RESETS/state" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-agent-reset-alert" codex
[[ -z $(sent) && ! -s $RESETS/timers ]] ||
  fail "a stale check past the old reset time must neither notify nor schedule timers"
reset_round 0 "" me 1
[[ $(sent) == "$(i18n agents.limitsBack Codex) | ${early_prefix}"*"${early_suffix}" ]] ||
  fail "a fresh check after a stale check still announces the real reset"

# Signed-out empty limits skip timers, boolean percent is ignored, and unset OMARCHY_PATH falls back.
reset_round 1 "$later" me 1
: >"$RESETS/timers"
printf '{"id":"codex","name":"Codex","accountName":"me","limits":[]}\n' >"$RESETS/state/omarchy/agents/usage/codex.json"
PATH="$RESETS/bin:$PATH" XDG_STATE_HOME="$RESETS/state" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-agent-reset-alert" codex
[[ ! -s $RESETS/timers ]] ||
  fail "a signed-out record with no limits must not schedule timers"
printf '{"id":"codex","name":"Codex","accountName":"me","limits":[{"label":"Weekly (7-day)","percent":1,"resetsAt":"%s"}]}\n' "$later" >"$RESETS/state/omarchy/agents/usage/codex.json"
PATH="$RESETS/bin:$PATH" XDG_STATE_HOME="$RESETS/state" env -u OMARCHY_PATH "$ROOT/bin/omarchy-agent-reset-alert" codex
[[ ! -s $RESETS/timers ]] ||
  fail "unset OMARCHY_PATH should skip scheduling timers instead of using a broken path" "$(<"$RESETS/timers")"

# A cached non-stale answer fetched before an elapsed window's reset time
# (Claude 429 cache) must not announce a reset until a post-reset fetch arrives.
before_ms=$(( ($(date +%s) - 600) * 1000 ))
after_ms=$(( ($(date +%s) + 10) * 1000 ))
past_due=$(date -u -d '-1 minute' -Iseconds)
printf '{"codex":{"account":"me","spent":{"Weekly (7-day)":"%s"},"credits":0}}\n' "$past_due" >"$RESETS/state/omarchy/agents/limit-resets.json"
: >"$RESETS/sent"
printf '{"id":"codex","name":"Codex","accountName":"me","limits":[{"label":"Weekly (7-day)","percent":0,"resetsAt":""}],"limitsStale":false,"limitsFetchedAt":%s}\n' "$before_ms" >"$RESETS/state/omarchy/agents/usage/codex.json"
PATH="$RESETS/bin:$PATH" XDG_STATE_HOME="$RESETS/state" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-agent-reset-alert" codex
[[ -z $(sent) ]] ||
  fail "a cached response fetched before the reset time must not announce a reset" "$(sent)"
printf '{"id":"codex","name":"Codex","accountName":"me","limits":[{"label":"Weekly (7-day)","percent":0,"resetsAt":""}],"limitsStale":false,"limitsFetchedAt":%s}\n' "$after_ms" >"$RESETS/state/omarchy/agents/usage/codex.json"
PATH="$RESETS/bin:$PATH" XDG_STATE_HOME="$RESETS/state" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-agent-reset-alert" codex
[[ $(sent) == "$(i18n agents.limitsBack Codex) | $(i18n agents.limitReset "Weekly (7-day)")" ]] ||
  fail "a fresh check fetched after the reset time should announce the reset" "$(sent)"
printf '{"id":"codex","name":"Codex","accountName":"me","limits":[{"label":"Bool Window","percent":true,"resetsAt":"%s"}]}\n' "$later" >"$RESETS/state/omarchy/agents/usage/codex.json"
PATH="$RESETS/bin:$PATH" XDG_STATE_HOME="$RESETS/state" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-agent-reset-alert" codex
! jq -e '.codex.spent["Bool Window"]' "$RESETS/state/omarchy/agents/limit-resets.json" >/dev/null ||
  fail "a boolean percent must not be treated as a 100% limit"
pass "stale past-due checks, signed-out records, unset OMARCHY_PATH, and boolean values are handled safely"

# Cursor's on-demand title carries the spend, which keeps moving past the cap,
# and a raised cap is a setting rather than a reset.
on_demand_round() {
  printf '{"id":"codex","name":"Codex","accountName":"me","limits":[{"label":"On-demand $%s / $%s","title":"On-demand $%s / $%s Monthly","percent":%s,"resetsAt":"%s","onDemandLimitCents":%s}]}\n' \
    "$1" "$2" "$1" "$2" "$3" "$later" "${2%.*}00" >"$RESETS/state/omarchy/agents/usage/codex.json"
  PATH="$RESETS/bin:$PATH" XDG_STATE_HOME="$RESETS/state" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-agent-reset-alert" codex
}
rm -f "$RESETS/state/omarchy/agents/limit-resets.json" "$RESETS/sent"
on_demand_round 50.00 50.00 1
on_demand_round 50.25 50.00 1
on_demand_round 50.40 50.00 1
on_demand_round 0.00 50.00 0
announced=$(sent)
[[ $announced == *"On-demand \$50.00 Monthly"* && $announced != *$'\n'* ]] ||
  fail "an on-demand budget that overshot its cap is announced once, by its cap" "$announced"
on_demand_round 50.00 50.00 1
on_demand_round 50.00 100.00 0.5
[[ -z $(sent) ]] ||
  fail "a raised on-demand cap is not announced as a reset" "$(sent)"
! jq -e '.codex.spent | length > 0' "$RESETS/state/omarchy/agents/limit-resets.json" >/dev/null ||
  fail "a raised on-demand cap forgets the budget measured against the old one"
pass "on-demand budgets are followed by their cap, not their spend"

# A model and the general allowance can share the same weekly label.
for percent in 1 0.01; do
  cat >"$RESETS/state/omarchy/agents/usage/codex.json" <<JSON
{"name":"Codex","accountName":"separate","limits":[
  {"label":"Weekly (7-day)","percent":1,"resetsAt":"$later"},
  {"label":"Weekly (7-day)","title":"Model Weekly","percent":$percent,"resetsAt":"$due"}
]}
JSON
  PATH="$RESETS/bin:$PATH" XDG_STATE_HOME="$RESETS/state" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-agent-reset-alert" codex
done
notice=$(sent)
still_pattern=$(i18n agents.limitStillSpentFor "Weekly (7-day)" "__DUR__")
still_prefix=${still_pattern%%__DUR__*}
still_suffix=${still_pattern#*__DUR__}
[[ $notice == "$(i18n agents.limitPartlyBack Codex) | $(i18n agents.limitReset "Model Weekly") ${still_prefix}"*"${still_suffix}" ]] ||
  fail "a model reset leaves the general weekly allowance exhausted" "$notice"
pass "a model reset leaves the general weekly allowance exhausted"

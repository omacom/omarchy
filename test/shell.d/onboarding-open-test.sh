#!/bin/bash

# Onboarding in a running shell: the welcome card maps, the flow answers its
# calls, and closing it writes the state and takes the card away. The flow's
# logic is covered without a shell in onboarding-test.sh.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "onboarding opens in a shell"

setup_scratch_shell
mkdir -p "$SCRATCH_HOME/.config/omarchy/defaults"
start_scratch_shell
wait_scratch_shell

# Each reading of the facts looks for an update's terminal once.
printf '#!/bin/bash\n[[ $* != *omarchy-update* ]] || echo read >>"%s"\nexit 1\n' "$SCRATCH_DIR/reads" >"$SCRATCH_BIN/pgrep"
chmod +x "$SCRATCH_BIN/pgrep"

state="$SCRATCH_DIR/onboarding.json"
# A dry run, pinned offline: nothing checks for an update or changes the system.
payload=$(jq -cn --arg state "$state" '{state: $state, dryRun: true, facts: {online: false}}')

summoned=""
for _ in {1..80}; do
  [[ $(scratch_ipc shell summon omarchy.onboarding "$payload" 2>/dev/null || true) == "ok" ]] && { summoned=1; break; }
  kill -0 "$SCRATCH_PID" 2>/dev/null || break
  sleep 0.1
done
[[ -n $summoned ]] || { sed -n '1,120p' "$SCRATCH_LOG" >&2; fail "onboarding summons in a scratch shell"; }
# Its files are compiled first, which can outlast one wait on a busy machine.
wait_scratch_layer omarchy-onboarding mapped || wait_scratch_layer omarchy-onboarding mapped ||
  wait_scratch_layer omarchy-onboarding mapped || { sed -n '1,120p' "$SCRATCH_LOG" >&2; fail "the welcome card maps"; }
pass "the welcome card maps"

info() { scratch_ipc shell call omarchy.onboarding info ""; }

# The state is read through a process, so the flow lands a moment after the card.
ready=""
for _ in {1..50}; do
  [[ $(info | jq -r '.step // ""' 2>/dev/null) == "welcome" ]] && { ready=1; break; }
  sleep 0.1
done
[[ -n $ready ]] || fail "onboarding opens on the welcome step" "$(info)"
[[ $(info | jq -c '[.dryRun, .centered, .error]') == '[true,true,""]' ]] || fail "the welcome step is a centered dry run without an error" "$(info)"
connect=$(jq -r '."onboarding.connect"' "$ROOT/default/i18n/en/shell.json")
[[ $(info | jq -r '.checklist | join(" ")') == "wifi:$connect keys:-" ]] || fail "offline, the checklist offers to connect and shows the shortcuts" "$(info)"
pass "onboarding opens on the welcome checklist"

# Waiting on the welcome page runs nothing, and a change still shows. The one
# reading as it opens may land late on a slow machine; polling every 2 s, or
# faster, makes at least two.
sleep 1
reads=$(wc -l <"$SCRATCH_DIR/reads")
sleep 4.5
(( $(wc -l <"$SCRATCH_DIR/reads") - reads < 2 )) || fail "the welcome page polls while nothing is going on"
echo codex >"$SCRATCH_HOME/.config/omarchy/defaults/agent"
for _ in {1..50}; do
  [[ $(info | jq -r '.agent // ""') == "codex" ]] && break
  sleep 0.1
done
[[ $(info | jq -r '.agent // ""') == "codex" ]] || fail "the welcome page follows the default agent" "$(info)"
pass "the welcome page follows changes without polling"

[[ $(scratch_ipc shell call omarchy.onboarding startTutorial "") == "ok" ]] || fail "the tutorial starts"
[[ $(info | jq -r '.step') == "super-key" ]] || fail "the tutorial begins with the Super key" "$(info)"
pass "the tutorial starts on the Super key"

[[ $(scratch_ipc shell call omarchy.onboarding dismiss "") == "ok" ]] || fail "onboarding dismisses"
wait_scratch_layer omarchy-onboarding absent || fail "the card goes away when onboarding closes"
[[ $(jq -r '.status' "$state") == "dismissed" ]] || fail "closing saves the run as dismissed" "$(cat "$state" 2>&1)"
pass "closing saves the run and takes the card away"

#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The onboarding plugin keeps its logic in plain JS (shell/plugins/onboarding/lib)
# so it runs here without a shell: the flow's state machine, the drill
# trackers replayed over recorded Hyprland events, the views' helpers, the
# copy and its catalog, and the CLI's login decision against the engine's.
require_command node
require_command jq

output=$(node "$ROOT/test/shell.d/fixtures/onboarding/run.js" 2>&1) ||
  fail "onboarding engine, drills, views and login decision" "$output"
pass "onboarding engine, drills, views and login decision"

# A test run must never reach the real state or change the system.
cli() { OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-onboarding" "$@"; }

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

if cli run --stat "$tmp/state.json" >"$tmp/out" 2>&1; then
  fail "an argument the command doesn't know is refused" "$(cat "$tmp/out")"
fi
grep -q "unexpected argument" "$tmp/out" || fail "an unknown argument is named" "$(cat "$tmp/out")"
pass "an argument the command doesn't know is refused"

[[ $(cli login --decide --state "$tmp/none.json") == "start" ]] || fail "login starts a run that has no state"
[[ $(cli --state "$tmp/none.json" login --decide) == "start" ]] || fail "options are read before the command too"
pass "login decides from the state file, wherever --state stands"

[[ $(cli steps | head -n1) == "welcome" && $(cli steps | tail -n1) == "card" ]] || fail "steps lists the flow" "$(cli steps)"
pass "steps lists the flow from welcome to the card"

# The overlay reads facts.sh by line number, so a machine without Wi-Fi, which
# has no network name to print, must still print its line.
mkdir -p "$tmp/bin"
printf '#!/bin/bash\n[[ $1 == "networking" ]] && echo full\nexit 0\n' >"$tmp/bin/nmcli"
printf '#!/bin/bash\necho first-app\n' >"$tmp/bin/omarchy-dock"
printf '#!/bin/bash\n' >"$tmp/bin/omarchy-default-agent"
chmod +x "$tmp/bin"/*
mapfile -t facts < <(HOME="$tmp" PATH="$tmp/bin:$PATH" bash "$ROOT/shell/plugins/onboarding/facts.sh")
[[ ${facts[0]} == "full" && -z ${facts[2]} && ${facts[3]} == "top" && ${facts[4]} == "none" && ${facts[6]} == "first-app" ]] ||
  fail "a wired machine's facts keep their lines" "$(printf '%s\n' "${facts[@]}")"
pass "a wired machine's facts keep their lines"

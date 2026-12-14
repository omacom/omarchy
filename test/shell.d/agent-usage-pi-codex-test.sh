#!/bin/bash

# Pi and native Codex may use different ChatGPT accounts. Their transcript
# roots must stay separate, while Pi's limits still come from Codex's official
# app-server path without exposing Pi's bearer token.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox
require_command jq
require_command rg

home=$(new_home pi-codex)
fake_codex "$home"

# Pi's own scan may use rg before it asks for a bearer. The composed native
# collector must not run rg after that point or expose the credential to it.
real_rg=$(readlink -f "$SANDBOX/tools/rg")
cat >"$home/bin/rg" <<SH
#!/bin/bash
if [[ -n \${CODEX_ACCESS_TOKEN:-} ]]; then
  touch "\$HOME/rg-saw-pi-token"
fi
exec "$real_rg" "\$@"
SH
chmod +x "$home/bin/rg"

# The bearer rotates on every call while its non-secret account claims stay
# fixed, so a token-derived cache identity would incorrectly miss each time.
stub_cli "$home" pi <<'SH' >/dev/null
printf '%s\n' "$@" >"$HOME/pi-args"
count=$(( $(cat "$HOME/pi-token-count" 2>/dev/null || printf 0) + 1 ))
printf '%s\n' "$count" >"$HOME/pi-token-count"
python3 -c 'import base64,json,sys; claims={"sub":"openai-user", "https://api.openai.com/profile":{"email":"pi@example.com"}, "https://api.openai.com/auth":{"chatgpt_account_id":"ws-pi", "chatgpt_user_id":"user-pi", "chatgpt_plan_type":"prolite"}}; body=base64.urlsafe_b64encode(json.dumps(claims).encode()).decode().rstrip("="); print("header."+body+".signature-"+sys.argv[1])' "$count"
SH

# A PATH decoy must not replace the checkout collector used for composition.
stub_cli "$home" omarchy-agent-usage-codex <<'SH' >/dev/null
touch "$HOME/codex-decoy-ran"
exit 99
SH

python3 - "$home" <<'PY'
import sys
from pathlib import Path
from agent_usage_fixtures import pi_reply, write_pi_session

home = Path(sys.argv[1])
write_pi_session(home / ".pi/agent/sessions/project/pi.jsonl", [
  pi_reply("openai-codex", 111, id="pi-1", model="gpt-pi"),
])
write_pi_session(home / ".omp/agent/sessions/project/omp.jsonl", [
  pi_reply("openai-codex", 222, id="omp-1", model="gpt-omp"),
])
PY

pi_record=$(run_collector "$home" pi-codex CODEX_ARGS_FILE="$home/codex-args" CODEX_EXTERNAL_AUTH_FILE="$home/codex-external-auth")
expect_jq "Pi Codex record carries its panel metadata and account label" \
  '{id, name, iconId, launchAgent, accountName, tierLabel}' \
  '{"id":"pi-codex","name":"Codex vía Pi","iconId":"codex","launchAgent":"pi","accountName":"pi@example.com","tierLabel":"Pro 200"}' \
  "$pi_record"
expect_jq "Pi OAuth enters Codex through ephemeral external ChatGPT auth" '.' \
  '{"accountId":"ws-pi","planType":"prolite","experimentalApi":true,"childTokenEnv":false}' \
  "$(<"$home/codex-external-auth")"
expect_jq "Pi Codex counts Pi's openai-codex replies but not OMP's" \
  '{todayTotalTokens, models:(.modelUsage | keys)}' \
  '{"todayTotalTokens":111,"models":["gpt-pi"]}' \
  "$pi_record"
expect_jq "Pi Codex gets live limits through the Codex app-server" \
  '{percents:[.limits[].percent], limitsStale, fetched:(.limitsFetchedAt > 0), usageStatusText, authHelpText}' \
  '{"percents":[0.4,0.7],"limitsStale":false,"fetched":true,"usageStatusText":"","authHelpText":""}' \
  "$pi_record"
[[ ! -e $home/codex-decoy-ran ]] || fail "Pi Codex invokes the checkout's native Codex collector, not a PATH decoy"
[[ $(wc -l <"$home/codex-starts") -eq 1 ]] || fail "Pi Codex starts the fake Codex app-server once on a forced probe"

python3 - "$home" <<'PY'
import sys
from pathlib import Path
from agent_usage_fixtures import pi_reply

path = Path(sys.argv[1]) / ".pi/agent/sessions/project/pi.jsonl"
with path.open("a") as handle:
  import json
  handle.write(json.dumps(pi_reply("openai-codex", 333, id="pi-2", model="gpt-pi-new")) + "\n")
PY

normal=$(run_collector "$home" pi-codex CODEX_ARGS_FILE="$home/codex-args" --)
limits_only=$(run_collector "$home" pi-codex CODEX_ARGS_FILE="$home/codex-args" -- --limits-only)
expect_jq "a normal Pi Codex run reuses a recent local scan" '.todayTotalTokens' '111' "$normal"
expect_jq "Pi Codex --limits-only reuses the recent local scan" '.todayTotalTokens' '111' "$limits_only"
[[ $(wc -l <"$home/codex-starts") -eq 1 ]] || fail "normal and --limits-only Pi probes reuse recent Codex limits"
pass "rotated Pi bearer tokens reuse limits by stable non-secret account identity"

forced=$(run_collector "$home" pi-codex CODEX_ARGS_FILE="$home/codex-args")
expect_jq "Pi Codex --force rescans Pi roots" '.todayTotalTokens' '444' "$forced"
[[ $(wc -l <"$home/codex-starts") -eq 2 ]] || fail "Pi Codex --force forces the composed Codex limits probe"

native_record=$(run_collector "$home" codex CODEX_ARGS_FILE="$home/native-codex-args")
expect_jq "native Codex counts OMP's openai-codex replies but not Pi's" \
  '{todayTotalTokens, models:(.modelUsage | keys)}' \
  '{"todayTotalTokens":222,"models":["gpt-omp"]}' \
  "$native_record"
[[ ! -e $home/rg-saw-pi-token ]] || fail "Pi's bearer never reaches local scan subprocesses"
pass "Pi's bearer is confined to the limits composition path"

starts_before=$(wc -l <"$home/codex-starts")
run_collector "$home" codex CODEX_ACCESS_TOKEN=opaque-native-automation-token >/dev/null
starts_after_forced=$(wc -l <"$home/codex-starts")
run_collector "$home" codex CODEX_ACCESS_TOKEN=opaque-native-automation-token -- >/dev/null
starts_after_reuse=$(wc -l <"$home/codex-starts")
[[ $starts_after_forced -eq $((starts_before + 1)) && $starts_after_reuse -eq $starts_after_forced ]] ||
  fail "an opaque native CODEX_ACCESS_TOKEN keeps its limits cache across runs"
pass "opaque native Codex access tokens retain hashed cache reuse"

find "$home/.cache" -type f -name 'codex-limits-*.json' -delete
rejected=$(run_collector "$home" pi-codex CODEX_EXTERNAL_AUTH_REJECT="account/login/start.chatgptAuthTokens requires experimentalApi capability")
expect_jq "an explicit external-auth rejection is not stale or retried as transport" \
  '{limits, limitsStale, retryAdvised:(.retryAdvised // false), usageStatusText}' \
  '{"limits":[],"limitsStale":false,"retryAdvised":false,"usageStatusText":"Codex vía Pi limits unavailable"}' \
  "$rejected"

for token_number in 1 2 3 4 5; do
  fake_token=$(python3 -c 'import base64,json,sys; claims={"sub":"openai-user", "https://api.openai.com/profile":{"email":"pi@example.com"}, "https://api.openai.com/auth":{"chatgpt_account_id":"ws-pi", "chatgpt_user_id":"user-pi", "chatgpt_plan_type":"prolite"}}; body=base64.urlsafe_b64encode(json.dumps(claims).encode()).decode().rstrip("="); print("header."+body+".signature-"+sys.argv[1])' "$token_number")
  [[ $pi_record != *"$fake_token"* && $forced != *"$fake_token"* && $rejected != *"$fake_token"* ]] || fail "Pi's bearer token never appears in a record"
  if grep -R -a -F -- "$fake_token" "$home" >/dev/null 2>&1; then
    fail "Pi's bearer token never appears in stderr, arguments, caches, or other files"
  fi
done
pass "Pi bearer tokens stay out of records, stderr, arguments, caches, and files"
expect_jq "Pi is invoked only through its public bearer-token interface" '.' \
  '["auth","print-bearer-token","--provider","openai-codex","--min-expiry","10m"]' \
  "$(jq -R -s 'split("\n")[:-1]' "$home/pi-args")"

rm "$home/bin/pi"
signed_out=$(run_collector "$home" pi-codex)
expect_jq "signed-out Pi keeps historical local stats with the standard waiting status" \
  '{ready, todayTotalTokens, limits, usageStatusText}' \
  '{"ready":true,"todayTotalTokens":444,"limits":[],"usageStatusText":"Waiting for auth"}' \
  "$signed_out"

pass "Pi and native Codex usage stay partitioned while Pi limits use a private bearer token"

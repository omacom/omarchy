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
mkdir -p "$home/.pi/agent"
printf '%s\n' '{"openai-codex":{"type":"oauth","access":"auth-access-secret","refresh":"auth-refresh-secret"}}' >"$home/.pi/agent/auth.json"
chmod 000 "$home/.pi/agent/auth.json"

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
python3 - "$home/.cache" <<'PY'
import base64
import hashlib
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
secrets = ["auth-access-secret", "auth-refresh-secret"]
for token_number in range(1, 6):
  claims = {
    "sub": "openai-user",
    "https://api.openai.com/profile": {"email": "pi@example.com"},
    "https://api.openai.com/auth": {
      "chatgpt_account_id": "ws-pi",
      "chatgpt_user_id": "user-pi",
      "chatgpt_plan_type": "prolite",
    },
  }
  body = base64.urlsafe_b64encode(json.dumps(claims).encode()).decode().rstrip("=")
  secrets.append(f"header.{body}.signature-{token_number}")
needles = set(secrets)
for secret in secrets:
  needles.add(hashlib.sha1(secret.encode()).hexdigest())
  needles.add(hashlib.sha256(secret.encode()).hexdigest())
for path in root.rglob("*"):
  if not path.is_file():
    continue
  text = path.name + "\n" + path.read_text(errors="replace")
  if any(needle in text for needle in needles):
    raise SystemExit(f"secret or secret-derived hash persisted in {path}")
PY
pass "Pi caches contain no OAuth access or refresh secrets or their hashes"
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

# A claim can transfer one canonical root without moving that root. The scan
# cache must miss on the ownership signature rather than serving Pi's old row.
partition_home=$(new_home pi-codex-partition-cache)
partition_root="$partition_home/shared-sessions"
mkdir -p "$partition_home/.pi/agent" "$partition_home/.omp/agent" "$partition_root"
printf '{"sessionDir":"%s"}\n' "$partition_root" >"$partition_home/.pi/agent/settings.json"
printf '{"sessionDir":"%s"}\n' "$partition_root" >"$partition_home/.omp/agent/settings.json"
python3 - "$partition_root/session.jsonl" <<'PY'
import sys
from pathlib import Path
from agent_usage_fixtures import pi_reply, write_pi_session

write_pi_session(Path(sys.argv[1]), [
  pi_reply("openai-codex", 515, id="partition-cache", model="partition-cache-model"),
])
PY

owned_before=$(run_collector "$partition_home" pi-codex)
expect_jq "an equal shared settings claim initially belongs to Pi" '.todayTotalTokens' '515' "$owned_before"
mapfile -t partition_caches < <(find "$partition_home/.cache" -type f -name 'pi-codex-scan-*.json' -print)
(( ${#partition_caches[@]} == 1 )) || fail "the Pi ownership scan writes one cache for the canonical union"
partition_signature_before=$(jq -r '.piOmpSessionPartition' "${partition_caches[0]}")

rm "$partition_home/.pi/agent/settings.json"
owned_after=$(run_collector "$partition_home" pi-codex --)
expect_jq "a cached Pi scan is invalidated when the unchanged union transfers to OMP" '.todayTotalTokens' '0' "$owned_after"
mapfile -t partition_caches_after < <(find "$partition_home/.cache" -type f -name 'pi-codex-scan-*.json' -print)
if (( ${#partition_caches_after[@]} != 1 )) || [[ ${partition_caches_after[0]} != "${partition_caches[0]}" ]]; then
  fail "ownership changes keep the same root-keyed scan cache path"
fi
partition_signature_after=$(jq -r '.piOmpSessionPartition' "${partition_caches_after[0]}")
[[ $partition_signature_after != "$partition_signature_before" ]] || fail "ownership changes update the scan cache match signature"
owned_by_omp=$(run_collector "$partition_home" codex)
expect_jq "the transferred shared root is retained exactly once by native Codex" '.todayTotalTokens' '515' "$owned_by_omp"
pass "Pi scan caches invalidate on ownership changes even when canonical union roots stay unchanged"

python3 - <<'PY'
import json
import subprocess
from pathlib import Path
from unittest.mock import patch

from agent_usage_fixtures import check, expect, home, jwt, load_collector, run_main, sandbox


def auth_file(contents="credential-one"):
  path = home() / ".pi/agent/auth.json"
  path.parent.mkdir(parents=True, exist_ok=True)
  path.write_text(contents)
  return path


def oauth_token(account, email):
  return jwt({
    "sub": f"user-{account}",
    "https://api.openai.com/profile": {"email": email},
    "https://api.openai.com/auth": {
      "chatgpt_account_id": account,
      "chatgpt_user_id": f"user-{account}",
      "chatgpt_plan_type": "pro",
    },
  })


def module_for_test():
  module = load_collector("pi-codex")
  import collectors
  module.cached_local_stats = lambda _max_age: collectors.empty_stats()
  module.find_command = lambda name: "/fake/pi" if name == "pi" else None
  return module


def timeout(*_args, **_kwargs):
  raise subprocess.TimeoutExpired(["pi", "auth", "print-bearer-token"], 20)


# A bearer refresh timeout keeps only the limits belonging to the unchanged
# auth-file revision, including its plan and account label, and asks again.
sandbox()
auth_file()
module = module_for_test()
cache = module.pi_limits_cache(module.pi_auth_revision())
cache.save(
  [{"label": "Weekly", "percent": 0.6, "resetsAt": ""}],
  tierLabel="Pro 200",
  accountName="cached@example.com",
)
with patch.object(module.subprocess, "run", side_effect=timeout):
  record = run_main(module, "--force")
expect(
  "a Pi bearer timeout keeps matching cached limits stale and schedules a retry",
  [record["limits"][0]["percent"], record["limitsStale"], record["tierLabel"], record["accountName"], record["retryAdvised"]],
  [0.6, True, "Pro 200", "cached@example.com", True],
  record,
)

# A successful plan-only answer remains enough to show the account, but empty
# limits are never called stale.
sandbox()
auth_file()
module = module_for_test()
module.pi_limits_cache(module.pi_auth_revision()).save([], tierLabel="Business", accountName="plan@example.com")
with patch.object(module.subprocess, "run", side_effect=timeout):
  record = run_main(module, "--force")
expect(
  "a Pi timeout keeps a plan-only cache visible without marking empty limits stale",
  [record["limits"], record["limitsStale"], record["tierLabel"], record["accountName"], record["retryAdvised"]],
  [[], False, "Business", "plan@example.com", True],
  record,
)

# With no answer for this exact revision, a timeout is unavailable rather than
# borrowing another account's numbers.
sandbox()
auth_file()
module = module_for_test()
with patch.object(module.subprocess, "run", side_effect=timeout):
  record = run_main(module, "--force")
expect(
  "a Pi bearer timeout without a matching cache is unavailable and retried",
  [record["limits"], record["tierLabel"], record["limitsStale"], record["usageStatusText"], record["retryAdvised"]],
  [[], "", False, "Codex vía Pi limits unavailable", True],
  record,
)

# Rewriting auth.json between the preflight stat and a timed-out command moves
# the retry to a new cache key; the old account's cache cannot stand in.
sandbox()
path = auth_file("credential-old")
module = module_for_test()
module.pi_limits_cache(module.pi_auth_revision()).save(
  [{"label": "Weekly", "percent": 0.8, "resetsAt": ""}],
  tierLabel="Old plan",
  accountName="old@example.com",
)
calls = 0


def switch_then_timeout(*_args, **_kwargs):
  global calls
  calls += 1
  if calls == 1:
    path.write_text("credential-new-and-a-different-size")
  return timeout()


with patch.object(module.subprocess, "run", side_effect=switch_then_timeout):
  record = run_main(module, "--force")
expect(
  "auth-file metadata changes prevent fallback to the previous Pi account",
  [record["limits"], record["tierLabel"], record.get("accountName", ""), record["limitsStale"], record["retryAdvised"], calls],
  [[], "", "", False, True, 2],
  record,
)

# An account switch during bearer retrieval discards the first token and makes
# one stable second attempt before asking Codex.
sandbox()
path = auth_file("account-a")
module = module_for_test()
token_a = oauth_token("workspace-a", "a@example.com")
token_b = oauth_token("workspace-b", "b@example.com")
printed = 0
queried = []


def switching_bearer(*_args, **_kwargs):
  global printed
  printed += 1
  if printed == 1:
    path.write_text("account-b-with-new-metadata")
    return subprocess.CompletedProcess([], 0, stdout=(token_a + "\n").encode())
  return subprocess.CompletedProcess([], 0, stdout=(token_b + "\n").encode())


def limits_for_token(token, *_args):
  queried.append(token)
  return ({
    "limits": [{"label": "Weekly", "percent": 0.2, "resetsAt": ""}],
    "tierLabel": "Pro 200",
    "usageStatusText": "",
    "authHelpText": "",
    "limitsStale": False,
    "limitsFetchedAt": 1,
  }, False)


with patch.object(module.subprocess, "run", side_effect=switching_bearer), patch.object(module, "codex_limits", side_effect=limits_for_token):
  record = run_main(module, "--force")
expect(
  "an account change during bearer retrieval discards the first token and requires a stable retry",
  [printed, queried, record["accountName"], record["limits"][0]["percent"]],
  [2, [token_b], "b@example.com", 0.2],
  record,
)

# A switch while Codex is querying invalidates the result and old label; no
# cache is reused across that moving revision.
sandbox()
path = auth_file("account-a")
module = module_for_test()
token_a = oauth_token("workspace-a", "a@example.com")


def stable_bearer(*_args, **_kwargs):
  return subprocess.CompletedProcess([], 0, stdout=(token_a + "\n").encode())


def switching_query(*_args):
  path.write_text("account-b-during-query")
  return ({
    "limits": [{"label": "Weekly", "percent": 0.9, "resetsAt": ""}],
    "tierLabel": "Wrong account",
    "usageStatusText": "",
    "authHelpText": "",
    "limitsStale": False,
    "limitsFetchedAt": 1,
  }, False)


with patch.object(module.subprocess, "run", side_effect=stable_bearer), patch.object(module, "codex_limits", side_effect=switching_query):
  record = run_main(module, "--force")
expect(
  "an account change during the Codex query discards its result and advises retry",
  [record["limits"], record["tierLabel"], record.get("accountName", ""), record["limitsStale"], record["retryAdvised"]],
  [[], "", "", False, True],
  record,
)

# Pi 1.10's no-refresh check proves only that an OAuth entry is configured:
# even an expired access token with no usable refresh can answer ready. Runtime
# failures and older unsupported output are similarly inconclusive. All keep
# only the matching cache and retry; only credentials_not_configured proves
# this provider has no sign-in.
def failed_bearer_record(check_stdout, check_returncode, bearer_stdout=b"refresh failed\n", bearer_returncode=1):
  sandbox()
  auth_file()
  module = module_for_test()
  module.pi_limits_cache(module.pi_auth_revision()).save(
    [{"label": "Weekly", "percent": 0.3, "resetsAt": ""}],
    tierLabel="Pro 200",
    accountName="cached@example.com",
  )
  commands = []

  def failed(command, **_kwargs):
    commands.append(command)
    if command[1:3] == ["auth", "check"]:
      return subprocess.CompletedProcess(command, check_returncode, stdout=check_stdout)
    return subprocess.CompletedProcess(command, bearer_returncode, stdout=bearer_stdout)

  with patch.object(module.subprocess, "run", side_effect=failed):
    return run_main(module, "--force"), commands


record, commands = failed_bearer_record(
  json.dumps({"status": "ready", "provider": "openai-codex", "authType": "oauth"}).encode(),
  0,
  bearer_stdout=b"\xff\n",
  bearer_returncode=0,
)
expect(
  "ready after malformed bearer output is inconclusive and keeps matching cached limits temporarily",
  [record["limits"][0]["percent"], record["limitsStale"], record["accountName"], record["retryAdvised"]],
  [0.3, True, "cached@example.com", True],
  record,
)
check(
  "the Pi auth preflight is secret-free",
  commands[-1][1:] == ["auth", "check", "--provider", "openai-codex", "--json", "--no-refresh"]
  and "--credentials" not in commands[-1],
  str(commands),
)

for description, check_stdout, check_returncode in (
  (
    "invalid_state is a temporary Pi runtime/config failure",
    json.dumps({"status": "invalid", "provider": "openai-codex", "reason": "invalid_state"}).encode(),
    2,
  ),
  (
    "provider_not_found is a temporary Pi runtime/provider failure",
    json.dumps({"status": "not_ready", "provider": "openai-codex", "reason": "provider_not_found"}).encode(),
    1,
  ),
  ("unsupported auth-check output is temporary", b"Unknown auth command: check\n", 1),
):
  record, _commands = failed_bearer_record(check_stdout, check_returncode)
  expect(
    description,
    [record["limits"][0]["percent"], record["limitsStale"], record["accountName"], record["retryAdvised"]],
    [0.3, True, "cached@example.com", True],
    record,
  )

record, _commands = failed_bearer_record(
  json.dumps({
    "status": "not_ready",
    "provider": "openai-codex",
    "reason": "credentials_not_configured",
  }).encode(),
  1,
)
expect(
  "credentials_not_configured affirmatively identifies genuine Pi sign-out without retry or cache fallback",
  [record["usageStatusText"], record["limits"], record["tierLabel"], record["limitsStale"], record.get("retryAdvised", False)],
  ["Sign-in expired", [], "", False, False],
  record,
)
PY

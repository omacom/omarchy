#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# The helper talks to Dropbox over HTTP; every request is replaced here, and
# the keyring is out of the picture so the refresh token lives in the state dir.
if XDG_STATE_HOME="$test_tmp/state" XDG_CACHE_HOME="$test_tmp/cache" HELPER_DIR="$ROOT/shell/plugins/panels/dropbox" \
  python3 -I - >"$test_tmp/output" 2>&1 <<'PY'
import json, os, sys, threading, time
sys.path.insert(0, os.environ["HELPER_DIR"])
import dropbox_api as api

api.shutil.which = lambda name: None
state, cache = api.state_dir(), api.cache_dir()
failures = []

def check(ok, name):
  print(("ok - " if ok else "not ok - ") + name)
  if not ok:
    failures.append(name)

def reset():
  api.clear_tokens()
  api._write_private(state / "refresh_token", "refresh")

def reply(used=1000, tag="individual", **allocation):
  return {"used": used, "allocation": {".tag": tag, **allocation}}

# Quota parsing: a team's per-member cap wins over the pooled allocation.
check(api.parse_space_usage(reply(5, allocated=2000)) == (5, 2000), "individual allocation is the quota")
check(api.parse_space_usage(reply(5, "team", allocated=9000, user_within_team_space_allocated=400)) == (5, 400), "a team member cap is the quota")
check(api.parse_space_usage(reply(5, "team", allocated=9000)) == (5, 9000), "a team without a cap uses the pooled allocation")

# A rejected access token is renewed once and the read retried.
reset()
calls = []
def renewing(url, data, headers=None):
  calls.append(url)
  if url == api.TOKEN_URL:
    return {"access_token": f"token{len(calls)}", "expires_in": 3600}
  if headers["Authorization"] == "Bearer token1":
    raise api.ApiError("HTTP 401: expired_access_token", 401)
  return reply(7, allocated=2000)
api._post = renewing
reading = api.space_usage("key")
check(reading["used"] == 7 and reading["allocated"] == 2000 and not reading["stale"], "a rejected token is renewed and the read retried")

# Revoked access: two rejections drop the connection instead of showing it as connected.
reset()
api._write_private(cache / "space.json", "{}")
def rejecting(url, data, headers=None):
  if url == api.TOKEN_URL:
    return {"access_token": "t", "expires_in": 3600}
  raise api.ApiError("HTTP 401: invalid_access_token", 401)
api._post = rejecting
try:
  api.space_usage("key")
  check(False, "revoked authorization is reported as not connected")
except api.NotConnected:
  check(api.load_refresh_token() == "" and not (state / "access_token.json").exists(), "revoked authorization is reported as not connected and forgotten")

# A network failure keeps the last reading, marked stale, with its age.
reset()
old = time.time() - 3600
api._write_private(cache / "space.json", json.dumps({"appKey": "key", "used": 3, "allocated": 4, "fetchedAt": old}))
def offline(url, data, headers=None):
  raise api.ApiError("network error: unreachable")
api._post = offline
reading = api.space_usage("key")
check(reading["stale"] and reading["used"] == 3 and reading["fetchedAt"] == old and "network error" in reading["error"], "a network failure keeps the last reading, stale")

# The reading belongs to the desktop account that was authorized.
reset()
api._write_private(state / "account.json", json.dumps({"host": "host-a", "email": "a@example.com"}))
api._write_private(cache / "space.json", json.dumps({"appKey": "key", "used": 3, "allocated": 4, "fetchedAt": time.time()}))
reading = api.space_usage("key", "host-a")
check(reading["account"] == "a@example.com", "the authorized account is reported with the reading")
try:
  api.space_usage("key", "host-b")
  check(False, "a different desktop account drops the reading")
except api.NotConnected:
  check(api.load_refresh_token() == "" and not (cache / "space.json").exists(), "a different desktop account drops the reading and the tokens")

# Concurrent writers each get their own scratch file.
target = state / "shared.json"
errors = []
def writer(n):
  try:
    for i in range(50):
      api._write_private(target, json.dumps({"n": n, "i": i}))
  except Exception as error:
    errors.append(error)
threads = [threading.Thread(target=writer, args=(n,)) for n in range(6)]
[t.start() for t in threads]
[t.join() for t in threads]
check(not errors and isinstance(json.loads(target.read_text()), dict) and not list(state.glob("*.tmp")), "concurrent cache writes do not collide")

sys.exit(1 if failures else 0)
PY
then
  while IFS= read -r line; do pass "${line#ok - }"; done < <(grep '^ok - ' "$test_tmp/output")
else
  cat "$test_tmp/output" >&2
  fail "dropbox quota helper behaves"
fi

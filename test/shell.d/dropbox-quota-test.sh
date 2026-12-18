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

def reset(namespace="111"):
  api.clear_tokens()
  api._write_private(state / "refresh_token", "refresh")
  api._write_private(state / "account.json", json.dumps({"email": "a@example.com", "namespaces": [namespace]}))

def current_account(root, home=None, email="a@example.com"):
  return {"email": email, "root_info": {"root_namespace_id": root, "home_namespace_id": home or root}}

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
reading = api.space_usage("key", "111")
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
  api.space_usage("key", "111")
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
reading = api.space_usage("key", "111")
check(reading["stale"] and reading["used"] == 3 and reading["fetchedAt"] == old and "network error" in reading["error"], "a network failure keeps the last reading, stale")

# Only the account that owns the synced folder may supply its numbers.
reset()
api._write_private(cache / "space.json", json.dumps({"appKey": "key", "used": 3, "allocated": 4, "fetchedAt": time.time()}))
check(api.space_usage("key", "111")["account"] == "a@example.com", "the authorized account is reported with the reading")
try:
  api.space_usage("key", "222")
  check(False, "a folder synced by another account drops the reading")
except api.NotConnected:
  check(api.load_refresh_token() == "" and not (cache / "space.json").exists(), "a folder synced by another account drops the reading and the tokens")

reset()
try:
  api.space_usage("key", "")
  check(False, "an unidentified folder gets no reading")
except api.NotConnected:
  check(False, "an unidentified folder keeps the connection")
except api.ApiError:
  check(api.load_refresh_token() == "refresh", "an unidentified folder gets no reading and keeps the connection")

# Authorizing a different account in the browser is refused and changes nothing.
reset()
api._post = lambda url, data, headers=None: current_account("222", email="b@example.com")
try:
  api._connect("key", "111", "other-refresh", "other-token", 3600)
  check(False, "authorizing another account is refused")
except api.NotConnected as error:
  check("b@example.com" in str(error) and api.load_refresh_token() == "refresh" and api.linked_account()["email"] == "a@example.com", "authorizing another account is refused")

# A team member's folder may be either the team root or their home namespace.
reset()
api._post = lambda url, data, headers=None: current_account("900", "111")
api._connect("key", "111", "new-refresh", "new-token", 3600)
check(api.load_refresh_token() == "new-refresh" and api.linked_account()["namespaces"] == ["111", "900"], "the synced account is connected")

# An authorization saved without an identity is checked before it is used.
reset()
(state / "account.json").unlink()
def unidentified(url, data, headers=None):
  if url == api.TOKEN_URL:
    return {"access_token": "t", "expires_in": 3600}
  return current_account("222") if url == api.ACCOUNT_URL else reply(7, allocated=2000)
api._post = unidentified
try:
  api.space_usage("key", "111")
  check(False, "an authorization without an identity is verified")
except api.NotConnected:
  check(api.load_refresh_token() == "", "an authorization without an identity is verified before use")

# The folder's own marker file names the account that syncs it.
import status
folder = state.parent / "Dropbox"
folder.mkdir(parents=True)
check(status.folder_namespace({"path": str(folder)}) == "", "a folder without a marker has no namespace")
(folder / ".dropbox").write_text(json.dumps({"tag": "dropbox", "ns": 111}))
check(status.folder_namespace({"path": str(folder)}) == "111", "the folder marker gives the namespace")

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

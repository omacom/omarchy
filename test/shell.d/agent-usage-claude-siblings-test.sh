#!/bin/bash

# Claude limits read with a sibling CLI's token once Claude Code's saved one
# has lapsed. omp and pi are stubbed on PATH, so the real subprocess path
# runs: omp with two accounts it selects by position, pi with a third, each
# logging what it was asked. Anthropic is answered per token: the profile
# endpoint says whose a token is, the usage endpoint how much it has used.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *
import shutil

sleep = shutil.which("sleep")
stubs = Path(os.environ["SANDBOX"]) / "siblings"
log = stubs / "calls.log"
stubs.mkdir()
(stubs / "omp").write_text(f"""#!/bin/bash
echo "omp $*" >>{log}
case "$*" in
  "token anthropic --list") printf '1. a@example.com (Org A)\\n2. b@example.com (Org B)\\n' ;;
  "token anthropic --account 1") [[ -z ${{SIBLING_STALL:-}} ]] || exec {sleep} 10; echo sk-ant-oat01-a ;;
  "token anthropic --account 2") echo sk-ant-oat01-b ;;
  *) exit 1 ;;
esac
""")
(stubs / "pi").write_text(f"""#!/bin/bash
echo "pi $*" >>{log}
if [[ $* == "auth print-bearer-token --provider anthropic" ]]; then
  echo sk-ant-oat01-p
else
  exit 1
fi
""")
for name in ("omp", "pi"):
  (stubs / name).chmod(0o755)
# Only the stubs and the sandbox's own tools: never a developer's real omp.
os.environ["PATH"] = os.pathsep.join((str(stubs), os.environ["SANDBOX"] + "/tools"))

OWNERS = {
  "sk-ant-oat01-a": {"account": {"uuid": "user-a"}, "organization": {"uuid": "org-a"}},
  "sk-ant-oat01-b": {"account": {"uuid": "user-b"}, "organization": {"uuid": "org-b"}},
  "sk-ant-oat01-p": {"account": {"uuid": "user-p"}, "organization": {"uuid": "org-p"}},
}
USED = {"sk-ant-oat01-a": 11.0, "sk-ant-oat01-b": 22.0, "sk-ant-oat01-p": 33.0}


def bearer(request):
  return request.get_header("Authorization").split(" ", 1)[1]


def profile(request):
  return OWNERS.get(bearer(request), 401)


def usage(request):
  token = bearer(request)
  return {"five_hour": {"utilization": USED[token]}} if token in USED else 401


def sign_in(home, token, expires, refresh_expires, identity, profile_file=None):
  write_json(home / ".credentials.json", {"claudeAiOauth": {"accessToken": token, "expiresAt": expires, "refreshTokenExpiresAt": refresh_expires, "subscriptionType": "max"}})
  user, _, org = identity.partition("/")
  write_json(profile_file or home / ".claude.json", {"oauthAccount": {"accountUuid": user, "organizationUuid": org}})


# The collector run as the panel runs it, with what it sent to the usage
# endpoint and which sibling commands it ran; profile_checks counts the
# tokens it showed the profile endpoint.
def collect_with_siblings(search_seconds=None):
  global profile_checks
  log.write_text("")
  collector = load_collector("claude")
  if search_seconds is not None:
    collector.SIBLING_SEARCH_SECONDS = search_seconds
  with FakeHttp({"oauth/profile": profile, "oauth/usage": usage}) as http:
    record = run_main(collector, "--force")
  probes = [r["headers"]["authorization"].split(" ", 1)[1] for r in http.requests if "oauth/usage" in r["url"]]
  profile_checks = sum("oauth/profile" in r["url"] for r in http.requests)
  return record, probes, log.read_text().splitlines()


claude = home() / ".claude"
live_refresh = ms_in(86400)


def single(token, expires, refresh_expires, identity):
  sign_in(claude, token, expires, refresh_expires, identity, home() / ".claude.json")
  return collect_with_siblings()


# omp's second account is the one this home is signed in as: the first is
# asked, shown to belong to someone else, and passed over.
record, probes, calls = single("lapsed", 1000, live_refresh, "user-b/org-b")
expect("a paused home probes with the sibling token that is its own", probes, ["sk-ant-oat01-b"], record)
expect("a borrowed token's limits are live, with nothing to report",
       [record["usageStatusText"], record["limitsStale"], [entry["percent"] for entry in record["limits"]]], ["", False, [0.22]], record)

# A lapsed refresh token borrows the same way, and pi stands in when omp holds
# nothing for this home.
record, probes, calls = single("lapsed", 1000, 1000, "user-p/org-p")
expect("an expired home borrows pi's token when it is the home's own", [probes, record["usageStatusText"]], [["sk-ant-oat01-p"], ""], record)

# Nothing saved at all, but a profile that names the account: still answerable.
record, probes, calls = single("", 0, 0, "user-a/org-a")
expect("a home with no saved token borrows its own sibling token", [probes, record["usageStatusText"]], [["sk-ant-oat01-a"], ""], record)

# The same account in another organization is another subscription, so its
# token is not this home's: no probe, and the home still says it is paused.
record, probes, calls = single("lapsed", 1000, live_refresh, "user-a/org-b")
expect("a sibling token for another organization is never borrowed", [probes, record["usageStatusText"]], [[], "Limits paused"], record)

# A saved token the clock calls live but Anthropic refuses is no better than a
# lapsed one: the home's own sibling token answers instead, and with none the
# home reads as signed out, as before.
record, probes, calls = single("revoked", ms_in(3600), live_refresh, "user-b/org-b")
expect("a refused saved token gives way to the home's own sibling token", [probes, record["usageStatusText"]], [["revoked", "sk-ant-oat01-b"], ""], record)
record, probes, calls = single("revoked", ms_in(3600), live_refresh, "user-b/org-a")
expect("a refused saved token with no sibling of its own reads as signed out", [probes, record["usageStatusText"]], [["revoked"], "Sign-in expired"], record)

# A home that does not say who it is signed in as cannot be matched, so no
# sibling is so much as asked.
record, probes, calls = single("lapsed", 1000, 1000, "")
expect("a home with no identity never asks a sibling CLI", [probes, record["usageStatusText"], calls], [[], "Sign-in expired", []], record)

# Every registered account is matched on its own. Two lapsed homes, siblings
# holding only the first one's subscription: the first reads live numbers,
# the second keeps its own status rather than the first's allowance.
work = state_home() / "omarchy" / "agents" / "accounts" / "claude" / "work"
sign_in(claude, "lapsed-main", 1000, 1000, "user-a/org-a", home() / ".claude.json")
sign_in(work, "lapsed-work", 1000, 1000, "user-c/org-c")
registry("claude", [
  {"id": "main", "label": "Main", "home": "", "primary": True},
  {"id": "work", "label": "Work", "home": str(work), "primary": False},
], active="main")
record, probes, calls = collect_with_siblings()
expect("each registered account borrows only its own subscription's token",
       [probes, [[account["id"], account["usageStatusText"], [entry["percent"] for entry in account["limits"]]] for account in record["accounts"]]],
       [["sk-ant-oat01-a"], [["main", "", [0.11]], ["work", "Sign-in expired", []]]], record)

# The siblings are asked once a run, however many accounts need them. Main's
# search runs through omp's accounts to pi; Work's token was checked on the
# way and is reused; Other has no sibling token, and the spent search is not
# run again for it.
other = work.parent / "other"
sign_in(claude, "lapsed-main", 1000, 1000, "user-p/org-p", home() / ".claude.json")
sign_in(work, "lapsed-work", 1000, 1000, "user-b/org-b")
sign_in(other, "lapsed-other", 1000, 1000, "user-c/org-c")
registry("claude", [
  {"id": "main", "label": "Main", "home": "", "primary": True},
  {"id": "work", "label": "Work", "home": str(work), "primary": False},
  {"id": "other", "label": "Other", "home": str(other), "primary": False},
], active="main")
record, probes, calls = collect_with_siblings()
expect("each lapsed account reads with its own sibling token", probes, ["sk-ant-oat01-p", "sk-ant-oat01-b"], record)
expect("every sibling command and profile check runs once a run, however many accounts ask",
       [calls, profile_checks],
       [["omp token anthropic --list", "omp token anthropic --account 1", "omp token anthropic --account 2", "pi auth print-bearer-token --provider anthropic"], 3], record)

# A sibling that hangs costs the run no more than the search's allowance, and
# nothing is asked once it is spent.
os.environ["SIBLING_STALL"] = "1"
started = time.monotonic()
record, probes, calls = collect_with_siblings(search_seconds=1)
elapsed = time.monotonic() - started
del os.environ["SIBLING_STALL"]
check("a hung sibling costs the run only the search's allowance", elapsed < 5, f"took {elapsed:.1f}s")
expect("nothing is asked once the search's allowance is spent",
       [probes, calls, [account["usageStatusText"] for account in record["accounts"]]],
       [[], ["omp token anthropic --list", "omp token anthropic --account 1"], ["Sign-in expired"] * 3], record)
PY

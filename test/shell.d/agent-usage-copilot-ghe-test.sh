#!/bin/bash

# The Copilot collector asks the GitHub host the Copilot CLI signed in to
# (#22705): a GitHub Enterprise Cloud data-residency sign-in is served at
# api.<name>.ghe.com and gh keeps that host's token there, so gh's personal
# github.com login must not answer the quota probe.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

GHE_HOST = "acme.ghe.com"
RESET = "2030-01-01T00:00:00Z"

def quota_answer(request):
  if "ghe.com" in request.full_url:
    return {"copilot_plan": "enterprise", "quota_reset_date_utc": RESET,
            "quota_snapshots": {"premium_interactions": {"entitlement": 300, "remaining": 100}}}
  return {"copilot_plan": "individual", "quota_reset_date_utc": RESET,
          "quota_snapshots": {"premium_interactions": {"entitlement": 300, "remaining": 250}}}

def machine(cli_host=None):
  sandbox()
  copilot_home = home() / ".copilot"
  copilot_home.mkdir(parents=True, exist_ok=True)
  if cli_host is not None:
    (copilot_home / "config.json").write_text(
      "// Copilot CLI configuration\n" + json.dumps({"lastLoggedInUser": {"host": cli_host}}) + "\n")
  gh_config = home() / ".config" / "gh"
  gh_config.mkdir(parents=True, exist_ok=True)
  (gh_config / "hosts.yml").write_text(
    "github.com:\n    user: gh-user\n    oauth_token: gh-oauth\n"
    f"{GHE_HOST}:\n    user: ghe-user\n    oauth_token: ghe-oauth\n")
  gh_stub = home() / "bin" / "gh"
  gh_stub.parent.mkdir(parents=True, exist_ok=True)
  gh_stub.write_text(
    '#!/bin/bash\n'
    'printf \'gh %s\\n\' "$*" >> "$HOME/gh-calls.log"\n'
    'if [[ $4 == "acme.ghe.com" ]]; then stored=ghe-token; else stored=gh-token; fi\n'
    'printf \'%s\\n\' "${GH_TOKEN:-${GITHUB_TOKEN:-$stored}}"\n')
  gh_stub.chmod(0o755)
  os.environ["PATH"] = str(gh_stub.parent)
  return copilot_home

def copilot(routes):
  with FakeHttp(routes) as http:
    return collect("copilot", "--force"), http

# A GHE.com sign-in: the quota is asked at api.<name>.ghe.com with that
# host's token, and the line names the enterprise plan and login.
cli_home = machine(f"https://{GHE_HOST}")
record, http = copilot({"copilot_internal/user": quota_answer})
expect("a GHE.com sign-in reads that host's plan and account",
       (record["tierLabel"], record.get("accountName")), ("Enterprise", "ghe-user"), record)
expect("the quota is asked at api.acme.ghe.com with the enterprise token",
       [(r["url"], r["headers"].get("authorization")) for r in http.requests if "copilot_internal" in r["url"]],
       [(f"https://api.{GHE_HOST}/copilot_internal/user", "Bearer ghe-token")], http.requests)
expect("gh is asked for the enterprise host's token",
       "--hostname acme.ghe.com" in (home() / "gh-calls.log").read_text(), True, home())

# A still-exported personal token must not follow Copilot to the enterprise.
cli_home = machine("github.com")
os.environ["GH_TOKEN"] = "fixture-token"
with FakeHttp({"copilot_internal/user": quota_answer}) as http:
  record = collect("copilot")
  expect("the exported token first caches the personal plan",
         record["tierLabel"], "Pro", record)
  (cli_home / "config.json").write_text(json.dumps({"lastLoggedInUser": {"host": GHE_HOST}}))
  http.mode = 401
  record = collect("copilot")
  expect("switching hosts probes with the stored enterprise credential",
         [(r["url"], r["headers"].get("authorization")) for r in http.requests],
         [("https://api.github.com/copilot_internal/user", "Bearer fixture-token"),
          (f"https://api.{GHE_HOST}/copilot_internal/user", "Bearer ghe-token")], http.requests)
  expect("a refused enterprise probe never shows the personal quota",
         (record["limits"], record["usageStatusText"]), ([], "Sign-in expired"), record)
  check("a refused enterprise probe names the host to sign into",
        f"gh auth login --hostname {GHE_HOST}" in record["authHelpText"], record)
  http.mode = "up"
  record = collect("copilot")
  expect("the enterprise host can populate its own quota",
         record["tierLabel"], "Enterprise", record)
  (cli_home / "config.json").write_text(json.dumps({"lastLoggedInUser": {"host": "github.com"}}))
  calls = http.count
  record = collect("copilot")
  expect("switching back immediately reuses only the personal quota",
         (record["tierLabel"], http.count), ("Pro", calls), record)

# Old token-only snapshots are safe to import on github.com only.
cli_home = machine(GHE_HOST)
os.environ["GH_TOKEN"] = "fixture-token"
mod = load_collector("copilot")
legacy = mod.cache_root() / ("copilot-quota-" + mod.hashlib.sha256(b"fixture-token").hexdigest()[:16] + ".json")
legacy.parent.mkdir(parents=True, exist_ok=True)
legacy.write_text(json.dumps({"available": True, "entitlement": 300, "used": 50,
                              "resetsAt": RESET, "planLabel": "Pro"}))
with FakeHttp(mode=401):
  record = collect("copilot")
  expect("enterprise does not adopt or consume a legacy personal snapshot",
         (record["limits"], legacy.exists()), ([], True), record)
  (cli_home / "config.json").write_text(json.dumps({"lastLoggedInUser": {"host": "github.com"}}))
  record = collect("copilot")
  expect("github.com can still adopt its legacy quota when the request fails",
         (record["tierLabel"], record["limitsStale"], legacy.exists()), ("Pro", True, False), record)

# A host that is not GHE.com keeps the stock github.com behavior.
machine("https://github.example.com")
record, http = copilot({"copilot_internal/user": quota_answer})
expect("a non-GHE.com CLI host still answers from github.com",
       (record["tierLabel"], record.get("accountName")), ("Pro", "gh-user"), record)
expect("the non-GHE.com probe goes to api.github.com with the github.com token",
       [(r["url"], r["headers"].get("authorization")) for r in http.requests if "copilot_internal" in r["url"]],
       [("https://api.github.com/copilot_internal/user", "Bearer gh-token")], http.requests)

# No Copilot CLI config at all: unchanged github.com behavior.
machine(None)
record, http = copilot({"copilot_internal/user": quota_answer})
expect("no CLI config keeps the github.com plan and account",
       (record["tierLabel"], record.get("accountName")), ("Pro", "gh-user"), record)

# The host parser itself: case, scheme, trailing slash, and garbage.
mod = load_collector("copilot")
broken = home() / ".copilot"
(broken / "config.json").write_text("{ not json")
expect("an unreadable config falls back to github.com",
       mod.copilot_cli_host(broken), "github.com", broken)
(broken / "config.json").write_text("// note\n{\"lastLoggedInUser\": {\"host\": \"HTTPS://Acme.Ghe.Com/\"}}\n")
expect("the GHE host is matched case-insensitively across scheme and slash",
       mod.copilot_cli_host(broken), GHE_HOST, broken)
PY

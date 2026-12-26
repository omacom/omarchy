#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agents-core.sh"
require_command python3
require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/omarchy-agent-usage-update" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_REFRESH"
SH
chmod +x "$test_tmp/bin"/*
export OMARCHY_PATH="$ROOT"
export OMARCHY_TEST_ROOT="$test_tmp"
export OMARCHY_TEST_REFRESH="$test_tmp/refresh"
export PATH="$test_tmp/bin:$ROOT/cmd/omarchy-agents/build:$ROOT/bin:$PATH"
unset CLAUDE_CONFIG_DIR CODEX_HOME GROK_HOME

python3 - <<'PY'
import base64, copy, json, os, shlex, subprocess, sys
from pathlib import Path

root = Path(os.environ["OMARCHY_TEST_ROOT"])
state_cmd = str(Path(os.environ["OMARCHY_PATH"]) / "bin/omarchy-agent-account-state")
transfer_cmd = str(Path(os.environ["OMARCHY_PATH"]) / "bin/omarchy-agent-account-transfer")


def run_cli(cmd, *args, input_text=None, check=True, env=None):
  result = subprocess.run([cmd, *args], input=input_text, text=True, capture_output=True, env=env)
  if check and result.returncode != 0:
    raise AssertionError(f"{cmd} {args} failed ({result.returncode}): {result.stderr}\n{result.stdout}")
  return result


def write_json(path, data):
  path = Path(path)
  path.parent.mkdir(parents=True, exist_ok=True)
  path.write_text(json.dumps(data))


def read_json(path):
  path = Path(path)
  if not path.is_file():
    return None
  return json.loads(path.read_text())


def machine(name):
  os.environ["HOME"] = str(root / name)
  os.environ["XDG_STATE_HOME"] = str(root / name / "state")
  Path.home().mkdir(exist_ok=True)


def accounts_root():
  return Path(os.environ["XDG_STATE_HOME"]) / "omarchy" / "agents" / "accounts"


def registry_path(provider):
  return accounts_root() / f"{provider}.json"


def launch_modes_path():
  return Path(os.environ["XDG_STATE_HOME"]) / "omarchy" / "agents" / "launch-modes.json"


def load_registry(provider):
  data = read_json(registry_path(provider))
  if data is not None:
    return data
  return json.loads(run_cli(state_cmd, "registry", provider).stdout)


def claude(home, uuid, token):
  home = Path(home)
  home.mkdir(parents=True, exist_ok=True)
  account_file = Path.home() / ".claude.json" if home == Path.home() / ".claude" else home / ".claude.json"
  existing = read_json(account_file) or {}
  existing["oauthAccount"] = {"accountUuid": uuid, "emailAddress": uuid + "@example.com"}
  write_json(account_file, existing)
  write_json(home / ".credentials.json", {"claudeAiOauth": {"accessToken": token, "refreshToken": "fake-refresh", "subscriptionType": "max"}})


def extract_receiver_bootstrap():
  cmd = run_cli(transfer_cmd, "receiver-command").stdout.strip()
  outer = shlex.split(cmd)
  prefix = ". /etc/profile.d/omarchy.sh 2>/dev/null; exec "
  inner = shlex.split(outer[5][len(prefix):])
  assert inner[:3] == ["/usr/bin/python3", "-I", "-c"]
  return inner[3]


receiver_bootstrap = extract_receiver_bootstrap()

# Invalid and oversized bundles fail before executing code or writing logins.
for raw, message in [(b'{"token":"fake-do-not-echo"', "invalid receiver bundle"), (b"x" * (9 * 1024 * 1024 + 1), "receiver bundle is too large")]:
  result = subprocess.run(["/usr/bin/python3", "-I", "-c", receiver_bootstrap], input=raw, capture_output=True)
  assert result.returncode != 0 and message.encode() in result.stderr
  assert b"fake-do-not-echo" not in result.stdout + result.stderr

machine("source")
claude(Path.home() / ".claude", "personal", "fake-personal")
config = read_json(Path.home() / ".claude.json")
config["mcpServers"] = {"private-source": "SOURCE_SETTINGS_SENTINEL"}
write_json(Path.home() / ".claude.json", config)
for label in ["Work", "Third"]:
  pending = Path(run_cli(state_cmd, "begin", "claude", label).stdout.strip())
  claude(pending, label.lower(), "fake-" + label.lower())
  run_cli(state_cmd, "register", "claude", label, str(pending))
run_cli(state_cmd, "use", "claude", "third")
run_cli(state_cmd, "threshold", "claude", "90")
src_reg = read_json(registry_path("claude"))
src_reg["accounts"][0]["label"] = "Personal"
write_json(registry_path("claude"), src_reg)

codex = Path.home() / ".codex"
claims = base64.urlsafe_b64encode(json.dumps({"email": "codex@example.com"}).encode()).decode().rstrip("=")
write_json(codex / "auth.json", {"tokens": {"account_id": "codex-main", "access_token": "fake-codex", "id_token": "h." + claims + ".s"}})
grok = Path.home() / ".grok"
write_json(grok / "auth.json", {"issuer": {"user_id": "grok-main", "email": "grok@example.com", "access_token": "fake-grok"}})
write_json(grok / "settings_cache.json", {"payload": json.dumps({"settings": {"subscription_tier_display": "SuperGrok"}})})

encoded = run_cli(transfer_cmd, "export", "claude", "codex", "grok").stdout.strip()
payload = json.loads(encoded)
assert str(Path.home()) not in encoded, "source paths must not be exported"
assert "SOURCE_SETTINGS_SENTINEL" not in encoded, "only account metadata is exported"
assert set(payload["providers"]) == {"claude", "codex", "grok"}
(root / "payload.json").write_text(encoded)


def import_stream(stream_obj, replace=False, check=True):
  args = ["import"] + (["--replace"] if replace else [])
  return run_cli(transfer_cmd, *args, input_text=json.dumps(stream_obj), check=check)


def claude_stream(prov_data):
  return {"version": 1, "namePolicy": "source", "providers": {"claude": prov_data}}


machine("destination")
write_json(Path.home() / ".claude.json", {"mcpServers": {"local": "destination-settings"}, "projects": {"local": {"trusted": True}}})
res = import_stream(payload)
assert "fake-" not in res.stdout + res.stderr, "status must not expose tokens"
registry = load_registry("claude")
assert [a["label"] for a in registry["accounts"]] == ["Personal", "Work", "Third"]
assert registry["active"] == "third" and registry["threshold"] == 90
assert read_json(Path.home() / ".claude.json")["mcpServers"] == {"local": "destination-settings"}
for account in registry["accounts"]:
  home = Path(account["home"]) if account.get("home") else Path.home() / ".claude"
  assert str(home).startswith(str(Path.home()))
  if not account["primary"]:
    assert (home / "projects").resolve() == (Path.home() / ".claude/projects").resolve()
    assert read_json(home / ".claude.json")["mcpServers"] == {"local": "destination-settings"}
assert (Path.home() / ".claude/.credentials.json").stat().st_mode & 0o777 == 0o600
assert read_json(Path.home() / ".codex/auth.json")["tokens"]["account_id"] == "codex-main"
assert json.loads(run_cli(state_cmd, "list", "grok").stdout)[0]["accounts"][0]["plan"] == "SuperGrok"


def main_login():
  reg = load_registry("claude")
  seated = reg.get("seated") or reg.get("active")
  if seated == "main":
    return Path.home() / ".claude" / ".credentials.json"
  return accounts_root() / "claude" / ".primary" / ".credentials.json"


# Default copy is idempotent and never replaces an existing token.
write_json(main_login(), {"claudeAiOauth": {"accessToken": "destination-token", "refreshToken": "fake-refresh", "subscriptionType": "max"}})
import_stream(claude_stream(payload["providers"]["claude"]))
assert read_json(main_login())["claudeAiOauth"]["accessToken"] == "destination-token"
assert len(load_registry("claude")["accounts"]) == 3

# Copy names and ids exactly, even when destination names have been swapped.
run_cli(state_cmd, "rename", "claude", "main", "Holding")
run_cli(state_cmd, "rename", "claude", "work", "Personal")
run_cli(state_cmd, "rename", "claude", "holding", "Work")
run_cli(state_cmd, "use", "claude", "personal")
swapped = {a["id"]: a["accountId"] for a in load_registry("claude")["accounts"]}
write_json(launch_modes_path(), {"claude/personal": "cli", "claude/work": "gui", "codex/main": "cli"})
import_stream(claude_stream(payload["providers"]["claude"]))
now = {a["accountId"]: a["id"] for a in load_registry("claude")["accounts"]}
assert read_json(launch_modes_path()) == {
  "claude/" + now[swapped["personal"]]: "cli", "claude/" + now[swapped["work"]]: "gui", "codex/main": "cli"
}, "launch modes follow their accounts when a copy swaps their ids"
registry = load_registry("claude")
assert [(a["id"], a["label"]) for a in registry["accounts"]] == [("main", "Personal"), ("work", "Work"), ("third", "Third")]
assert registry["active"] == "work", "renaming preserves the selected identity"
assert read_json(main_login())["claudeAiOauth"]["accessToken"] == "destination-token"

# Explicit replacement updates credentials cleanly (disk-full rollback is
# verified by Go unit tests below).
import_stream(claude_stream(payload["providers"]["claude"]), replace=True)
assert read_json(main_login())["claudeAiOauth"]["accessToken"] == "fake-personal"

# Detect a native CLI using the primary home without a config-dir variable.
code = 'import ctypes,time; ctypes.CDLL(None).prctl(15,b"claude",0,0,0); print("ready",flush=True); time.sleep(30)'
child = subprocess.Popen([sys.executable, "-c", code], stdout=subprocess.PIPE, text=True)
try:
  assert child.stdout.readline().strip() == "ready"
  res = import_stream(claude_stream(payload["providers"]["claude"]), replace=True, check=False)
  assert res.returncode != 0 and "running" in res.stderr, res.stderr
finally:
  child.terminate()
  child.wait()

# A copied account taking a local one's name doesn't take its launch mode.
machine("launch-mode-name-clash")
claude(Path.home() / ".claude", "local-main", "local-main-token")
clash = Path(run_cli(state_cmd, "begin", "claude", "Work").stdout.strip())
claude(clash, "local-work", "local-work-token")
run_cli(state_cmd, "register", "claude", "Work", str(clash))
write_json(launch_modes_path(), {"claude/work": "cli"})
import_stream(claude_stream(payload["providers"]["claude"]))
ids = {a["accountId"]: a["id"] for a in load_registry("claude")["accounts"]}
assert ids["work"] == "work" and ids["local-work"] != "work"
assert read_json(launch_modes_path()) == {"claude/" + ids["local-work"]: "cli"}, "a local account keeps its launch mode when a copy takes its id"

# A default Main with a different identity must free the source's main id.
machine("default-existing")
claude(Path.home() / ".claude", "local", "local-token")
import_stream(claude_stream(payload["providers"]["claude"]))
registry = load_registry("claude")
assert len({a["id"] for a in registry["accounts"]}) == len(registry["accounts"])
by_id = {a["id"]: a for a in registry["accounts"]}
assert by_id["main"]["accountId"] == "personal"
assert by_id[registry["active"]]["accountId"] == "local"
assert registry["active"] == "main-2"

# Numeric suffixes needed by source ids are reserved during collision renaming.
machine("suffix-existing")
claude(Path.home() / ".claude", "local", "local-token")
run_cli(state_cmd, "rename", "claude", "main", "Work")
registry = read_json(registry_path("claude"))
local_desktop = accounts_root() / "claude" / ".desktop" / "work"
registry["accounts"][0]["desktop"] = str(local_desktop)
write_json(registry_path("claude"), registry)
suffix_payload = copy.deepcopy(payload["providers"]["claude"])
suffix_payload["accounts"][2]["id"] = "work-2"
suffix_payload["active"] = "work-2"
import_stream(claude_stream(suffix_payload))
registry = load_registry("claude")
by_id = {a["id"]: a for a in registry["accounts"]}
assert len(by_id) == len(registry["accounts"])
assert by_id["work-2"]["accountId"] == "third", registry
assert by_id[registry["active"]]["accountId"] == "local", registry
assert registry["active"] == "work-2-2", registry
active_desk = json.loads(run_cli(state_cmd, "desktop", "claude", registry["active"]).stdout)["desktopDir"]
work_desk = json.loads(run_cli(state_cmd, "desktop", "claude", "work").stdout)["desktopDir"]
assert Path(active_desk) == local_desktop
assert Path(work_desk) != local_desktop, "a copied name must keep its own desktop profile"

# An unrelated destination primary stays in place; source Main is additional.
machine("existing")
claude(Path.home() / ".claude", "local", "local-token")
run_cli(state_cmd, "rename", "claude", "main", "Personal")
existing_reg = read_json(registry_path("claude"))
existing_reg["accounts"][0]["id"] = "main"
existing_reg["active"] = "main"
existing_reg["seated"] = "main"
write_json(registry_path("claude"), existing_reg)
import_stream(claude_stream(payload["providers"]["claude"]))
registry = load_registry("claude")
assert len(registry["accounts"]) == 4
assert [a["label"] for a in registry["accounts"]][:2] == ["Personal 2", "Personal"]
assert {a["id"]: a for a in registry["accounts"]}["main"]["accountId"] == "personal"
assert registry["active"] == "personal-2"
assert registry["threshold"] == 95

# A missing optional refresh command must not undo a completed import (via fallback receiver).
machine("no-updater")
source_bundle = run_cli(
  transfer_cmd, "bundle", "claude",
  env=dict(os.environ, HOME=str(root / "source"), XDG_STATE_HOME=str(root / "source/state")),
).stdout
no_updater_env = dict(os.environ, PATH="")
result = subprocess.run(["/usr/bin/python3", "-I", "-c", receiver_bootstrap], input=source_bundle, text=True, capture_output=True, env=no_updater_env)
assert result.returncode == 0, result.stderr
assert "usage refresh could not start" in result.stderr
assert len(read_json(registry_path("claude"))["accounts"]) == 3

# Reject invalid preferences, arbitrary paths, and non-account Claude settings before writes.
machine("validate-reject")
bad_pref = copy.deepcopy(payload)
bad_pref["providers"]["claude"]["threshold"] = "bad"
assert import_stream(bad_pref, check=False).returncode != 0
bad_path = copy.deepcopy(payload)
bad_path["providers"]["claude"]["accounts"][0]["files"]["../../bad"] = {}
assert import_stream(bad_path, check=False).returncode != 0
bad_mcp = copy.deepcopy(payload)
bad_mcp["providers"]["claude"]["accounts"][0]["files"][".claude.json"]["mcpServers"] = {}
assert import_stream(bad_mcp, check=False).returncode != 0
PY
pass "account transfer copies all providers, rebuilds homes, preserves settings, and protects existing logins"
run_agents_go_test ./accounts '^TestTransfer(ExportImportValidationAndRollback|RollbackPreservesFailedBackups)$' "account transfer rolls back failed commits under lock"

cat >"$test_tmp/bin/ssh" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_ROOT/ssh-args"
[[ $1 == "-T" && $2 == "--" && $3 == "user@remote" ]] || exit 99
exec env HOME="$OMARCHY_TEST_ROOT/ssh-destination" XDG_STATE_HOME="$OMARCHY_TEST_ROOT/ssh-destination/state" python3 "$OMARCHY_TEST_ROOT/run-receiver.py" "$4"
SH
# Model an old destination with no transfer command or backend on PATH.
# Decode the login-shell command without sourcing the developer's profiles.
cat >"$test_tmp/run-receiver.py" <<'PYRECEIVER'
import os, shlex, subprocess, sys
outer = shlex.split(sys.argv[1])
assert outer[:5] == ["/bin/bash", "--noprofile", "--norc", "-p", "-c"]
prefix = ". /etc/profile.d/omarchy.sh 2>/dev/null; exec "
assert outer[5].startswith(prefix)
inner = shlex.split(outer[5][len(prefix):])
assert inner[:3] == ["/usr/bin/python3", "-I", "-c"]
assert "fake-personal" not in sys.argv[1]
os.environ.pop("OMARCHY_PATH", None)
# Only the preexisting usage updater remains available on the destination.
os.environ["PATH"] = os.environ["OMARCHY_TEST_ROOT"] + "/bin"
os.environ["BASH_ENV"] = os.environ["OMARCHY_TEST_ROOT"] + "/bash-env"
os.chdir(os.environ["HOME"])
# Test actual shell isolation, without loading this machine's system profile.
outer[5] = "exec " + outer[5][len(prefix):]
os.execv(outer[0], outer)
PYRECEIVER
chmod +x "$test_tmp/bin/ssh"
mkdir -p "$test_tmp/ssh-destination"
cat >"$test_tmp/bash-env" <<'SH'
echo "unexpected BASH_ENV" >&2
exit 99
SH
printf 'raise RuntimeError("unexpected home module")\n' >"$test_tmp/ssh-destination/json.py"
# The mock SSH receiver sets BASH_ENV; the sender keeps its normal environment.
HOME="$test_tmp/source" XDG_STATE_HOME="$test_tmp/source/state" omarchy-agent-account-copy user@remote claude >"$test_tmp/copy-output"
[[ $(sed -n '4p' "$test_tmp/ssh-args") == "/bin/bash --noprofile --norc -p -c "* ]] || fail "SSH invokes an isolated receiver shell"
[[ $(jq '.accounts | length' "$test_tmp/ssh-destination/state/omarchy/agents/accounts/claude.json") == 3 ]] || fail "SSH copy imports all three Claude subscriptions"
[[ $(cat "$test_tmp/copy-output") != *fake-* ]] || fail "copy output contains no tokens"
[[ ! -e $test_tmp/ssh-destination/state/omarchy/agents/accounts/codex.json ]] || fail "provider selection excludes other subscriptions"
pass "SSH streams selected accounts to the receiver without exposing tokens"

HOME="$test_tmp/source" XDG_STATE_HOME="$test_tmp/source/state" omarchy-agent-account-copy --replace user@remote claude >"$test_tmp/replace-output"
[[ $(cat "$test_tmp/ssh-args") == *"--replace"* ]] || fail "replacement requires an explicit option"
pass "SSH copy forwards explicit replacement"

rm -f "$test_tmp/ssh-args"
if HOME="$test_tmp/source" XDG_STATE_HOME="$test_tmp/source/state" omarchy-agent-account-copy user@remote unknown >"$test_tmp/bad-output" 2>&1; then
  fail "invalid providers fail before SSH"
fi
[[ ! -e $test_tmp/ssh-args ]] || fail "invalid providers do not start SSH"
pass "invalid providers do not start SSH"

HOME="$test_tmp/source" XDG_STATE_HOME="$test_tmp/source/state" omarchy-agent-account-copy user@remote --replace claude >"$test_tmp/replace-after-output"
[[ $(cat "$test_tmp/ssh-args") == *"--replace"* ]] || fail "replacement can appear after the host"
pass "replacement can appear after the host"

# Prefer an installed destination receiver rather than an older bundled backend.
cat >"$test_tmp/bin/omarchy-agent-account-transfer" <<'SH'
#!/bin/bash
if [[ $1 == "capabilities" ]]; then
  printf '{"streamVersion":1,"sourceNames":true}\n'
  exit 0
fi
printf '%s\n' "$*" >"$OMARCHY_TEST_ROOT/preferred-receiver"
/usr/bin/python3 -c 'import json,sys; assert json.load(sys.stdin)["version"] == 1'
SH
chmod +x "$test_tmp/bin/omarchy-agent-account-transfer"
receiver_cmd=$(HOME="$test_tmp/source" XDG_STATE_HOME="$test_tmp/source/state" "$ROOT/bin/omarchy-agent-account-transfer" receiver-command --replace)
HOME="$test_tmp/source" XDG_STATE_HOME="$test_tmp/source/state" "$ROOT/bin/omarchy-agent-account-transfer" bundle claude |
  python3 -c '
import os, shlex, sys
outer = shlex.split(sys.argv[1])
prefix = ". /etc/profile.d/omarchy.sh 2>/dev/null; exec "
outer[5] = "exec " + outer[5][len(prefix):]
os.execv(outer[0], outer)
' "$receiver_cmd"
[[ $(cat "$test_tmp/preferred-receiver") == "import --replace" ]] || fail "installed receiver is preferred"
pass "installed receiver is preferred"

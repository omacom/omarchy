#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command python3
require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/omarchy-agent-usage-update" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_REFRESH"
SH
cat >"$test_tmp/bin/secret-tool" <<'SH'
#!/bin/bash
cmd=$1
shift
user=""
while (( $# > 1 )); do
  [[ $1 == "username" ]] && user=$2
  shift
done
slot="$HOME/.mock-keyring.${user:-default}"
case $cmd in
lookup) [[ -e $slot ]] && /usr/bin/cat "$slot" ;;
store) /usr/bin/cat >"$slot" ;;
clear) /usr/bin/rm -f "$slot" ;;
esac
SH
chmod +x "$test_tmp/bin"/*
export OMARCHY_PATH="$ROOT"
export OMARCHY_TEST_ROOT="$test_tmp"
export OMARCHY_TEST_REFRESH="$test_tmp/refresh"
export XDG_RUNTIME_DIR="$test_tmp/runtime"
mkdir -p "$XDG_RUNTIME_DIR"
export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
export PATH="$test_tmp/bin:$ROOT/bin:$PATH"
unset CLAUDE_CONFIG_DIR CODEX_HOME GROK_HOME AGY_DIR

python3 - <<'PY'
import base64, contextlib, copy, ctypes, importlib.machinery, importlib.util, io, json, os, subprocess, sys
from pathlib import Path

loader = importlib.machinery.SourceFileLoader("transfer", str(Path(os.environ["OMARCHY_PATH"]) / "bin/omarchy-agent-account-transfer"))
spec = importlib.util.spec_from_loader(loader.name, loader)
transfer = importlib.util.module_from_spec(spec)
loader.exec_module(transfer)
state = transfer.accounts
root = Path(os.environ["OMARCHY_TEST_ROOT"])

def machine(name):
  os.environ["HOME"] = str(root / name)
  os.environ["XDG_STATE_HOME"] = str(root / name / "state")
  Path.home().mkdir(exist_ok=True)

def claude(home, uuid, token):
  home.mkdir(parents=True, exist_ok=True)
  account_file = state.claude_account_file(home)
  existing = state.read_json(account_file) or {}
  existing["oauthAccount"] = {"accountUuid": uuid, "emailAddress": uuid + "@example.com"}
  transfer.write_json(account_file, existing)
  transfer.write_json(home / ".credentials.json", {"claudeAiOauth": {"accessToken": token, "refreshToken": "fake-refresh", "subscriptionType": "max"}})

# Invalid and oversized bundles fail before executing code or writing logins.
for raw, message in [(b'{"token":"fake-do-not-echo"', "invalid receiver bundle"), (b"x" * (transfer.MAX_BUNDLE + 1), "receiver bundle is too large")]:
  result = subprocess.run(["/usr/bin/python3", "-I", "-c", transfer.RECEIVER_BOOTSTRAP], input=raw, capture_output=True)
  assert result.returncode != 0 and message.encode() in result.stderr
  assert b"fake-do-not-echo" not in result.stdout + result.stderr
original_export = transfer.export_accounts
transfer.export_accounts = lambda providers: {"large": "x" * (transfer.MAX_STREAM + 1)}
with contextlib.redirect_stderr(io.StringIO()) as errors:
  assert transfer.main(["bundle", "claude"]) == 1
assert "too large" in errors.getvalue()
transfer.export_accounts = original_export

machine("source")
claude(state.primary_home("claude"), "personal", "fake-personal")
config = state.read_json(Path.home() / ".claude.json")
config["mcpServers"] = {"private-source": "SOURCE_SETTINGS_SENTINEL"}
transfer.write_json(Path.home() / ".claude.json", config)
registry = state.load("claude")
registry["accounts"][0]["label"] = "Personal"
for label in ["Work", "Third"]:
  pending = state.begin("claude")
  claude(pending, label.lower(), "fake-" + label.lower())
  state.register("claude", label, pending)
registry = state.load("claude")
registry["accounts"][0]["label"] = "Personal"
registry.update(active="third", threshold=90)
state.save("claude", registry)
codex = state.primary_home("codex")
claims = base64.urlsafe_b64encode(json.dumps({"email": "codex@example.com"}).encode()).decode().rstrip("=")
transfer.write_json(codex / "auth.json", {"tokens": {"account_id": "codex-main", "access_token": "fake-codex", "id_token": "h." + claims + ".s"}})
def agy_blob(sub, email, token):
  claims = base64.urlsafe_b64encode(json.dumps({"sub": sub, "email": email}).encode()).decode().rstrip("=")
  data = {"auth_method": "consumer", "user_tier": "Google AI Pro", "id_token": f"h.{claims}.s", "token": {"access_token": token, "refresh_token": f"rt-{sub}", "expiry": 1900000000}}
  return {"raw": json.dumps(data), "data": data}

grok = state.primary_home("grok")
transfer.write_json(grok / "auth.json", {"issuer": {"user_id": "grok-main", "email": "grok@example.com", "access_token": "fake-grok"}})
transfer.write_json(grok / "settings_cache.json", {"payload": json.dumps({"settings": {"subscription_tier_display": "SuperGrok"}})})
state.LOGIN_ADAPTERS["agy"].write(state.primary_home("agy"), agy_blob("agy-main", "agy-main@example.com", "fake-agy-main"))
agy_pending = state.begin("agy")
state.LOGIN_ADAPTERS["agy"].write(agy_pending, agy_blob("agy-work", "agy-work@example.com", "fake-agy-work"))
state.register("agy", "Work", agy_pending)
state.use("agy", "work")
payload = transfer.export_accounts(["claude", "codex", "grok", "agy"])
transfer.validate(payload)
encoded = json.dumps(payload)
assert str(Path.home()) not in encoded, "source paths must not be exported"
assert "SOURCE_SETTINGS_SENTINEL" not in encoded, "only account metadata is exported"
assert set(payload["providers"]) == {"claude", "codex", "grok", "agy"}
(root / "payload.json").write_text(encoded)

machine("destination")
transfer.write_json(Path.home() / ".claude.json", {"mcpServers": {"local": "destination-settings"}, "projects": {"local": {"trusted": True}}})
for provider, incoming in payload["providers"].items():
  results = transfer.import_provider(provider, incoming, False)
  assert all("fake-" not in line for line in results), "status must not expose tokens"
registry = state.load("claude")
assert [a["label"] for a in registry["accounts"]] == ["Personal", "Work", "Third"]
assert registry["active"] == "third" and registry["threshold"] == 90
assert state.read_json(Path.home() / ".claude.json")["mcpServers"] == {"local": "destination-settings"}
for account in registry["accounts"]:
  home = state.account_home("claude", account)
  assert str(home).startswith(str(Path.home()))
  assert (home / ".credentials.json").stat().st_mode & 0o777 == 0o600
  if not account["primary"]:
    assert (home / "projects").resolve() == (Path.home() / ".claude/projects").resolve()
    assert state.read_json(home / ".claude.json")["mcpServers"] == {"local": "destination-settings"}
assert state.identity("codex", state.primary_home("codex"))["accountId"] == "codex-main"
assert state.identity("grok", state.primary_home("grok"))["plan"] == "SuperGrok"
agy_reg = state.load("agy")
assert [(a["id"], a["email"]) for a in agy_reg["accounts"]] == [("main", "agy-main@example.com"), ("work", "agy-work@example.com")]
assert agy_reg["active"] == "work" and agy_reg["seated"] == "work"
assert "fake-agy-work" in (Path.home() / ".mock-keyring.antigravity-unified").read_text()
assert "fake-agy-work" in (Path.home() / ".mock-keyring.antigravity").read_text()
assert "fake-agy-main" in (state.accounts_root() / "agy" / ".primary" / "antigravity-oauth-token").read_text()
# Failed commit on agy --replace restores the destination keyring and token file
# while still holding the provider lock.
state.LOGIN_ADAPTERS["agy"].write(state.primary_home("agy"), agy_blob("agy-work", "agy-work@example.com", "dest-agy-token"))
orig_save = state.save
orig_write = state.LOGIN_ADAPTERS["agy"].write
rollback_lock_held = []
def fail_on_save(p, r):
  raise OSError("disk full")
def spy_write(home, blob):
  if home.resolve() == state.primary_home("agy").resolve() and "dest-agy-token" in blob["raw"]:
    import fcntl
    with open(state.accounts_root() / ".agy.lock", "a") as probe:
      try:
        fcntl.flock(probe, fcntl.LOCK_EX | fcntl.LOCK_NB)
        rollback_lock_held.append(False)
        fcntl.flock(probe, fcntl.LOCK_UN)
      except BlockingIOError:
        rollback_lock_held.append(True)
  return orig_write(home, blob)
state.save = fail_on_save
state.LOGIN_ADAPTERS["agy"].write = spy_write
try:
  transfer.import_provider("agy", payload["providers"]["agy"], True)
except OSError:
  pass
else:
  raise AssertionError("expected agy registry commit failure")
state.save = orig_save
state.LOGIN_ADAPTERS["agy"].write = orig_write
assert rollback_lock_held == [True], f"rollback must run under provider lock: {rollback_lock_held}"
assert "dest-agy-token" in (Path.home() / ".mock-keyring.antigravity-unified").read_text()
assert "dest-agy-token" in (state.primary_home("agy") / "antigravity-oauth-token").read_text()

# A mid-write failure on agy live slot still triggers rollback because live_written
# is set before writing.
def fail_mid_write(home, blob):
  if home.resolve() == state.primary_home("agy").resolve() and "fake-agy-work" in blob["raw"]:
    (Path.home() / ".mock-keyring.antigravity-unified").write_text(blob["raw"])
    raise state.AccountError("simulated partial keyring write")
  return orig_write(home, blob)
state.LOGIN_ADAPTERS["agy"].write = fail_mid_write
try:
  transfer.import_provider("agy", payload["providers"]["agy"], True)
except state.AccountError as err:
  assert "simulated partial keyring write" in str(err)
else:
  raise AssertionError("expected partial agy write failure")
state.LOGIN_ADAPTERS["agy"].write = orig_write
assert "dest-agy-token" in (Path.home() / ".mock-keyring.antigravity-unified").read_text()
assert "dest-agy-token" in (state.primary_home("agy") / "antigravity-oauth-token").read_text()

# A running agy process on the receiver blocks importing into a fresh destination
# (before seating) and leaves the live slot untouched.
machine("running-agy-dest")
agy_proc_code = 'import ctypes,time; ctypes.CDLL(None).prctl(15,b"agy",0,0,0); print("ready",flush=True); time.sleep(30)'
child = subprocess.Popen([sys.executable, "-c", agy_proc_code], stdout=subprocess.PIPE, text=True)
try:
  assert child.stdout.readline().strip() == "ready"
  try:
    transfer.import_provider("agy", payload["providers"]["agy"], False)
  except state.AccountError as error:
    assert "running" in str(error).lower(), str(error)
  else:
    raise AssertionError("must refuse to import agy while agy is running on receiver")
  assert not (Path.home() / ".mock-keyring.antigravity-unified").exists()
finally:
  child.terminate()
  child.wait()

# If the final registry save fails after accounts.seat() writes agy.json on an
# empty destination, rollback removes (or restores) the registry file cleanly.
machine("agy-seat-fail-empty")
save_calls = []
def fail_after_seat(p, r):
  save_calls.append(p)
  if len(save_calls) == 1:
    return orig_save(p, r)
  raise OSError("disk full")
state.save = fail_after_seat
try:
  transfer.import_provider("agy", payload["providers"]["agy"], False)
except OSError:
  pass
else:
  raise AssertionError("expected final agy registry commit failure after seat")
finally:
  state.save = orig_save
assert len(save_calls) == 2, f"expected seat save then final save: {save_calls}"
assert not state.registry_path("agy").exists(), "registry written by seat must be unlinked on rollback"
assert not (state.accounts_root() / "agy" / "work").exists()
assert not (state.accounts_root() / "agy" / ".primary").exists()
assert not (Path.home() / ".mock-keyring.antigravity-unified").exists()
assert not (state.primary_home("agy") / "antigravity-oauth-token").exists()

machine("agy-seat-fail-existing")
state.save("agy", state.load("agy"))
prior_registry = state.registry_path("agy").read_bytes()
save_calls = []
state.save = fail_after_seat
try:
  transfer.import_provider("agy", payload["providers"]["agy"], False)
except OSError:
  pass
else:
  raise AssertionError("expected final agy registry commit failure after seat with prior registry")
finally:
  state.save = orig_save
assert len(save_calls) == 2, f"expected seat save then final save: {save_calls}"
assert state.registry_path("agy").read_bytes() == prior_registry
assert (state.registry_path("agy").stat().st_mode & 0o777) == 0o600
assert not (state.accounts_root() / "agy" / "work").exists()
assert not (state.accounts_root() / "agy" / ".primary").exists()
machine("destination")

# Default copy is idempotent and never replaces an existing token.
claude(state.primary_home("claude"), "personal", "destination-token")
transfer.import_provider("claude", payload["providers"]["claude"], False)
assert state.read_json(state.primary_home("claude") / ".credentials.json")["claudeAiOauth"]["accessToken"] == "destination-token"
assert len(state.load("claude")["accounts"]) == 3

# Copy names and ids exactly, even when destination names have been swapped.
# Using an account moves its login into ~/.claude, so Main's is found where
# it is now.
def main_login():
  registry = state.load("claude")
  return state.login_home("claude", registry, next(a for a in registry["accounts"] if a["primary"])) / ".credentials.json"
state.rename("claude", "main", "Holding")
state.rename("claude", "work", "Personal")
state.rename("claude", "holding", "Work")
state.use("claude", "personal")
transfer.import_provider("claude", payload["providers"]["claude"], False)
registry = state.load("claude")
assert [(a["id"], a["label"]) for a in registry["accounts"]] == [("main", "Personal"), ("work", "Work"), ("third", "Third")]
assert registry["active"] == "work", "renaming preserves the selected identity"
assert state.read_json(main_login())["claudeAiOauth"]["accessToken"] == "destination-token"

# Explicit replacement rolls back credentials and new homes if commit fails.
original_save = state.save
def failed_save(provider, registry):
  raise OSError("disk full")
state.save = failed_save
try:
  transfer.import_provider("claude", payload["providers"]["claude"], True)
except OSError:
  pass
else:
  raise AssertionError("expected registry commit failure")
state.save = original_save
assert state.read_json(main_login())["claudeAiOauth"]["accessToken"] == "destination-token"
assert not list(Path.home().rglob(".account-copy-backup-*"))
transfer.import_provider("claude", payload["providers"]["claude"], True)
assert state.read_json(main_login())["claudeAiOauth"]["accessToken"] == "fake-personal"

# Detect a native CLI using the primary home without a config-dir variable.
code = 'import ctypes,time; ctypes.CDLL(None).prctl(15,b"claude",0,0,0); print("ready",flush=True); time.sleep(30)'
child = subprocess.Popen([sys.executable, "-c", code], stdout=subprocess.PIPE, text=True)
try:
  assert child.stdout.readline().strip() == "ready"
  try:
    transfer.import_provider("claude", payload["providers"]["claude"], True)
  except state.AccountError as error:
    assert "running" in str(error)
  else:
    raise AssertionError("must refuse to replace a running primary login")
finally:
  child.terminate()
  child.wait()

# A pinned primary session is detected even with an unrelated process name.
child_env = dict(os.environ, OMARCHY_AGENT_CLAUDE_HOME="")
child = subprocess.Popen([sys.executable, "-c", 'import time; print("ready",flush=True); time.sleep(30)'], env=child_env, stdout=subprocess.PIPE, text=True)
try:
  assert child.stdout.readline().strip() == "ready"
  assert transfer.home_in_use("claude", state.primary_home("claude"))
finally:
  child.terminate()
  child.wait()

# Native release names and interpreter-hosted CLIs are also recognized.
child_env = dict(os.environ)
for key in ["OMARCHY_AGENT_CLAUDE_HOME", "OMARCHY_AGENT_CODEX_HOME", "CLAUDE_CONFIG_DIR", "CODEX_HOME"]:
  child_env.pop(key, None)
release = root / "codex-x86_64-release"
release.symlink_to(sys.executable)
child = subprocess.Popen([str(release), "-c", 'import time; print("ready",flush=True); time.sleep(30)'], env=child_env, stdout=subprocess.PIPE, text=True)
try:
  assert child.stdout.readline().strip() == "ready"
  assert transfer.home_in_use("codex", state.primary_home("codex"))
finally:
  child.terminate()
  child.wait()
script = root / "claude" / "cli.py"
script.parent.mkdir()
script.write_text('import time; print("ready",flush=True); time.sleep(30)')
for name, expected in [("node", True), ("nvim", False)]:
  executable = root / name
  executable.symlink_to(sys.executable)
  child = subprocess.Popen([str(executable), str(script)], env=child_env, stdout=subprocess.PIPE, text=True)
  try:
    assert child.stdout.readline().strip() == "ready"
    assert transfer.home_in_use("claude", state.primary_home("claude")) == expected
  finally:
    child.terminate()
    child.wait()

# agy live-session detection in transfer ignores AGY_DIR and unrelated agy/ scripts.
agy_watch = root / "agy" / "watch.py"
agy_watch.parent.mkdir()
agy_watch.write_text('import time; print("ready",flush=True); time.sleep(30)')
child = subprocess.Popen([sys.executable, str(agy_watch)], env=child_env, stdout=subprocess.PIPE, text=True)
try:
  assert child.stdout.readline().strip() == "ready"
  assert not transfer.home_in_use("agy", state.primary_home("agy"))
finally:
  child.terminate()
  child.wait()
agy_other_dir_env = dict(child_env, AGY_DIR=str(root / "ignored-agy-dir"))
child = subprocess.Popen([sys.executable, "-c", agy_proc_code], env=agy_other_dir_env, stdout=subprocess.PIPE, text=True)
try:
  assert child.stdout.readline().strip() == "ready"
  assert transfer.home_in_use("agy", state.primary_home("agy"))
finally:
  child.terminate()
  child.wait()

# Abrupt receiver death after copying files is recovered on the next refresh.
machine("interrupted")
transfer.write_json(Path.home() / ".claude.json", {"mcpServers": {"local": "interrupted-settings"}})
code = """
import importlib.machinery, importlib.util, json, os, sys
from pathlib import Path
loader = importlib.machinery.SourceFileLoader("transfer", str(Path(os.environ["OMARCHY_PATH"]) / "bin/omarchy-agent-account-transfer"))
spec = importlib.util.spec_from_loader(loader.name, loader)
transfer = importlib.util.module_from_spec(spec)
loader.exec_module(transfer)
def crash(provider, registry):
  os._exit(78)
transfer.accounts.save = crash
transfer.import_provider("claude", json.load(sys.stdin), False)
"""
result = subprocess.run([sys.executable, "-c", code], input=json.dumps(payload["providers"]["claude"]), text=True)
assert result.returncode == 78
state.refresh("claude")
assert len(state.load("claude")["accounts"]) == 3
assert {a["accountId"] for a in state.load("claude")["accounts"]} == {"personal", "work", "third"}
assert not list(Path.home().rglob(state.LOGIN_RECEIPT))
for account in state.load("claude")["accounts"]:
  if not account["primary"]:
    home = state.account_home("claude", account)
    assert (home / "projects").is_symlink()
    assert state.read_json(home / ".claude.json")["mcpServers"] == {"local": "interrupted-settings"}

# A killed replacement leaves private backups; the next import removes them.
machine("destination")
claude(state.primary_home("claude"), "personal", "before-crash")
replace_code = code.replace('False)', 'True)')
result = subprocess.run([sys.executable, "-c", replace_code], input=json.dumps(payload["providers"]["claude"]), text=True)
assert result.returncode == 78
folders = list(Path.home().rglob(".account-copy-backup-*"))
assert folders and all(p.is_dir() and p.stat().st_mode & 0o777 == 0o700 for p in folders)
transfer.import_provider("claude", payload["providers"]["claude"], False)
assert not list(Path.home().rglob(".account-copy-backup-*"))
assert state.read_json(main_login())["claudeAiOauth"]["accessToken"] == "fake-personal"

# A default Main with a different identity must free the source's main id.
machine("default-existing")
claude(state.primary_home("claude"), "local", "local-token")
transfer.import_provider("claude", payload["providers"]["claude"], False)
registry = state.load("claude")
assert len({a["id"] for a in registry["accounts"]}) == len(registry["accounts"])
assert state.find(registry, "main")["accountId"] == "personal"
assert state.active(registry)["accountId"] == "local"
assert registry["active"] == "main-2"
assert state.identity("claude", state.primary_home("claude"))["accountId"] == "local"

# Numeric suffixes needed by source ids are reserved during collision renaming.
machine("suffix-existing")
claude(state.primary_home("claude"), "local", "local-token")
registry = state.load("claude")
registry["accounts"][0].update(id="work", label="Work")
registry["active"] = "work"
state.save("claude", registry)
suffix_payload = copy.deepcopy(payload["providers"]["claude"])
suffix_payload["accounts"][2]["id"] = "work-2"
transfer.import_provider("claude", suffix_payload, False)
registry = state.load("claude")
assert len({a["id"] for a in registry["accounts"]}) == len(registry["accounts"])
assert state.find(registry, "work-2")["accountId"] == "third"
assert state.active(registry)["accountId"] == "local"
assert registry["active"] == "work-2-2"

# An unrelated destination primary stays in place; source Main is additional.
machine("existing")
claude(state.primary_home("claude"), "local", "local-token")
registry = state.load("claude")
registry["accounts"][0]["label"] = "Personal"
state.save("claude", registry)
transfer.import_provider("claude", payload["providers"]["claude"], False)
assert state.identity("claude", state.primary_home("claude"))["accountId"] == "local"
assert len(state.load("claude")["accounts"]) == 4
assert [a["label"] for a in state.load("claude")["accounts"]][:2] == ["Personal 2", "Personal"]
assert state.find(state.load("claude"), "main")["accountId"] == "personal"
assert state.load("claude")["active"] == "personal-2"
assert state.load("claude")["threshold"] == 95

# An older installed receiver lacks name synchronization. Use the destination's
# own backend for the new receiver so additional registry fields survive.
machine("newer-backend")
backend_root = root / "newer-omarchy"
(backend_root / "bin").mkdir(parents=True)
backend_source = (Path(os.environ["OMARCHY_PATH"]) / "bin/omarchy-agent-account-state").read_text()
backend_source = backend_source.replace('return {"active": "main",', 'return {"futureSetting": "keep", "active": "main",')
(backend_root / "bin/omarchy-agent-account-state").write_text(backend_source)
old_receiver = root / "old-receiver-bin"
old_receiver.mkdir()
command = old_receiver / "omarchy-agent-account-transfer"
command.write_text("#!/bin/bash\nexit 1\n")
command.chmod(0o755)
child_env = dict(os.environ, OMARCHY_PATH=str(backend_root), PATH=str(old_receiver) + ":" + str(root / "bin"))
bundle = {"version": 1, "backend": "raise RuntimeError('sender backend must not run')", "receiver": Path(transfer.__file__).read_text(), "accounts": payload}
result = subprocess.run(["/usr/bin/python3", "-I", "-c", transfer.RECEIVER_BOOTSTRAP], input=json.dumps(bundle), text=True, capture_output=True, env=child_env)
assert result.returncode == 0, result.stderr
assert state.read_json(state.registry_path("claude"))["futureSetting"] == "keep"

# An older destination's installed receiver can't take source names, so the
# sent receiver runs beside that destination's own backend, which has no
# seating.
machine("older-backend")
backend_root = root / "older-omarchy"
(backend_root / "bin").mkdir(parents=True)
older_source = (Path(os.environ["OMARCHY_PATH"]) / "bin/omarchy-agent-account-state").read_text().replace("\nif __name__ ==", "\nSEATED = set()\ndel settle, login_home, prepare_store\nif __name__ ==")
(backend_root / "bin/omarchy-agent-account-state").write_text(older_source)
child_env = dict(os.environ, OMARCHY_PATH=str(backend_root), PATH=str(old_receiver) + ":" + str(root / "bin"))
result = subprocess.run(["/usr/bin/python3", "-I", "-c", transfer.RECEIVER_BOOTSTRAP], input=json.dumps(bundle), text=True, capture_output=True, env=child_env)
assert result.returncode == 0, result.stderr
assert {a["label"] for a in state.load("claude")["accounts"]} == {"Personal", "Work", "Third"}

# An older destination whose capabilities omit agy fails cleanly without
# running the sender's backend.
machine("no-agy-capabilities")
legacy_caps_bin = root / "legacy-caps-bin"
legacy_caps_bin.mkdir()
legacy_cmd = legacy_caps_bin / "omarchy-agent-account-transfer"
legacy_cmd.write_text('#!/bin/bash\n[[ $1 == "capabilities" ]] && printf \'{"streamVersion":1,"sourceNames":true}\\n\' && exit 0\nexit 99\n')
legacy_cmd.chmod(0o755)
agy_only_payload = {"version": 1, "namePolicy": "source", "providers": {"agy": payload["providers"]["agy"]}}
agy_bundle = {"version": 1, "backend": "raise RuntimeError('sender backend must not run')", "receiver": Path(transfer.__file__).read_text(), "accounts": agy_only_payload}
child_env = dict(os.environ, OMARCHY_PATH=str(backend_root), PATH=str(legacy_caps_bin) + ":" + str(root / "bin"))
result = subprocess.run(["/usr/bin/python3", "-I", "-c", transfer.RECEIVER_BOOTSTRAP], input=json.dumps(agy_bundle), text=True, capture_output=True, env=child_env)
assert result.returncode != 0 and "does not support agy" in result.stderr, result.stderr
assert "sender backend must not run" not in result.stderr

# An older destination with no capabilities command and a backend lacking agy
# also fails cleanly without falling back to the sender's backend.
machine("no-agy-backend")
no_agy_root = root / "no-agy-omarchy"
(no_agy_root / "bin").mkdir(parents=True)
no_agy_source = (Path(os.environ["OMARCHY_PATH"]) / "bin/omarchy-agent-account-state").read_text() + '\nPROVIDERS.pop("agy", None)\n'
(no_agy_root / "bin/omarchy-agent-account-state").write_text(no_agy_source)
child_env = dict(os.environ, OMARCHY_PATH=str(no_agy_root), PATH=str(old_receiver) + ":" + str(root / "bin"))
result = subprocess.run(["/usr/bin/python3", "-I", "-c", transfer.RECEIVER_BOOTSTRAP], input=json.dumps(agy_bundle), text=True, capture_output=True, env=child_env)
assert result.returncode != 0 and "does not support agy" in result.stderr, result.stderr
assert "sender backend must not run" not in result.stderr

# A missing optional refresh command must not undo a completed import.
machine("no-updater")
no_updater_env = dict(os.environ, PATH="")
bundle["backend"] = (Path(os.environ["OMARCHY_PATH"]) / "bin/omarchy-agent-account-state").read_text()
result = subprocess.run(["/usr/bin/python3", "-I", "-c", transfer.RECEIVER_BOOTSTRAP], input=json.dumps(bundle), text=True, capture_output=True, env=no_updater_env)
assert result.returncode == 0, result.stderr
assert "usage refresh could not start" in result.stderr
assert len(state.read_json(state.registry_path("claude"))["accounts"]) == 3

# Reject invalid preferences before any credentials are written.
bad = copy.deepcopy(payload)
bad["providers"]["claude"]["threshold"] = float("inf")
try:
  transfer.validate(bad)
except state.AccountError:
  pass
else:
  raise AssertionError("must reject invalid preferences")

# Reject arbitrary paths and non-account Claude configuration before writes.
bad = copy.deepcopy(payload)
bad["providers"]["claude"]["accounts"][0]["files"]["../../bad"] = {}
try:
  transfer.validate(bad)
except state.AccountError:
  pass
else:
  raise AssertionError("must reject arbitrary files")
bad = copy.deepcopy(payload)
bad["providers"]["claude"]["accounts"][0]["files"][".claude.json"]["mcpServers"] = {}
try:
  transfer.validate(bad)
except state.AccountError:
  pass
else:
  raise AssertionError("must reject imported local settings")

# Existing Claude accounts with IDs agy or gemini still validate and transfer
# cleanly, while new account IDs stay clear of agy/gemini and reserved transfer
# IDs (next, add, primary, and the provider's own name) are still rejected.
machine("legacy-ids-source")
claude(state.primary_home("claude"), "legacy-main", "fake-legacy-main")
for name, uid in [("Agy", "legacy-agy"), ("Gemini", "legacy-gemini")]:
  pending = state.begin("claude")
  claude(pending, uid, "fake-" + uid)
  state.register("claude", name, pending)
reg = state.load("claude")
for acct in reg["accounts"]:
  if acct["label"] == "Agy":
    acct["id"] = "agy"
  elif acct["label"] == "Gemini":
    acct["id"] = "gemini"
reg["active"] = "gemini"
state.save("claude", reg)
legacy_payload = transfer.export_accounts(["claude"])
transfer.validate(legacy_payload)

machine("legacy-ids-dest")
transfer.import_provider("claude", legacy_payload["providers"]["claude"], False)
dest_reg = state.load("claude")
assert [(a["id"], a["accountId"]) for a in dest_reg["accounts"]] == [
  ("main", "legacy-main"),
  ("agy", "legacy-agy"),
  ("gemini", "legacy-gemini"),
], dest_reg
assert dest_reg["active"] == "gemini"
machine("fresh-id-check")
fresh_reg = state.load("claude")
assert state.unique_id("claude", fresh_reg, "Gemini") == "gemini-2"
assert state.unique_id("claude", fresh_reg, "Agy") == "agy-2"

for prov, bad_id in [("claude", "next"), ("claude", "add"), ("claude", "primary"), ("claude", "claude"), ("agy", "agy"), ("agy", "gemini")]:
  bad = copy.deepcopy(payload)
  bad["providers"][prov]["accounts"][0]["id"] = bad_id
  bad["providers"][prov]["active"] = bad_id
  try:
    transfer.validate(bad)
  except state.AccountError:
    pass
  else:
    raise AssertionError(f"must reject reserved transfer ID {bad_id!r} for {prov}")

# Unused Gemini with an unavailable keyring must not block a default copy of
# other providers, while an explicit agy export still surfaces the error.
machine("unused-agy-bad-keyring")
claude(state.primary_home("claude"), "only-claude", "fake-only-claude")
bad_keyring_err = state.AccountError("Couldn't read the Gemini keyring")
orig_agy_read = state.LOGIN_ADAPTERS["agy"].read
try:
  state.LOGIN_ADAPTERS["agy"].read = lambda _home: (_ for _ in ()).throw(bad_keyring_err)
  default_export = transfer.export_accounts([])
  assert list(default_export["providers"]) == ["claude"], default_export
  try:
    transfer.export_accounts(["agy"])
  except state.AccountError:
    pass
  else:
    raise AssertionError("explicit agy export must still fail on keyring error")
finally:
  state.LOGIN_ADAPTERS["agy"].read = orig_agy_read

# had_parked_primary must be checked after taking the account lock so a
# .primary created by `use` while waiting for the lock is preserved on rollback.
machine("parked-primary-race")
race_main = agy_blob("agy-main", "agy-main@example.com", "dest-main-tok")
race_work = agy_blob("agy-work", "agy-work@example.com", "dest-work-tok")
state.LOGIN_ADAPTERS["agy"].write(state.primary_home("agy"), race_main)
race_pending = state.begin("agy")
state.LOGIN_ADAPTERS["agy"].write(race_pending, race_work)
state.register("agy", "Work", race_pending)
parked_dir = state.accounts_root() / "agy" / ".primary"
assert not parked_dir.exists()
orig_locked = state.Locked
orig_save = state.save
switched = False
class CreatingPrimaryLocked(orig_locked):
  def __enter__(self):
    global switched
    if not switched:
      switched = True
      state.Locked = orig_locked
      state.save = orig_save
      state.use("agy", "work")
      state.Locked = CreatingPrimaryLocked
      state.save = lambda *_args, **_kwargs: (_ for _ in ()).throw(OSError("simulated save failure"))
    return super().__enter__()
try:
  state.Locked = CreatingPrimaryLocked
  state.save = lambda *_args, **_kwargs: (_ for _ in ()).throw(OSError("simulated save failure"))
  try:
    transfer.import_provider("agy", payload["providers"]["agy"], True)
  except OSError:
    pass
  else:
    raise AssertionError("expected simulated save failure")
finally:
  state.Locked = orig_locked
  state.save = orig_save
assert (parked_dir / "antigravity-oauth-token").is_file(), "rollback must preserve .primary created before lock acquisition"
assert state.LOGIN_ADAPTERS["agy"].read(parked_dir)["data"]["token"]["access_token"] == "dest-main-tok"
PY
pass "account transfer copies all providers, rebuilds homes, preserves settings, and protects existing logins"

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
HOME="$test_tmp/source" XDG_STATE_HOME="$test_tmp/source/state" "$ROOT/bin/omarchy-agent-account-transfer" bundle claude | /usr/bin/python3 -I -c "$(HOME="$test_tmp/source" XDG_STATE_HOME="$test_tmp/source/state" /usr/bin/python3 - <<'PYBOOT'
import importlib.machinery, importlib.util, os
loader=importlib.machinery.SourceFileLoader("transfer",os.environ["OMARCHY_PATH"]+"/bin/omarchy-agent-account-transfer")
spec=importlib.util.spec_from_loader(loader.name,loader)
m=importlib.util.module_from_spec(spec);loader.exec_module(m)
print(m.RECEIVER_BOOTSTRAP)
PYBOOT
)" --replace
[[ $(cat "$test_tmp/preferred-receiver") == "import --replace" ]] || fail "installed receiver is preferred"
pass "installed receiver is preferred"

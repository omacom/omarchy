#!/bin/bash

source "$(dirname "$0")/base-test.sh"

require_command jq

TEST_HOME=$(mktemp -d)
FAKE_OMARCHY=$(mktemp -d)
trap 'rm -rf "$TEST_HOME" "$FAKE_OMARCHY"' EXIT

mkdir -p "$FAKE_OMARCHY/bin"

cat >"$FAKE_OMARCHY/bin/omarchy-agent-usage-good" <<'EOF'
#!/bin/bash
echo '{"schemaVersion":1,"id":"good","name":"Good Agent","totalPrompts":3}'
EOF

cat >"$FAKE_OMARCHY/bin/omarchy-agent-usage-noisy" <<'EOF'
#!/bin/bash
echo "this is not json"
EOF

cat >"$FAKE_OMARCHY/bin/omarchy-agent-usage-skipped" <<'EOF'
#!/bin/bash
echo '{"id":"skipped"}'
EOF

# The updater itself lives in the same namespace as the collectors it globs.
cat >"$FAKE_OMARCHY/bin/omarchy-agent-usage-update" <<'EOF'
#!/bin/bash
echo '{"id":"update"}'
EOF

chmod +x "$FAKE_OMARCHY/bin/"omarchy-agent-usage-*

usage_dir="$TEST_HOME/.local/state/omarchy/agents/usage"

HOME="$TEST_HOME" OMARCHY_PATH="$FAKE_OMARCHY" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" --except skipped 2>/dev/null && fail "update reports a failing collector"
pass "update reports a failing collector"

[[ $(jq -r '.name' "$usage_dir/good.json") == "Good Agent" ]] ||
  fail "update writes each collector's record to the usage directory"
pass "update writes each collector's record to the usage directory"

[[ ! -e $usage_dir/noisy.json ]] ||
  fail "update refuses records that are not valid JSON"
pass "update refuses records that are not valid JSON"

[[ ! -e $usage_dir/skipped.json ]] ||
  fail "update skips agents excluded with --except"
pass "update skips agents excluded with --except"

[[ ! -e $usage_dir/update.json ]] ||
  fail "update does not treat itself as a collector"
pass "update does not treat itself as a collector"

HOME="$TEST_HOME" OMARCHY_PATH="$FAKE_OMARCHY" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" skipped 2>/dev/null ||
  fail "update succeeds when the requested collectors all pass"
pass "update succeeds when the requested collectors all pass"

[[ -e $usage_dir/skipped.json && ! -e $usage_dir/noisy.json ]] ||
  fail "update with agent arguments only runs the named collectors"
pass "update with agent arguments only runs the named collectors"

rm -rf "$usage_dir"
if output=$(HOME="$TEST_HOME" OMARCHY_PATH="$FAKE_OMARCHY" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" --except '' 2>&1); then
  fail "update refuses an empty --except"
fi
[[ $output == "--except needs an agent" && ! -e $usage_dir/good.json ]] ||
  fail "update refuses an empty --except before collecting anything" "$output"
pass "update refuses an empty --except before collecting anything"

# Collectors take turns rather than all scanning at once, and one that fails
# while others are still queued behind it is still reported.
POOL="$TEST_HOME/pool"
mkdir -p "$POOL/bin" "$POOL/running"
for i in 1 2 3 4 5 6; do
  cat >"$POOL/bin/omarchy-agent-usage-slow$i" <<COLLECTOR
#!/bin/bash
touch "$POOL/running/\$\$"
ls "$POOL/running" | wc -l >>"$POOL/counts"
sleep 0.2
rm "$POOL/running/\$\$"
(( $i == 1 )) && exit 1
echo '{"id":"slow$i"}'
COLLECTOR
done
chmod +x "$POOL/bin/"omarchy-agent-usage-*

rm -rf "$usage_dir"
HOME="$TEST_HOME" OMARCHY_PATH="$POOL" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" 2>/dev/null &&
  fail "update reports a collector that failed while others waited their turn"
most=$(sort -n "$POOL/counts" | tail -1)
written=$(find "$usage_dir" -name 'slow*.json' | wc -l)
(( most <= 2 && written == 5 )) ||
  fail "update runs two collectors at a time and still runs them all" "most at once: $most, records: $written"
pass "update runs two collectors at a time and still runs them all"

HOME="$TEST_HOME" OMARCHY_PATH="$POOL" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" --except slow1 2>/dev/null ||
  fail "update succeeds when every collector that waited its turn passed"
pass "update succeeds when every collector that waited its turn passed"

# The refresh gives way to whatever is in the foreground, and the collectors
# do the scanning, so they have to inherit that.
IDLE="$TEST_HOME/idle"
mkdir -p "$IDLE/bin"
cat >"$IDLE/bin/omarchy-agent-usage-idle" <<COLLECTOR
#!/bin/bash
chrt -p \$\$ >"$IDLE/cpu"
ionice -p \$\$ >"$IDLE/io"
echo '{"id":"idle"}'
COLLECTOR
# The alert after them holds the lock account commands wait on, so it must not.
cat >"$IDLE/bin/omarchy-agent-account-state" <<STATE
#!/bin/bash
chrt -p \$\$ >"$IDLE/\$1"
STATE
chmod +x "$IDLE/bin/"*
mkdir -p "$TEST_HOME/.local/state/omarchy/agents/accounts"
touch "$TEST_HOME/.local/state/omarchy/agents/accounts/claude.json"

HOME="$TEST_HOME" OMARCHY_PATH="$IDLE" XDG_STATE_HOME="" \
  "$ROOT/bin/omarchy-agent-usage-update" 2>/dev/null ||
  fail "update runs a collector at idle priority"
[[ $(<"$IDLE/cpu") == *SCHED_IDLE* && $(<"$IDLE/io") == idle* ]] ||
  fail "update runs its collectors at idle CPU and I/O priority" "$(<"$IDLE/cpu") / $(<"$IDLE/io")"
pass "update runs its collectors at idle CPU and I/O priority"

[[ $(<"$IDLE/alert") == *SCHED_OTHER* ]] ||
  fail "update leaves the limit alert at normal priority" "$(<"$IDLE/alert")"
pass "update leaves the limit alert at normal priority"

# The real collectors share route ownership even when their scan caches are
# warm. A failed SQLite refresh must not replace a previously published count.
env -i HOME="$TEST_HOME/opencode" PATH=/usr/bin OMARCHY_PATH="$ROOT" TZ=UTC python3 -I -B - <<'PY'
import json
import os
from pathlib import Path
import sqlite3
import subprocess
import time

# Child collectors use today's UTC date and can't share a frozen clock.
seconds_to_midnight = 86400 - int(time.time()) % 86400
if seconds_to_midnight < 120:
  time.sleep(seconds_to_midnight + 1)

home = Path.home()
db = home / ".local/share/opencode/opencode.db"
db.parent.mkdir(parents=True)
with sqlite3.connect(db) as conn:
  conn.execute("CREATE TABLE message (id TEXT PRIMARY KEY, session_id TEXT, data TEXT)")
  conn.execute("INSERT INTO message VALUES ('reply', 'session', ?)", (json.dumps({
    "role": "assistant", "providerID": "amazon-bedrock", "modelID": "anthropic.claude",
    "tokens": {"input": 114}, "time": {"created": int(time.time() * 1000)},
  }),))

usage = home / ".local/state/omarchy/agents/usage"
other_path = usage / "opencode-other.json"
update = str(Path(os.environ["OMARCHY_PATH"]) / "bin/omarchy-agent-usage-update")
subprocess.run([update, "--force", "local", "opencode-other", "pi-other"], check=True)
other = json.loads(other_path.read_text())
assert other["todayTotalTokens"] == 114 and other["limits"] == []
assert list(other["modelUsage"]) == ["amazon-bedrock/anthropic.claude"]
assert json.loads((usage / "local.json").read_text())["todayTotalTokens"] == 0
print("ok - update publishes OpenCode usage on an unclaimed provider without a quota")

owner_paths = [usage / name for name in ("local.json", "opencode-other.json", "pi-other.json")]

def publications():
  return {p.name: (p.read_bytes(), p.stat().st_ino) for p in owner_paths}

# A migration can change the owner without moving the database, even when
# the only bytes that have changed are in its write-ahead log.
conn = sqlite3.connect(db)
assert conn.execute("PRAGMA journal_mode=WAL").fetchone()[0] == "wal"
conn.execute("CREATE TABLE session_message (id TEXT PRIMARY KEY, session_id TEXT, type TEXT, data TEXT)")
conn.commit()
subprocess.run([update, "--force", "local"], check=True)
for present, expected in ((True, [114, 0, 0]), (False, [0, 114, 0])):
  if present:
    conn.execute("INSERT INTO session_message VALUES ('reply', 'session', 'assistant', ?)", (json.dumps({
      "model": {"providerID": "llama-cpp", "id": "local-model"}, "tokens": {"input": 114},
    }),))
  else:
    conn.execute("DELETE FROM session_message")
  conn.commit()
  subprocess.run([update, "--limits-only", "local"], check=True)
  totals = [json.loads(p.read_text())["todayTotalTokens"] for p in owner_paths]
  assert totals == expected, (totals, expected)
conn.execute("DROP TABLE session_message")
conn.commit()
conn.execute("PRAGMA journal_mode=DELETE")
conn.close()
print("ok - a migrated reply switches owners even with warm caches and WAL-only changes")

old = publications()
original_db = db.read_bytes()
db.write_text("not a database")
failed = subprocess.run([update, "--force", "opencode-other"], capture_output=True)
assert failed.returncode == 1 and b"OpenCode usage scan did not complete" in failed.stderr
assert publications() == old
db.write_bytes(original_db)
print("ok - update preserves all transcript owners if their store cannot be read")

config = home / ".config/omarchy/agents/local.json"
config.parent.mkdir(parents=True)
config.write_text('{"providers":["amazon-bedrock"]}')
subprocess.run([update, "local"], check=True)
assert json.loads((usage / "local.json").read_text())["todayTotalTokens"] == 114
other = json.loads(other_path.read_text())
assert other["todayTotalTokens"] == 0 and other["ready"] is False, other["todayTokensByModel"]
print("ok - refreshing only Local moves a configured OpenCode route once, even with warm caches")

# Change the routing rule after the real Local scan, before its peer runs.
# The refresh may use one snapshot or reject the change, never publish both.
root = Path(os.environ["OMARCHY_PATH"])
shim = home / "during-refresh"
(shim / "bin").mkdir(parents=True)
(shim / "shell").symlink_to(root / "shell")
for path in (root / "bin").glob("omarchy-agent-usage-*"):
  if path.name != "omarchy-agent-usage-local":
    (shim / "bin" / path.name).symlink_to(path)
local_scan = shim / "bin/omarchy-agent-usage-local"
local_scan.write_text('''#!/bin/bash
"$REAL_LOCAL" "$@" || exit 1
printf '%s\\n' "$NEXT_CONFIG" > "$HOME/.config/omarchy/agents/local.json"
''')
local_scan.chmod(0o755)
for providers, expected in (([], [114, 0, 0]), (["amazon-bedrock"], [0, 114, 0])):
  changed = subprocess.run([update, "--force", "local"], capture_output=True, env={
    **os.environ, "OMARCHY_PATH": str(shim), "REAL_LOCAL": str(root / "bin" / local_scan.name),
    "NEXT_CONFIG": json.dumps({"providers": providers}),
  })
  assert json.loads(config.read_text()) == {"providers": providers}
  assert changed.returncode == 0, changed.stderr
  totals = [json.loads(p.read_text())["todayTotalTokens"] for p in owner_paths]
  assert totals == expected, totals
print("ok - changing routes between staged scans cannot duplicate or drop a reply")

config.write_text('{"providers":[]}')
subprocess.run([update, "opencode-other"], check=True)
assert json.loads(other_path.read_text())["todayTotalTokens"] == 114
local = json.loads((usage / "local.json").read_text())
assert local["todayTotalTokens"] == 0, local["todayTokensByModel"]
print("ok - refreshing only OpenCode fallback moves a formerly local route back once")

# Commit a migration after Local has read V1 but before the fallback runs.
# Either keep the previous publications or show one complete generation.
local_scan.write_text('''#!/bin/bash
"$REAL_LOCAL" "$@" || exit 1
python3 -I -B - <<'MIGRATE'
import json, os, sqlite3
with sqlite3.connect(os.environ["TEST_DB"]) as con:
  con.execute("CREATE TABLE session_message (id TEXT PRIMARY KEY, session_id TEXT, type TEXT, data TEXT)")
  con.execute("INSERT INTO session_message VALUES ('reply', 'session', 'assistant', ?)", (json.dumps({
    "model": {"providerID": "llama-cpp", "id": "local-model"}, "tokens": {"input": 114},
  }),))
MIGRATE
''')
before = publications()
changed = subprocess.run([update, "--force", "local"], capture_output=True, env={
  **os.environ, "OMARCHY_PATH": str(shim), "REAL_LOCAL": str(root / "bin" / local_scan.name), "TEST_DB": str(db),
})
def counts():
  return [json.loads(p.read_text())["todayTotalTokens"] for p in owner_paths]

during = counts()
consistent = (changed.returncode == 1 and publications() == before) or (changed.returncode == 0 and during in ([114, 0, 0], [0, 114, 0]))
subprocess.run([update, "local"], check=True)
assert counts() == [114, 0, 0], counts()

# A dedicated reader of that same store cannot advance on a group failure.
with sqlite3.connect(db) as conn:
  conn.execute("DELETE FROM session_message")
  conn.execute("INSERT INTO message VALUES ('google', 'session', ?)", (json.dumps({
    "role": "assistant", "providerID": "google", "modelID": "gemini-pro", "tokens": {"input": 43},
  }),))
args = [update, "--force", "local", "opencode-other", "agy"]
subprocess.run(args, check=True)
owner_paths.append(usage / "agy.json")
assert counts() == [0, 157, 0, 0], counts()
with sqlite3.connect(db) as conn:
  conn.execute("INSERT INTO session_message VALUES ('google', 'session', 'assistant', ?)", (json.dumps({
    "model": {"providerID": "google", "id": "antigravity-gemini-pro"}, "tokens": {"input": 43},
  }),))
before = publications()
config.write_text("{")
failed = subprocess.run(args, capture_output=True)
held, refused_counts = failed.returncode == 1 and publications() == before, counts()
config.write_text('{"providers":[]}')
subprocess.run(args, check=True)
assert counts() == [0, 114, 0, 43], counts()
assert consistent and held, (changed.returncode, during, failed.returncode, refused_counts)
print("ok - a migration between staged readers cannot lose a reply")
print("ok - Antigravity and fallback retain the same generation on a refused refresh")
owner_paths.pop()
with sqlite3.connect(db) as conn:
  conn.execute("DROP TABLE session_message")
  conn.execute("DELETE FROM message WHERE id = 'google'")

config.write_text('{"providers":["amazon-bedrock"]}')

# A pi-only reservation does not claim an OpenCode row with the same id.
# Nor does an id that only looks like Antigravity after case-folding.
# Keep the real OpenCode sign-in routes as separate positive controls.
routes = [
  ("openai-codex", "custom-gpt", 17), ("google-antigravity", "custom-gemini", 19),
  ("openai", "gpt", 23), ("google-antigravity", "antigravity-gemini", 29),
  ("Google-Custom", "antigravity-custom", 31),
]
with sqlite3.connect(db) as conn:
  for i, (provider, model, tokens) in enumerate(routes):
    conn.execute("INSERT INTO message VALUES (?, 'session', ?)", (f"route-{i}", json.dumps({
      "role": "assistant", "providerID": provider, "modelID": model,
      "tokens": {"input": tokens}, "time": {"created": int(time.time() * 1000)},
    })))
subprocess.run([update, "--force", "local", "opencode-other", "codex", "agy"], check=True)
def published(id):
  return json.loads((usage / f"{id}.json").read_text())

owners = {id: published(id)["todayTotalTokens"] for id in ("local", "opencode-other", "codex", "agy")}
assert owners == {"local": 114, "opencode-other": 67, "codex": 23, "agy": 29}, owners
assert set(published("opencode-other")["modelUsage"]) == {
  "openai-codex/custom-gpt", "google-antigravity/custom-gemini", "Google-Custom/antigravity-custom",
}
print("ok - OpenCode fallback preserves distinct provider ids without taking subscription tokens")

# Explicit Local routes take the otherwise unowned aliases on OpenCode, not
# the real Codex sign-in or Antigravity model. Warm every participating cache
# above so a configuration-only refresh must still transfer each row once.
config.write_text(json.dumps({"providers": ["amazon-bedrock", "openai-codex", "google-antigravity", "openai"]}))
subprocess.run([update, "local", "opencode-other", "codex", "agy"], check=True)
assert published("local")["todayTokensByModel"] == {"anthropic.claude": 114, "custom-gpt": 17, "custom-gemini": 19}, published("local")["todayTokensByModel"]
assert published("opencode-other")["todayTokensByModel"] == {"Google-Custom/antigravity-custom": 31}
assert published("codex")["todayTotalTokens"] == 23 and published("agy")["todayTotalTokens"] == 29
print("ok - configured OpenCode aliases move to Local without taking real subscription rows")

old = publications()
subprocess.run([update, "--force", "--limits-only", "codex"], check=True)
assert publications() == old
print("ok - a dedicated account refresh does not refresh transcript owners")

subprocess.run([update, "--force", "--except", "pi-other", "local"], check=True)
after = publications()
assert after["pi-other.json"] == old["pi-other.json"]
assert all(after[name][1] != old[name][1] for name in ("local.json", "opencode-other.json"))
print("ok - a targeted transcript refresh leaves an explicitly excluded fallback alone")

def refused(agent):
  old = publications()
  failed = subprocess.run([update, "--force", agent], capture_output=True)
  assert failed.returncode == 1 and publications() == old, (agent, failed.returncode)
  assert b"private-marker" not in failed.stderr

original = config.read_bytes()
for broken in ('{"providers":["private-marker"', '[]', '{"providers":false}', '{"providers":[9]}'):
  config.write_text(broken)
  refused("opencode-other")
config.write_bytes(original)
config.chmod(0)
try:
  refused("local")
finally:
  config.chmod(0o600)
print("ok - malformed or unreadable Local routing preserves every last-good record")

profiles = home / ".pi/profiles"
profiles.mkdir(parents=True)
(profiles / "retired").symlink_to("missing")
(profiles / "work").symlink_to(home / "work")
sessions = home / "work/agent/sessions/project"
sessions.mkdir(parents=True)
(sessions / "session.jsonl").write_text(json.dumps({
  "type": "message", "id": "profile-reply", "timestamp": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
  "message": {"role": "assistant", "provider": "openai", "model": "direct", "usage": {"input": 127}},
}) + "\n")
(sessions / "archive.jsonl").symlink_to("missing.jsonl")
subprocess.run([update, "--force", "pi-other"], check=True)
assert published("pi-other")["todayTotalTokens"] == 127
print("ok - dangling profile and transcript links do not block usage from a linked Pi profile")
for directory in (profiles, sessions.parent.parent, sessions.parent):
  directory.chmod(0)
  try:
    refused("pi-other")
  finally:
    directory.chmod(0o700)
settings = sessions.parent.parent / "settings.json"
settings.write_text('{"sessionDir":"private-marker"')
refused("local")
settings.unlink()
subprocess.run([update, "--force", "pi-other"], check=True)
assert published("pi-other")["todayTotalTokens"] == 127
print("ok - incomplete profile discovery preserves all owners and recovers on the next refresh")

db.parent.chmod(0)
try:
  refused("opencode-other")
finally:
  db.parent.chmod(0o700)
print("ok - an inaccessible OpenCode directory is not an unused machine")

# A dedicated-only refresh must protect the previous publication even
# though it never starts the Local/fallback group.
stamp = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
pi = home / ".pi/agent/sessions"
pi.mkdir(parents=True, exist_ok=True)
(pi / "zai.jsonl").write_text(json.dumps({
  "type": "message", "timestamp": stamp, "id": "zai-1",
  "message": {"role": "assistant", "provider": "zai", "model": "glm-pi", "usage": {"input": 157}},
}) + "\n")
zai = usage / "zai.json"
subprocess.run([update, "--force", "zai"], check=True)
assert published("zai")["todayTotalTokens"] == 157
saved = (zai.read_bytes(), zai.stat().st_ino)
bad = home / ".omp/agent/sessions"
bad.parent.mkdir(parents=True, exist_ok=True)
bad.touch()
try:
  result = subprocess.run([update, "--force", "zai"], capture_output=True)
  assert result.returncode == 1 and (zai.read_bytes(), zai.stat().st_ino) == saved, (result.returncode, published("zai")["todayTotalTokens"])
finally:
  bad.unlink()
subprocess.run([update, "--force", "zai"], check=True)
assert published("zai")["todayTotalTokens"] == 157
print("ok - a bad omp root does not wipe a dedicated Pi publication")

# A model billed by Local behind localhost moves to Z.ai when the override
# disappears. On failure the records must still describe the same refresh.
projects = home / ".claude/projects/project"
projects.mkdir(parents=True, exist_ok=True)
(projects / "route.jsonl").write_text(json.dumps({
  "type": "assistant", "sessionId": "transfer", "requestId": "transfer-1", "timestamp": stamp,
  "message": {"id": "msg-1", "role": "assistant", "model": "glm-zq901", "usage": {"input_tokens": 211, "output_tokens": 0}},
}) + "\n")
owner_paths.append(zai)
local_env = {**os.environ, "ANTHROPIC_BASE_URL": "http://localhost:11434"}
args = [update, "--force", "local", "zai"]
def transfer_counts():
  return [published(agent)["todayTokensByModel"].get("glm-zq901", 0) for agent in ("local", "zai")]

subprocess.run(args, env=local_env, check=True)
assert transfer_counts() == [211, 0], transfer_counts()
for env, expected in ((os.environ, [0, 211]), (local_env, [211, 0])):
  before = publications()
  config.write_text("{")
  try:
    independent = usage / "grok.json"
    independent.unlink(missing_ok=True)
    failed = subprocess.run([*args, "grok"], env=env, capture_output=True)
    assert independent.is_file(), failed.stderr
    assert failed.returncode == 1 and publications() == before, (failed.returncode, transfer_counts())
  finally:
    config.write_bytes(original)
  subprocess.run(args, env=env, check=True)
  assert transfer_counts() == expected, transfer_counts()
print("ok - a refused route transfer changes neither Local nor the dedicated owner")

# Switch the Claude Code route between the real Local and Z.ai scans.
settings = home / ".claude/settings.json"
settings.write_text(json.dumps({"env": {"ANTHROPIC_BASE_URL": local_env["ANTHROPIC_BASE_URL"]}}))
local_scan.write_text('''#!/bin/bash
"$REAL_LOCAL" "$@" || exit 1
rm "$HOME/.claude/settings.json"
''')
before = publications()
changed = subprocess.run(args, env={**os.environ, "OMARCHY_PATH": str(shim), "REAL_LOCAL": str(root / "bin" / local_scan.name)})
assert not settings.exists()
assert (changed.returncode == 1 and publications() == before) or (changed.returncode == 0 and transfer_counts() == [211, 0]), transfer_counts()
subprocess.run(args, check=True)
assert transfer_counts() == [0, 211], transfer_counts()
print("ok - changing the Claude Code endpoint between scans cannot split publication")

# A failure confined to a dedicated collector must also hold back Local.
kimchi = usage / "kimchi.json"
subprocess.run([*args, "kimchi"], check=True)
owner_paths.append(kimchi)
before = publications()
broken = home / ".config/kimchi/harness/sessions"
broken.parent.mkdir(parents=True, exist_ok=True)
broken.touch()
try:
  failed = subprocess.run([*args, "kimchi"], env=local_env, capture_output=True)
  assert failed.returncode == 1 and publications() == before, (failed.returncode, transfer_counts())
  subprocess.run([*args, "kimchi", "--except", "kimchi"], env=local_env, check=True)
  assert publications()[kimchi.name] == before[kimchi.name] and transfer_counts() == [211, 0]
finally:
  broken.unlink()
print("ok - failed dedicated scan holds back its peers unless explicitly excluded")

# Only Kimchi is warm when a copy first reaches Pi. After that both readers
# are warm. Neither creating a copy nor editing it changes a root's path.
fresh = home / "cache-transfer"
env = {**os.environ, "HOME": str(fresh)}
usage = fresh / ".local/state/omarchy/agents/usage"
copy = fresh / ".pi/agent/sessions/project/copy.jsonl"
original = fresh / ".config/kimchi/harness/sessions/project/only.jsonl"
for path in (copy, original):
  path.parent.mkdir(parents=True)
original.write_text(json.dumps({"type": "message", "timestamp": stamp, "id": "harness-only", "message": {
  "role": "assistant", "provider": "KIMCHI-DEV/bridge", "model": "kimchi-pt",
  "api": "openai-codex-responses", "usage": {"input": 307},
}}) + "\n")
subprocess.run([update, "--force", "kimchi"], env=env, check=True)
assert published("kimchi")["todayTotalTokens"] == 307
for data, flags, expected in ((original.read_bytes(), [], [307, 0]), (b"", ["--limits-only"], [0, 307]),
                              (original.read_bytes(), [], [307, 0]), (None, [], [0, 307])):
  if data is None:
    copy.unlink()
  else:
    copy.write_bytes(data)
  subprocess.run([update, *flags, "local", "codex", "kimchi"], env=env, check=True)
  totals = [published(agent)["todayTotalTokens"] for agent in ("codex", "kimchi")]
  assert totals == expected, (totals, expected)
print("ok - an independently cached harness reply transfers to and from Codex exactly once")

# Without Local, the same readers share their inputs but not its settings.
settings = fresh / ".config/omarchy/agents/local.json"
settings.parent.mkdir(parents=True)
settings.write_text("{")
owner_paths = [usage / f"{name}.json" for name in ("local", "opencode-other", "pi-other")]
untouched = publications()
copy.write_bytes(original.read_bytes())
subprocess.run([update, "codex", "kimchi"], env=env, check=True)
assert publications() == untouched and [published(a)["todayTotalTokens"] for a in ("codex", "kimchi")] == [307, 0]
owner_paths += [usage / "codex.json", usage / "kimchi.json"]
before = publications()
copy.unlink()
original.parent.chmod(0)
try:
  refused = subprocess.run([update, "--force", "codex", "kimchi"], env=env, capture_output=True)
  assert refused.returncode == 1 and publications() == before, refused.stderr
finally:
  original.parent.chmod(0o700)
print("ok - selected dedicated peers preserve one generation without starting Local")
PY

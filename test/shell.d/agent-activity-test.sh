#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

state_dir="$tmp_dir/state"
home_dir="$tmp_dir/home"
mkdir -p "$state_dir" "$home_dir"

# 1. omarchy-agent-state report/list/clear + payload filtering + agy stdout contract
sleep 60 &
live_pid=$!
trap 'kill -9 "$live_pid" 2>/dev/null || true; rm -rf "$tmp_dir"' EXIT

out=$(printf '{"session_id":"s1","cwd":"/tmp/demo","hook_event_name":"UserPromptSubmit"}' |
  OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" report --agent claude --state working --pid "$live_pid" --read-stdin)
assert_eq "" "$out" "claude report emits nothing to stdout"

list_json=$(OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" list --json)
assert_eq "1" "$(jq -r '.workingCount' <<<"$list_json")" "working session counted"
assert_eq "claude" "$(jq -r '.sessions[0].agent' <<<"$list_json")" "canonical agent recorded"
assert_eq "demo" "$(jq -r '.sessions[0].project' <<<"$list_json")" "project basename recorded"

# Subagent Stop must not overwrite parent working state.
printf '{"session_id":"s1","agent_id":"sub-1","hook_event_name":"Stop"}' |
  OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" report --agent claude --state idle --pid "$live_pid" --read-stdin
list_json=$(OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" list --json)
assert_eq "working" "$(jq -r '.sessions[0].state' <<<"$list_json")" "subagent hook does not mark parent idle"

# Claude Notification only marks blocked on permission/elicitation prompts.
printf '{"session_id":"s1","notification_type":"auth_success"}' |
  OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" report --agent claude --state notification --stdin-format claude --pid "$live_pid" --read-stdin
list_json=$(OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" list --json)
assert_eq "working" "$(jq -r '.sessions[0].state' <<<"$list_json")" "non-blocking notification leaves state unchanged"

printf '{"session_id":"s1","notification_type":"permission_prompt","message":"Approve command"}' |
  OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" report --agent claude --state notification --stdin-format claude --pid "$live_pid" --read-stdin
list_json=$(OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" list --json)
assert_eq "blocked" "$(jq -r '.sessions[0].state' <<<"$list_json")" "permission prompt marks session blocked"
assert_eq "1" "$(jq -r '.blockedCount' <<<"$list_json")" "blocked session counted"

# Finishing a working/blocked session transitions to done until focused.
printf '{"session_id":"s1","hook_event_name":"Stop"}' |
  OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" report --agent claude --state idle --pid "$live_pid" --read-stdin
list_json=$(OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" list --json)
assert_eq "done" "$(jq -r '.sessions[0].state' <<<"$list_json")" "stopping an unfocused working/blocked session marks it done"
assert_eq "1" "$(jq -r '.doneCount' <<<"$list_json")" "done session counted"

# Antigravity hook contract requires `{}` on stdout.
agy_out=$(printf '{"conversationId":"conv-1","cwd":"/tmp/agy"}' |
  OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" report --agent agy --state working --pid "$live_pid" --read-stdin --emit-empty-json)
assert_eq "{}" "$agy_out" "agy report emits empty JSON object"

OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" clear --agent claude --id s1
OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" clear --agent agy --id conv-1
list_json=$(OMARCHY_AGENT_STATE_DIR="$state_dir" "$OMARCHY_ROOT/bin/omarchy-agent-state" list --json)
assert_eq "0" "$(jq -r '.sessions | length' <<<"$list_json")" "cleared sessions removed"

# 2. omarchy-agent-integrate-state preserves existing Herdr/user hooks and stays idempotent
mkdir -p "$home_dir/.claude" "$home_dir/.gemini/config" "$home_dir/.codex"
cat >"$home_dir/.claude/settings.json" <<'JSON'
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "^(startup|resume)$",
        "hooks": [{"type": "command", "command": "bash '/home/user/.claude/hooks/herdr-agent-state.sh' session"}]
      }
    ]
  },
  "theme": "dark-ansi"
}
JSON
cat >"$home_dir/.gemini/config/hooks.json" <<'JSON'
{
  "herdr": {
    "PreInvocation": [{"type": "command", "command": "bash herdr.sh"}]
  }
}
JSON

HOME="$home_dir" XDG_CONFIG_HOME="$home_dir/.config" "$OMARCHY_ROOT/bin/omarchy-agent-integrate-state" claude codex agy opencode cursor-agent grok kimi
HOME="$home_dir" XDG_CONFIG_HOME="$home_dir/.config" "$OMARCHY_ROOT/bin/omarchy-agent-integrate-state" claude codex agy opencode cursor-agent grok kimi

assert_eq "dark-ansi" "$(jq -r '.theme' "$home_dir/.claude/settings.json")" "claude settings preserved"
assert_eq "2" "$(jq -r '.hooks.SessionStart | length' "$home_dir/.claude/settings.json")" "claude SessionStart keeps herdr hook and installs omarchy hook once"
assert_eq "1" "$(jq -r '.hooks.UserPromptSubmit | length' "$home_dir/.claude/settings.json")" "claude UserPromptSubmit idempotent"
assert_eq "true" "$(jq -r 'has("herdr") and has("omarchy")' "$home_dir/.gemini/config/hooks.json")" "agy preserves herdr hooks beside omarchy"
assert_eq "1" "$(grep -c '^hooks = true$' "$home_dir/.codex/config.toml")" "codex enables hooks once"
assert_eq "1" "$(grep -c '# >>> omarchy-agent-state >>>' "$home_dir/.kimi-code/config.toml")" "kimi hooks block idempotent"

# 3. watcher.py reacts to inotify writes and releases sleep inhibit immediately via pidfd on SIGKILL
python3 - "$OMARCHY_ROOT" "$state_dir" <<'PY'
import json
import os
import select
import signal
import subprocess
import sys
import time

root, state_dir = sys.argv[1], sys.argv[2]
env = os.environ.copy()
env["OMARCHY_AGENT_STATE_DIR"] = state_dir
env["OMARCHY_AGENT_ACTIVITY_NO_DBUS"] = "1"

watcher = subprocess.Popen(
  ["/usr/bin/python3", f"{root}/shell/plugins/services/agent-activity/watcher.py"],
  stdin=subprocess.PIPE,
  stdout=subprocess.PIPE,
  stderr=subprocess.PIPE,
  text=True,
  env=env,
)

def read_event(timeout=5.0):
  deadline = time.monotonic() + timeout
  while time.monotonic() < deadline:
    ready, _, _ = select.select([watcher.stdout], [], [], max(0.05, deadline - time.monotonic()))
    if ready:
      line = watcher.stdout.readline()
      if line:
        return json.loads(line)
  raise AssertionError("Timed out waiting for watcher event")

try:
  initial = read_event()
  assert initial["workingCount"] == 0 and initial["inhibitingSleep"] is False, initial

  victim = subprocess.Popen(["sleep", "60"])
  try:
    subprocess.run(
      [f"{root}/bin/omarchy-agent-state", "report", "--agent", "pi", "--state", "working", "--id", "w1", "--pid", str(victim.pid), "--cwd", "/tmp/proj"],
      env=env,
      check=True,
    )
    active = read_event()
    assert active["workingCount"] == 1 and active["inhibitingSleep"] is True, active
    assert active["sessions"][0]["agent"] == "pi", active

    # Kill the agent without calling `clear`; pidfd must reap it and release sleep inhibit.
    os.kill(victim.pid, signal.SIGKILL)
    victim.wait(timeout=3)
    cleared = read_event()
    assert cleared["workingCount"] == 0 and cleared["inhibitingSleep"] is False, cleared
    assert cleared["sessions"] == [], cleared
  finally:
    if victim.poll() is None:
      victim.kill()
      victim.wait(timeout=3)
finally:
  watcher.stdin.close()
  watcher.wait(timeout=5)
  assert watcher.returncode == 0, watcher.stderr.read()
PY

# 4. focus routing dispatches Hyprland Lua focus, Herdr socket focus, and tmux switch-client/select-pane
python3 - "$OMARCHY_ROOT" "$state_dir" "$tmp_dir" <<'PY'
import json
import os
import socket
import stat
import subprocess
import sys
import threading

root, state_dir, tmp_dir = sys.argv[1], sys.argv[2], sys.argv[3]
stub_bin = os.path.join(tmp_dir, "focus-bin")
os.makedirs(stub_bin, exist_ok=True)
hypr_log = os.path.join(tmp_dir, "hypr.log")
tmux_log = os.path.join(tmp_dir, "tmux.log")

hypr_stub = os.path.join(stub_bin, "hyprctl")
with open(hypr_stub, "w", encoding="utf-8") as handle:
  handle.write(f"""#!/bin/bash
if [[ "$*" == *"-j clients"* ]]; then
  printf '[{{"address":"0x111","class":"org.omarchy.herdr","pid":999999,"focusHistoryID":0}},{{"address":"0x222","class":"foot","pid":888888,"focusHistoryID":1}}]\\n'
  exit 0
fi
printf '%s\\n' "$*" >> "{hypr_log}"
printf 'ok\\n'
""")
os.chmod(hypr_stub, os.stat(hypr_stub).st_mode | stat.S_IXUSR)

tmux_stub = os.path.join(stub_bin, "tmux")
with open(tmux_stub, "w", encoding="utf-8") as handle:
  handle.write(f"""#!/bin/bash
if [[ "$*" == *"display-message"* ]]; then
  printf 'work\\n'
  exit 0
fi
if [[ "$*" == *"list-clients"* ]]; then
  printf '888888\\twork\\t/dev/pts/9\\t100\\n'
  exit 0
fi
printf '%s\\n' "$*" >> "{tmux_log}"
""")
os.chmod(tmux_stub, os.stat(tmux_stub).st_mode | stat.S_IXUSR)

env = os.environ.copy()
env["OMARCHY_AGENT_STATE_DIR"] = state_dir
env["PATH"] = f"{stub_bin}:{env.get('PATH', '')}"
env["HYPRLAND_INSTANCE_SIGNATURE"] = "test-sig"

# Standalone Hyprland window target (done clears to idle on focus)
with open(os.path.join(state_dir, "win1.json"), "w", encoding="utf-8") as handle:
  json.dump({"id": "win1", "agent": "claude", "state": "done", "pid": os.getpid(), "target": {"kind": "hyprland", "window": "0xabc"}}, handle)
subprocess.run([f"{root}/bin/omarchy-agent-state", "focus", "win1"], env=env, check=True)
hypr_calls = open(hypr_log, encoding="utf-8").read()
assert 'hl.dsp.focus({ window = "address:0xabc" })' in hypr_calls, hypr_calls
assert json.load(open(os.path.join(state_dir, "win1.json"), encoding="utf-8"))["state"] == "idle"

# Herdr socket target
sock_path = os.path.join(tmp_dir, "herdr.sock")
received = []
srv = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
srv.bind(sock_path)
srv.listen(5)

def serve_herdr():
  for _ in range(3):
    conn, _ = srv.accept()
    data = conn.recv(4096).decode("utf-8")
    received.append(json.loads(data.strip()))
    conn.sendall(b'{"id":"1","result":{}}\n')
    conn.close()

t = threading.Thread(target=serve_herdr, daemon=True)
t.start()
with open(os.path.join(state_dir, "herdr1.json"), "w", encoding="utf-8") as handle:
  json.dump({
    "id": "herdr1", "agent": "agy", "state": "working", "pid": os.getpid(),
    "target": {"kind": "herdr", "socket": sock_path, "workspaceId": "w1", "tabId": "w1:t2", "paneId": "w1:p2"},
  }, handle)
subprocess.run([f"{root}/bin/omarchy-agent-state", "focus", "herdr1"], env=env, check=True)
t.join(timeout=2)
srv.close()
assert [m["method"] for m in received] == ["workspace.focus", "tab.focus", "pane.focus"], received
hypr_calls = open(hypr_log, encoding="utf-8").read()
assert 'hl.dsp.focus({ window = "address:0x111" })' in hypr_calls, hypr_calls

# Tmux target
with open(os.path.join(state_dir, "tmux1.json"), "w", encoding="utf-8") as handle:
  json.dump({
    "id": "tmux1", "agent": "pi", "state": "working", "pid": os.getpid(),
    "target": {"kind": "tmux", "socket": "/tmp/tmux-test", "pane": "%7", "window": "0x222"},
  }, handle)
subprocess.run([f"{root}/bin/omarchy-agent-state", "focus", "tmux1"], env=env, check=True)
tmux_calls = open(tmux_log, encoding="utf-8").read()
assert "switch-client -c /dev/pts/9 -t %7" in tmux_calls, tmux_calls
assert "select-window -t %7" in tmux_calls, tmux_calls
assert "select-pane -t %7" in tmux_calls, tmux_calls
PY

pass "agent-activity CLI, hook integration, pidfd watcher, and focus routing work cleanly"

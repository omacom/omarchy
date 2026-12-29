#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "shell idle power test"

qml_fixture_scratch

# Provision a tiny valid PNG wallpaper in the fixture's isolated HOME so
# Background.qml decodes a real still and reaches base.ready === true.
mkdir -p "$QML_FIXTURE_TMP/home/.local/state/omarchy/current"
python3 - "$QML_FIXTURE_TMP/wallpaper.png" <<'PY'
import struct, sys, zlib

def chunk(tag, data):
    return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", zlib.crc32(tag + data) & 0xffffffff)

w, h = 16, 16
raw = b"".join(b"\x00" + b"\x22\x44\x66\xff" * w for _ in range(h))
png = (
    b"\x89PNG\r\n\x1a\n"
    + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 6, 0, 0, 0))
    + chunk(b"IDAT", zlib.compress(raw))
    + chunk(b"IEND", b"")
)
with open(sys.argv[1], "wb") as fh:
    fh.write(png)
PY
ln -sfn "$QML_FIXTURE_TMP/wallpaper.png" "$QML_FIXTURE_TMP/home/.local/state/omarchy/current/background"

# Stub omarchy-bar for Bar.qml startup blur sync.
printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/omarchy-bar"
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-bar"

# Create stub commands that record each background poll invocation.
# When invoked with --force, wait on OMARCHY_TEST_RELEASE_GATE (created by the
# fixture only AFTER sessionLocked = true and baseline capture) so finishUpdate()
# is guaranteed to run while locked even under arbitrary VM scheduling stalls.
cat >"$QML_FIXTURE_TMP/bin/omarchy-agent-usage-update" <<'SH'
#!/bin/bash
printf 'run %s\n' "$*" >>"$OMARCHY_TEST_AGENTS_LOG"
if [[ "$*" == *"--force"* ]]; then
  printf 'agents update start\n' >>"$OMARCHY_TEST_ACTIONS_LOG"
  for _ in $(seq 1 200); do
    [[ -e "$OMARCHY_TEST_RELEASE_GATE" ]] && break
    sleep 0.05
  done
  printf 'agents update done\n' >>"$OMARCHY_TEST_ACTIONS_LOG"
fi
exit 0
SH
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-agent-usage-update"

# Wrap find so we can observe rescanAgents() invocations while locked.
real_find=$(command -v find)
cat >"$QML_FIXTURE_TMP/bin/find" <<SH
#!/bin/bash
printf 'find %s\n' "\$*" >>"\$OMARCHY_TEST_FIND_LOG"
exec "$real_find" "\$@"
SH
chmod +x "$QML_FIXTURE_TMP/bin/find"

# Hold dropbox-cli stop/start on OMARCHY_TEST_RELEASE_GATE so controlProcess.onExited
# is guaranteed to land after sessionLocked becomes true.
cat >"$QML_FIXTURE_TMP/bin/dropbox-cli" <<'SH'
#!/bin/bash
printf 'dropbox-cli %s start\n' "$*" >>"$OMARCHY_TEST_ACTIONS_LOG"
for _ in $(seq 1 200); do
  [[ -e "$OMARCHY_TEST_RELEASE_GATE" ]] && break
  sleep 0.05
done
printf 'dropbox-cli %s done\n' "$*" >>"$OMARCHY_TEST_ACTIONS_LOG"
exit 0
SH
chmod +x "$QML_FIXTURE_TMP/bin/dropbox-cli"

cat >"$QML_FIXTURE_TMP/bin/tailscale" <<'SH'
#!/bin/bash
if [[ ${1:-} == "status" ]]; then
  printf '%s\n' "$*" >>"$OMARCHY_TEST_TAILSCALE_LOG"
  printf '{"BackendState":"Running","AuthURL":"","Self":{"HostName":"test-host","DNSName":"test-host.tail.ts.net.","TailscaleIPs":["100.64.0.1"],"UserID":1}}\n'
  exit 0
fi
if [[ ${1:-} == "down" || ${1:-} == "switch" ]]; then
  printf 'tailscale %s start\n' "$*" >>"$OMARCHY_TEST_ACTIONS_LOG"
  for _ in $(seq 1 200); do
    [[ -e "$OMARCHY_TEST_RELEASE_GATE" ]] && break
    sleep 0.05
  done
  printf 'tailscale %s done\n' "$*" >>"$OMARCHY_TEST_ACTIONS_LOG"
  exit 0
fi
exit 0
SH
chmod +x "$QML_FIXTURE_TMP/bin/tailscale"

# Dropbox Service.qml invokes python3 <omarchyPath>/shell/plugins/panels/dropbox/status.py.
dropbox_root="$QML_FIXTURE_TMP/dropbox-root"
mkdir -p "$dropbox_root/shell/plugins/panels/dropbox"
cat >"$dropbox_root/shell/plugins/panels/dropbox/status.py" <<'PY'
import json, os, sys
log_path = os.environ["OMARCHY_TEST_DROPBOX_LOG"]
with open(log_path, "a", encoding="utf-8") as fh:
    fh.write(" ".join(sys.argv[1:]) + "\n")
print(json.dumps({
    "ok": True,
    "installed": True,
    "running": True,
    "authenticated": True,
    "statusText": "Up to date",
    "accountPath": "/tmp/Dropbox",
    "plan": "Basic",
    "statusOnly": "--status-only" in sys.argv,
    "files": []
}))
PY

export OMARCHY_TEST_AGENTS_LOG="$QML_FIXTURE_TMP/agents.log"
export OMARCHY_TEST_FIND_LOG="$QML_FIXTURE_TMP/find.log"
export OMARCHY_TEST_DROPBOX_LOG="$QML_FIXTURE_TMP/dropbox.log"
export OMARCHY_TEST_TAILSCALE_LOG="$QML_FIXTURE_TMP/tailscale.log"
export OMARCHY_TEST_ACTIONS_LOG="$QML_FIXTURE_TMP/actions.log"
export OMARCHY_TEST_RELEASE_GATE="$QML_FIXTURE_TMP/release-gate"
export OMARCHY_TEST_DROPBOX_ROOT="$dropbox_root"

run_qml_fixture shell-idle-power "background polling timers and FrameAnimations pause on sessionLocked and resume cleanly on unlock" Ui Commons services

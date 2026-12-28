#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "shell idle power test"

qml_fixture_scratch

# Create stub commands that record each background poll invocation.
cat >"$QML_FIXTURE_TMP/bin/omarchy-agent-usage-update" <<'SH'
#!/bin/bash
printf 'run %s\n' "$*" >>"$OMARCHY_TEST_AGENTS_LOG"
exit 0
SH
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-agent-usage-update"

cat >"$QML_FIXTURE_TMP/bin/tailscale" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_TAILSCALE_LOG"
if [[ ${1:-} == "status" ]]; then
  printf '{"BackendState":"Running","AuthURL":"","Self":{"HostName":"test-host","DNSName":"test-host.tail.ts.net.","TailscaleIPs":["100.64.0.1"],"UserID":1}}\n'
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
export OMARCHY_TEST_DROPBOX_LOG="$QML_FIXTURE_TMP/dropbox.log"
export OMARCHY_TEST_TAILSCALE_LOG="$QML_FIXTURE_TMP/tailscale.log"
export OMARCHY_TEST_DROPBOX_ROOT="$dropbox_root"

run_qml_fixture shell-idle-power "background polling timers and FrameAnimations pause on sessionLocked and resume cleanly on unlock" Ui Commons services

#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The plugin's JS modules, plus Service.qml's admission, close and replay
# functions run against a fake ListModel and fake senders.
require_command node

if output=$(node "$SHELL_TEST_DIR/notifications/logic.cjs" 2>&1); then
  pass "notification logic holds its policies"
else
  fail "notification logic holds its policies" "$output"
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

service="$ROOT/shell/plugins/notifications/Service.qml"
state_store="$ROOT/shell/plugins/notifications/StateStore.qml"
surface="$ROOT/shell/plugins/notifications/NotificationSurface.qml"

# The startup step that makes the state directory, run as the service runs
# it, on a scratch HOME. It must keep the current files, replace a symlinked
# one rather than write through it, and leave the directory and the files the
# shell writes private.
prepare=$(node -e '
  const source = require("node:fs").readFileSync(process.argv[1], "utf8")
  const m = source.match(/id: storePrepare\s+command: \["bash", "-c",([^]*?),\s*"omarchy-notifications-state"/)
  process.stdout.write(require("node:vm").runInNewContext(m[1]))
' "$state_store")
state="$tmp/.local/state/omarchy/notifications"
mkdir -p "$state" "$tmp/outside"
touch "$tmp/outside/keep.json"
echo '[{"key":"n2"}]' >"$state/history.json"
chmod 644 "$state/history.json"
ln -s "$tmp/outside/keep.json" "$state/quiet.json"
bash -c "$prepare" omarchy-notifications-state "$state" || fail "the state directory is prepared"
left=$(cd "$state" && find . | sort | tr '\n' ' ')
[[ $left == ". ./history.json ./live.json ./quiet.json " ]] || fail "the state files are made" "$left"
[[ -f $tmp/outside/keep.json && $(cat "$state/history.json") == '[{"key":"n2"}]' && ! -L $state/quiet.json && ! -s $state/quiet.json ]] ||
  fail "current state is kept and a symlinked state file replaced"
[[ $(stat -c %a "$state" "$state/live.json" "$state/history.json" "$state/quiet.json" | tr '\n' ' ') == "700 600 600 600 " ]] ||
  fail "the state directory and its files are private"
pass "the state directory is prepared"

# Keybindings and commands call the notifications IPC target by method name.
# Every name they use must be one the service declares, or the key fires into
# "target not found".
declared=$(sed -n '/target: "notifications"/,/^  }/p' "$service" | grep -oE '^    function [A-Za-z]+' | awk '{print $2}' | sort -u)
used=$(
  {
    sed -nE 's/^ipc notifications\.([A-Za-z]+)$/\1/p' "$ROOT/default/omarchy/shortcuts"
    grep -rhoE 'ipc = "notifications\.[A-Za-z]+"' "$ROOT/default/hypr" | sed -E 's/.*notifications\.([A-Za-z]+)"/\1/'
    grep -rhoE 'omarchy-shell( -q)? notifications [A-Za-z]+' "$ROOT/bin" "$ROOT/install" "$ROOT/migrations" | awk '{print $NF}'
  } | sort -u
)
missing=$(comm -13 <(echo "$declared") <(echo "$used"))
[[ -z $missing ]] || fail "every notifications IPC method callers use is declared" "missing: $missing"
pass "every notifications IPC method callers use is declared"

# While startup-cover.qml holds WlrLayer.Overlay on boot, the notification
# surface must sit below it on WlrLayer.Top and promote to WlrLayer.Overlay
# once bootIntro.startupPending clears.
layers=$(node -e '
  const source = require("node:fs").readFileSync(process.argv[1], "utf8")
  const expr = source.match(/id: surface\n[^]*?WlrLayershell\.layer: (.+(?:\n\s+\?.+)?)/)[1]
  const layer = shell => require("node:vm").runInNewContext(expr, { host: { shell }, WlrLayer: { Top: "Top", Overlay: "Overlay" } })
  console.log([{ bootIntro: { startupPending: true } }, { bootIntro: { startupPending: false } }, {}, null].map(layer).join(" "))
' "$surface")
[[ $layers == "Top Overlay Overlay Overlay" ]] || fail "notifications sit below the boot startup cover until reveal finishes" "$layers"
pass "notifications sit below the boot startup cover until reveal finishes"

# Reload the real Toast image as a change in device pixel ratio would. Qt's
# DPR walk may still hold its effect sibling, so it must survive Loading.
require_quickshell "notification image reload"
qml_fixture_scratch
trap 'rm -rf "$tmp"; qml_fixture_cleanup' EXIT
# Style reads rounding asynchronously, including after config reloads. Give
# this fixture a fixed rounded theme rather than racing the real desktop.
cat >"$QML_FIXTURE_TMP/bin/hyprctl" <<'STUB'
#!/bin/bash
if [[ $* == "-j --batch getoption decoration:rounding ;"* ]]; then
  printf '%s\n\n' '{"option":"decoration:rounding","int":8}' '{"option":"general:gaps_out","css":"8 8 8 8"}' '{"option":"animations:enabled","bool":true}'
else
  exec /usr/bin/hyprctl "$@"
fi
STUB
chmod +x "$QML_FIXTURE_TMP/bin/hyprctl"
image="$QML_FIXTURE_TMP/photo.svg"
printf '<svg xmlns="http://www.w3.org/2000/svg" width="200" height="200"><rect width="200" height="200" fill="red"/></svg>' >"$image"
OMARCHY_NOTIFICATION_TEST_IMAGE="$image" run_qml_fixture notification-image-layer "notification image keeps its effect through a reload" Ui Commons plugins

if ! command -v dbus-run-session >/dev/null 2>&1; then
  skip "dbus-run-session not installed; skipping notification QML binding-loop test"
  exit 0
fi

# Keep the fixture's notification server off the desktop session bus.
quickshell() { exec dbus-run-session -- quickshell "$@"; }
run_qml_fixture notifications-layout "notification deck QML layout invariants hold" Ui Commons
unset -f quickshell

if grep -q 'Binding loop detected' "$QML_FIXTURE_LOG"; then
  grep -A 1 'Binding loop detected' "$QML_FIXTURE_LOG" >&2
  fail "notification deck avoids placements and layout binding loops"
fi
pass "notification deck avoids placements and layout binding loops"

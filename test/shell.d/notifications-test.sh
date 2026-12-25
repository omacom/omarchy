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

# The startup step that makes the state directory, run as the service runs
# it, on a scratch HOME. It must keep the current files, replace a symlinked
# one rather than write through it, and leave the directory and the files the
# shell writes private.
prepare=$(node -e '
  const source = require("node:fs").readFileSync(process.argv[1], "utf8")
  const m = source.match(/id: storePrepare\s+command: \["bash", "-c",([^]*?),\s*"omarchy-notifications-state"/)
  process.stdout.write(require("node:vm").runInNewContext(m[1]))
' "$service")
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
  const layer = shell => require("node:vm").runInNewContext(expr, { service: { shell }, WlrLayer: { Top: "Top", Overlay: "Overlay" } })
  console.log([{ bootIntro: { startupPending: true } }, { bootIntro: { startupPending: false } }, {}, null].map(layer).join(" "))
' "$service")
[[ $layers == "Top Overlay Overlay Overlay" ]] || fail "notifications sit below the boot startup cover until reveal finishes" "$layers"
pass "notifications sit below the boot startup cover until reveal finishes"

# Suppressing toasts through setToastsSuppressed keeps track of claims per
# owner plugin id, hides the surface, and releases keyboard mode.
suppressed=$(node -e '
  const source = require("node:fs").readFileSync(process.argv[1], "utf8")
  const fnMatch = source.match(/function setToastsSuppressed\(ownerId, suppressed\) \{[^]*?\n  \}/)
  const kbdStartMatch = source.match(/function startKeyboard\(key\) \{[^]*?\n  \}/)
  const visExpr = source.match(/id: surface\n[^]*?visible: (.+)/)[1]
  const showExpr = source.match(/id: surface\n[^]*?readonly property bool showingNotifications: (.+)/)[1]
  const kbdExpr = source.match(/id: surface\n[^]*?readonly property bool takesKeyboard: (.+)/)[1]
  let stopped = 0
  const ctx = {
    toastSuppressors: {},
    get toastsSuppressed() { return Object.keys(this.toastSuppressors).length > 0 },
    stopKeyboard() { stopped++ },
    keyboardOrder: () => ["n1"],
    selectCard: () => true,
    keyboardIdle: { restart() {} },
    showsOn: () => true,
    keyboardMode: true,
    targetDisplayName: "DP-1",
  }
  const vm = require("node:vm")
  vm.runInNewContext(fnMatch[0] + "\n" + kbdStartMatch[0] + "; globalThis.set = setToastsSuppressed; globalThis.startKbd = startKeyboard;", ctx)
  const evalSurface = () => ({
    vis: vm.runInNewContext(visExpr, { service: ctx, stepAside: false, hasSomethingToShow: true }),
    show: vm.runInNewContext(showExpr, { service: ctx, modelData: { name: "DP-1" } }),
    kbd: vm.runInNewContext(kbdExpr, { service: ctx, modelData: { name: "DP-1" } }),
  })
  const before = evalSurface()
  ctx.set("acme.bar", true)
  const kbdWhileSuppressed = ctx.startKbd("n1")
  const during = evalSurface()
  ctx.set("other.bar", false)
  const stillHeld = ctx.toastsSuppressed
  ctx.set("acme.bar", false)
  const kbdAfterRelease = ctx.startKbd("n1")
  const after = evalSurface()
  console.log(JSON.stringify({ before, during, kbdWhileSuppressed, stillHeld, kbdAfterRelease, after, stopped }))
' "$service")
expected='{"before":{"vis":true,"show":true,"kbd":true},"during":{"vis":false,"show":false,"kbd":false},"kbdWhileSuppressed":false,"stillHeld":true,"kbdAfterRelease":true,"after":{"vis":true,"show":true,"kbd":true},"stopped":1}'
[[ $suppressed == "$expected" ]] || fail "toast suppression hides surface, tracks owners, and releases keyboard mode" "$suppressed"
pass "toast suppression hides surface, tracks owners, and releases keyboard mode"

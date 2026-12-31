#!/bin/bash
# omarchy:exclusive

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# 1. bin/omarchy-vm dispatches directly to omamox when present and fails with
#    an actionable hint when omamox is not in PATH (independent of host state).
mock_bin="$tmp/bin"
empty_bin="$tmp/empty"
mkdir -p "$mock_bin" "$empty_bin"
ln -s "$ROOT/bin/omarchy-cmd-missing" "$empty_bin/"
cat >"$mock_bin/omamox" <<'SH'
#!/bin/bash
printf '<%s>' "$@"
SH
chmod +x "$mock_bin/omamox"

out=$(PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy" vm ssh demo -- echo "a b")
[[ $out == "<ssh><demo><--><echo><a b>" ]] || fail "omarchy-vm forwards arguments to omamox" "$out"

if PATH="$empty_bin" /bin/bash "$ROOT/bin/omarchy-vm" ls >"$tmp/out" 2>"$tmp/err"; then
  fail "omarchy-vm must fail when omamox is missing from PATH"
fi
grep -q "omarchy pkg add omamox" "$tmp/err" || fail "omarchy-vm prints install hint when omamox is missing" "$(<"$tmp/err")"
pass "omarchy-vm dispatches to omamox and diagnoses missing installs cleanly"

# 2. shell/plugins/panels/vm/Model.js status parsing and formatting.
node - "$ROOT/shell/plugins/panels/vm/Model.js" <<'NODE'
const m = require(process.argv[2]);
const service = require('fs').readFileSync(process.env.ROOT + '/shell/plugins/panels/vm/Service.qml', 'utf8');
const root = { _pendingOpenArgs: null, refresh() {} };
const ctx = { root, checkedInstall: false };
require('vm').runInNewContext(service.match(/function openApp\([^)]*\) \{[\s\S]*?\n  \}/)[0], ctx);
if (!ctx.openApp(['--new']) || ctx.openApp([]) || root._pendingOpenArgs[0] !== '--new') {
  throw new Error('a second launch displaced the pending new VM request');
}

const meta = m.headerMeta(true, true, true, 1, 2, { memUsedBytes: 18 * 1024 ** 3, memTotalBytes: 64 * 1024 ** 3 });
if (!meta.includes('1 running') || !meta.includes('18G / 64G')) {
  throw new Error('unexpected headerMeta: ' + meta);
}
const localized = m.headerMeta(true, true, true, 0, 3, null, null,
  (key, n) => key === 'vm.instanceCount' && n === 3 ? 'VMs (%1)' : '', n => '[' + n + ']');
if (localized !== 'VMs ([3])') throw new Error('untranslated count: ' + localized);

const sub = m.vmSubtitle({ mode: 'tiny', running: true, memRssBytes: 1024 * 1024 * 1024 });
if (!sub.includes('Tiny')) {
  throw new Error('unexpected vmSubtitle: ' + sub);
}
const parsed = m.parsePanelStatus(JSON.stringify({
  daemon_running: true,
  has_base_image: true,
  vms: [{ name: 'tiny-1', state: 'running', mode: 'tiny' }],
  pool: { target: 1, ready: 1, warming: 0 },
  host: { mem_used_bytes: 1024, mem_total_bytes: 2048 },
}));
if (!parsed.ok || parsed.runningCount !== 1 || parsed.vms.length !== 1) {
  throw new Error('unexpected parsePanelStatus: ' + JSON.stringify(parsed));
}

// Missing base image hint prompts pulling Omarchy Cloud rather than dead text.
const hint = m.scratchHint(true, true, false, 'Gone when closed');
if (hint !== 'Pull Omarchy Cloud') {
  throw new Error('unexpected missing-image scratchHint: ' + hint);
}

// Service.qml auto-starts omamox.service at most once when panelOpen && installed && !daemonRunning,
// and never while panelOpen is false.
const autoStartFn = service.match(/function maybeAutoStartDaemon\(\) \{[\s\S]*?\n  \}/)[0];
const daemonStartProcess = { running: false, command: [] };
const asCtx = { panelOpen: false, installed: true, daemonRunning: false, _autoStartAttempted: false, daemonStartProcess };
require('vm').runInNewContext(autoStartFn, asCtx);
asCtx.maybeAutoStartDaemon();
if (daemonStartProcess.running || asCtx._autoStartAttempted) {
  throw new Error('must not auto-start daemon while panel is closed');
}
asCtx.panelOpen = true;
asCtx.maybeAutoStartDaemon();
if (!daemonStartProcess.running || !asCtx._autoStartAttempted) {
  throw new Error('expected auto-start attempt when panel opens with daemon offline');
}
daemonStartProcess.running = false;
daemonStartProcess.command = [];
asCtx.maybeAutoStartDaemon();
if (daemonStartProcess.running) {
  throw new Error('expected at most one daemon auto-start attempt');
}

// Service.qml openApp(['--templates']) launches omamox-app --templates when GUI is installed,
// and falls back to pulling omarchy-cloud in terminal when only CLI is installed.
const openAppSrc = service.match(/function openApp\([^)]*\) \{[\s\S]*?\n  \}/)[0];
let ranGui = null;
const guiCtx = {
  root: { _pendingOpenArgs: null, refresh() {} },
  checkedInstall: true, appInstalled: true, appBin: '/usr/bin/omamox-app',
  installed: true, omamoxBin: '/usr/bin/omamox', daemonRunning: true, lastError: '',
  Util: { execArgv(argv) { ranGui = argv; } },
  kickSettle() {}
};
require('vm').runInNewContext(openAppSrc, guiCtx);
if (!guiCtx.openApp(['--templates']) || JSON.stringify(ranGui) !== JSON.stringify(['/usr/bin/omamox-app', '--templates'])) {
  throw new Error('expected omamox-app --templates launch, got: ' + JSON.stringify(ranGui));
}

let ranTerm = null;
const cliCtx = {
  root: { _pendingOpenArgs: null, refresh() {} },
  checkedInstall: true, appInstalled: false, appBin: '',
  installed: true, omamoxBin: '/usr/bin/omamox', daemonRunning: true, lastError: '',
  I18n: { t(k) { return k; } },
  execInTerminal(argv) { ranTerm = argv; },
  showActionStatus() {},
  kickSettle() {}
};
require('vm').runInNewContext(openAppSrc, cliCtx);
if (!cliCtx.openApp(['--templates']) || JSON.stringify(ranTerm) !== JSON.stringify(['/usr/bin/omamox', 'image', 'pull', 'omarchy-cloud'])) {
  throw new Error('expected CLI terminal pull fallback, got: ' + JSON.stringify(ranTerm));
}
NODE
pass "omarchy.vm Model.js parsing, auto-start, and no-image actions work cleanly"

# Removing the widget destroys the same per-screen panel as unplugging its display.
require_quickshell "VM command lifetime"
if [[ ${OMARCHY_TEST_HEADLESS_ACTIVE:-} != "1" && ${OMARCHY_TEST_USE_LIVE_COMPOSITOR:-} != "1" ]]; then
  skip "VM panel keys require a private compositor or the disposable test VM"
  exit 0
fi
setup_scratch_shell
trap 'scratch_shell_cleanup; rm -rf "$tmp"' EXIT
# A cloned bar can load the widget but has no access to the shell's private services.
clone="$SCRATCH_HOME/.config/omarchy/plugins/test.bar"
mkdir -p "$clone" "$SCRATCH_HOME/.local/state/omarchy/current"
cp -a "$ROOT/shell/plugins/bar/." "$clone/"
jq '.id = "test.bar" | .omarchy.clonedFrom = "omarchy.bar"' "$ROOT/shell/plugins/bar/manifest.json" >"$clone/manifest.json"
echo '{"version":1,"bar":{"id":"test.bar","layout":{"right":[{"id":"omarchy.vm"}]}}}' >"$SCRATCH_HOME/.config/omarchy/shell.json"
ln -s "$ROOT/icon.png" "$SCRATCH_HOME/.local/state/omarchy/current/background"
mkfifo "$SCRATCH_HOME/events" "$SCRATCH_HOME/release"
exec {events}<>"$SCRATCH_HOME/events"
exec {release}<>"$SCRATCH_HOME/release"
cat >"$SCRATCH_BIN/omamox" <<'SH'
#!/bin/bash
case "$*" in
  panel-status)
    state=paused
    [[ -e $HOME/resumed ]] && state=running
    printf '{"daemon_running":true,"has_base_image":true,"vms":[{"name":"nap","state":"%s"},{"name":"demo","state":"stopped"}]}\n' "$state"
    ;;
  'resume nap') touch "$HOME/resumed" ;;
  'start demo')
    echo pending >"$HOME/events"
    read -r -t 10 <"$HOME/release" && echo finished >"$HOME/events"
    ;;
esac
SH
chmod +x "$SCRATCH_BIN/omamox"
ln -s omamox "$SCRATCH_BIN/omamox-app"

OMARCHY_STARTUP_NO_INTRO=1 start_scratch_shell
wait_scratch_shell
for _ in {1..60}; do
  scratch_ipc omarchy.vm status >/dev/null 2>&1 && break
  sleep 0.05
done
scratch_ipc omarchy.vm open || fail "VM panel is available on a cloned bar" "$(<"$SCRATCH_LOG")"
wait_scratch_layer omarchy-keyboard-panel mapped || fail "VM panel opens"
scratch_ipc shell listPlugins | jq -e 'any(.[]; .id == "test.bar" and .active)' >/dev/null ||
  fail "VM panel opened without the cloned bar" "$(<"$SCRATCH_LOG")"
wait_vm_status() {
  for _ in {1..60}; do
    [[ $(scratch_ipc omarchy.vm status) == "$1" ]] && return 0
    sleep 0.05
  done
  return 1
}
wait_vm_status "Idle" || fail "VM panel loads the paused and stopped VMs"
wtype -k Down -k Down -k Return
wait_vm_status "Running: 1" || fail "Resume reaches omamox for the paused VM"
wtype -k Down -k Return
read -r -t 3 -u "$events" && [[ $REPLY == "pending" ]] || fail "Start reaches omamox"
[[ $(scratch_ipc shell setPluginEnabled omarchy.vm false) == "ok" ]] || fail "remove VM widget"
wait_scratch_layer omarchy-keyboard-panel absent || fail "removing the widget dismisses its panel"
echo release >&"$release"
read -r -t 3 -u "$events" && [[ $REPLY == "finished" ]] || fail "Start survives destruction of its VM panel"
pass "Start survives destruction of its VM panel"

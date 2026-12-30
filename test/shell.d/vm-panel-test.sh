#!/bin/bash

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

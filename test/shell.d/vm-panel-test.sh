#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# 1. bin/omarchy-vm dispatches directly to omamox when present and errors cleanly when missing.
mock_bin="$tmp/bin"
mkdir -p "$mock_bin"
cat >"$mock_bin/omamox" <<'SH'
#!/bin/bash
printf 'omamox:%s\n' "$*"
SH
chmod +x "$mock_bin/omamox"

out=$(PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-vm" ls --json)
[[ $out == "omamox:ls --json" ]] || fail "omarchy-vm forwards arguments to omamox" "$out"

if PATH="/usr/bin:/bin" "$ROOT/bin/omarchy-vm" ls >"$tmp/out" 2>"$tmp/err"; then
  if ! command -v omamox >/dev/null 2>&1; then
    fail "omarchy-vm must fail when omamox is missing"
  fi
elif ! grep -q "omamox is not installed" "$tmp/err"; then
  fail "omarchy-vm reports a clear install hint when omamox is missing" "$(<"$tmp/err")"
fi
pass "omarchy-vm dispatches to omamox and diagnoses missing installs cleanly"

# 2. shell/plugins/panels/vm manifest & Model.js contract.
manifest="$ROOT/shell/plugins/panels/vm/manifest.json"
jq -e '
  .id == "omarchy.vm"
  and (.kinds | index("bar-widget") != null)
  and .entryPoints.barWidget == "Panel.qml"
  and .barWidget.allowMultiple == false
' "$manifest" >/dev/null || fail "omarchy.vm manifest.json must satisfy bar-widget plugin schema"

node - "$ROOT/shell/plugins/panels/vm/Model.js" <<'NODE'
const fs = require('fs');
const vm = require('vm');
const code = fs.readFileSync(process.argv[2], 'utf8').replace(/^\.pragma\s+library\s*$/m, '');
const ctx = {};
vm.runInNewContext(code + '\nthis.__exports = { headerMeta, vmSubtitle, parsePanelStatus };', ctx);
const m = ctx.__exports;

const meta = m.headerMeta(true, true, true, 1, 2, { memUsedBytes: 18 * 1024 ** 3, memTotalBytes: 64 * 1024 ** 3 });
if (!meta.includes('1 running') || !meta.includes('18G / 64G')) {
  throw new Error('unexpected headerMeta: ' + meta);
}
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
NODE
pass "omarchy.vm manifest and Model.js pass contract checks"

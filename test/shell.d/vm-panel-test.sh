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
pass "omarchy.vm Model.js parsing and formatting work cleanly"

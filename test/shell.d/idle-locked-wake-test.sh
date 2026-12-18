#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const idleQml = fs.readFileSync(path.join(root, 'shell/plugins/services/idle/Service.qml'), 'utf8')
const cancelFn = idleQml.match(/function cancelIdleCycle\(reason\) \{[\s\S]*?\n  \}/)[0]
const ctx = {}
require('vm').runInNewContext(`
const commands = []
function logEvent() {}
const screensaverTimer = { stop() {} }
const lockTimer = { stop() {} }
const screensaverLaunchGraceTimer = { stop() {} }
const wakeProcess = {}
function runProcess(_process, _name, command) { commands.push(command) }
const root = { idledThisCycle: true, screensaverStartedThisCycle: true }
${cancelFn}
cancelIdleCycle('activity')
this.commands = commands
`, ctx)
assertEqual(ctx.commands.length, 1, 'leaving idle wakes once')
assert(
  ctx.commands[0].includes('omarchy-shell lock wake') && ctx.commands[0].includes('omarchy-system-wake'),
  'a locked session is woken through the lock service, with the display wake as fallback'
)
JS

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
mock="$tmpdir/bin"
mkdir -p "$mock"
log="$tmpdir/calls"
cat >"$mock/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$CALL_LOG"
if [[ ${LOCK_WAKE_REPLY+x} ]]; then printf '%s\n' "$LOCK_WAKE_REPLY"; else exit 1; fi
SH
cat >"$mock/omarchy-system-wake" <<'SH'
#!/bin/bash
printf '%s\n' system-wake >>"$CALL_LOG"
SH
chmod +x "$mock"/*

wake_command='reply=$(omarchy-shell lock wake 2>/dev/null || true); [[ $reply == ok ]] || omarchy-system-wake'

: >"$log"
PATH="$mock:$PATH" CALL_LOG="$log" LOCK_WAKE_REPLY=ok bash -c "$wake_command"
[[ $(grep -c '^lock wake$' "$log") == 1 ]] || fail "activity asks the lock service to wake" "$(<"$log")"
grep -q system-wake "$log" && fail "a locked wake does not also take the unlocked display path" "$(<"$log")"
pass "activity while locked re-arms the blank timer through lock wake"

: >"$log"
PATH="$mock:$PATH" CALL_LOG="$log" LOCK_WAKE_REPLY=unlocked bash -c "$wake_command"
grep -q system-wake "$log" || fail "an unlocked session still wakes the display" "$(<"$log")"
pass "activity while unlocked still runs omarchy-system-wake"

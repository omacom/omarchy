#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command lua

shortcuts="$ROOT/default/omarchy/shortcuts"

# Load the helpers and every default binding against a stub hl, and print one
# line per binding: "global <name>" for a global shortcut, "exec <command>" for
# a command, then its description.
list_bindings() {
  HOME="$(mktemp -d)" OMARCHY_PATH="$ROOT" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local function proxy()
  return setmetatable({}, {
    __index = function(self, key)
      local value = proxy()
      rawset(self, key, value)
      return value
    end,
    __call = function()
      return {}
    end,
  })
end

local dsp = proxy()
rawset(dsp, "global", function(name) return { global = name } end)
rawset(dsp, "exec_cmd", function(command) return { exec = command } end)

hl = setmetatable({
  dsp = dsp,
  bind = function(keys, dispatcher, opts)
    local kind, target = "other", ""
    if type(dispatcher) == "table" and dispatcher.global then
      kind, target = "global", dispatcher.global
    elseif type(dispatcher) == "table" and dispatcher.exec then
      kind, target = "exec", dispatcher.exec
    end
    print(kind .. "\t" .. target .. "\t" .. ((opts or {}).description or ""))
  end,
}, {
  __index = function()
    return function() return {} end
  end,
})

require("default.hypr.helpers")

o.bind("A", "listed menu", { menu = "theme" })
o.bind("B", "unlisted menu", { menu = "setup.power" })
o.bind("C", "listed panel", { panel = "omarchy.emojis" })
o.bind("D", "unlisted panel", { panel = "omarchy.wifiqr" })
o.bind("E", "listed audio", { audio = "raise" })
o.bind("F", "unlisted audio", { audio = "+1" })
o.bind("I", "listed brightness", { brightness = "raise" })
o.bind("G", "listed ipc", { ipc = "media.next" })
o.bind("H", "unlisted ipc", { ipc = "media.sourceNext" })
o.bind("J", "listed dotted ipc", { ipc = "omarchy.dock.apps" })
o.bind("K", "unlisted dotted ipc", { ipc = "omarchy.dock.refresh" })
o.bind("L", "listed panel_at", { panel_at = "right:1" })
o.bind("M", "unlisted panel_at", { panel_at = "left:9" })

for _, file in ipairs({ "utilities", "clipboard", "media" }) do
  dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bindings/" .. file .. ".lua")
end
LUA
}

bindings=$(list_bindings)

expect_binding() {
  local expected="$1"
  local message="$2"
  grep -Fxq "$expected" <<<"$bindings" || fail "$message: $(grep -F "$(cut -f3 <<<"$expected")" <<<"$bindings")"
}

expect_binding $'global\tomarchy:menu.theme\tlisted menu' "a listed menu route binds its global shortcut"
expect_binding $'exec\tomarchy-menu toggle \'setup.power\'\tunlisted menu' "an unlisted menu route falls back to the command"
expect_binding $'global\tomarchy:panel.omarchy.emojis\tlisted panel' "a listed panel binds its global shortcut"
expect_binding $'exec\tomarchy-shell shell toggle \'omarchy.wifiqr\'\tunlisted panel' "an unlisted panel falls back to the command"
expect_binding $'global\tomarchy:audio.raise\tlisted audio' "a listed volume key binds its global shortcut"
expect_binding $'exec\tomarchy-audio-output-volume \'+1\'\tunlisted audio' "an unlisted volume step falls back to the script"
expect_binding $'global\tomarchy:brightness.raise\tlisted brightness' "a listed brightness key binds its global shortcut"
expect_binding $'global\tomarchy:ipc.media.next\tlisted ipc' "a listed IPC call binds its global shortcut"
expect_binding $'exec\tomarchy-shell \'media\' \'sourceNext\'\tunlisted ipc' "an unlisted IPC call falls back to omarchy-shell"
expect_binding $'global\tomarchy:ipc.omarchy.dock.apps\tlisted dotted ipc' "a listed dotted IPC target binds its global shortcut"
expect_binding $'exec\tomarchy-shell \'omarchy.dock\' \'refresh\'\tunlisted dotted ipc' "an unlisted dotted IPC target splits target and method"
expect_binding $'global\tomarchy:panelAt.right:1\tlisted panel_at' "a listed positional bar panel binds its global shortcut"
expect_binding $'exec\tomarchy-shell -q shell togglePanelAt \'left\' \'9\'\tunlisted panel_at' "an unlisted positional bar panel falls back to omarchy-shell"
expect_binding $'global\tomarchy:ipc.notifications.keyboard\tControl notifications with the keyboard' "Super+Ctrl+comma reaches notifications.keyboard as a global shortcut"
expect_binding $'global\tomarchy:ipc.notifications.toggleDnd\tToggle silencing notifications' "Super+Ctrl+Alt+comma reaches notifications.toggleDnd as a global shortcut"
pass "shell bindings use global shortcuts only for what the shell registers"

# Every default binding that toggles a listed route or panel goes through its
# shortcut, and none toggles one through a command any more.
! grep -E $'^exec\t(omarchy-menu toggle|omarchy-shell shell toggle) ' <<<"$bindings" | grep -v $'\tunlisted ' ||
  fail "default bindings toggle menus and panels through global shortcuts"
# The helper quotes the fallback's arguments, so this matches the form it writes.
! grep -E $'^exec\tomarchy-shell \'media\' ' <<<"$bindings" | grep -v $'\tunlisted ' ||
  fail "default media keys reach the media service through global shortcuts"
pass "default bindings reach menus, panels and the media service through global shortcuts"

# The shell and the helpers both read this list, so every line is a kind and a target.
while IFS= read -r line; do
  [[ -z $line || $line == \#* ]] && continue
  [[ $line =~ ^(menu|panel|panelAt|audio|brightness|ipc)\ [^[:space:]]+$ ]] || fail "shortcuts lines are a kind and a target: $line"
  if [[ $line == ipc\ * ]]; then
    [[ $line =~ ^ipc\ (media|notifications|omarchy\.dock)\.[A-Za-z]+$ ]] || fail "ipc shortcuts name a mapped target and method: $line"
  elif [[ $line == panelAt\ * ]]; then
    [[ $line =~ ^panelAt\ (left|center|right):[1-9][0-9]*$ ]] || fail "panelAt shortcuts name a bar section and 1-based position: $line"
  fi
done <"$shortcuts"
pass "shortcuts lines name a kind and a target"

# Every default menu binding target is a real menu route.
run_node_test <<'JS'
const fs = require('fs')
const menu = requireFromRoot('shell/plugins/menu/MenuModel.js')
const entries = menu.parseMenuJsonc(fs.readFileSync(path.join(root, 'default/omarchy/omarchy-menu.jsonc'), 'utf8'))
const items = {}
const order = []
for (const entry of entries) { items[entry.id] = entry; order.push(entry.id) }
items.root = items.root || { id: 'root' }

const lines = fs.readFileSync(path.join(root, 'default/omarchy/shortcuts'), 'utf8').split('\n')
for (const line of lines) {
  const match = /^menu (\S+)$/.exec(line)
  if (!match) continue
  const route = match[1]
  assert(route === 'root' || items[menu.resolveRoute(items, order, route)], `shortcut menu route resolves: ${route}`)
}
JS
pass "every shortcut menu route resolves in the menu"

# Exercise ShortcutList under real Quickshell: removing the file and its parent
# directory (as pacman does during omarchy-dev -> omarchy) must keep registered
# shortcuts intact and re-arm the watcher once the file returns.
if command -v quickshell >/dev/null 2>&1; then
  require_command python3
  python3 <<'PY'
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import time

root = Path(os.environ['ROOT'])

def run_probe(initial_content, confirm_ms=50):
    td = tempfile.TemporaryDirectory(prefix='omarchy-shortcuts-watch-')
    tmp = Path(td.name)
    config = tmp / 'config'
    (config / 'services').mkdir(parents=True)
    (config / 'services/ShortcutList.qml').symlink_to(root / 'shell/services/ShortcutList.qml')
    (config / 'shell.qml').write_text((root / 'test/shell.d/fixtures/shell-shortcuts/shell.qml').read_text())
    for name in ('runtime', 'home', 'cache', 'state'):
        (tmp / name).mkdir(mode=0o700)

    shortcuts_dir = tmp / 'install/default/omarchy'
    shortcuts_file = shortcuts_dir / 'shortcuts'
    if initial_content is not None:
        shortcuts_dir.mkdir(parents=True)
        shortcuts_file.write_text(initial_content)
    result_file = tmp / 'result.json'
    log_file = tmp / 'quickshell.log'

    env = os.environ.copy()
    for key in ('WAYLAND_DISPLAY', 'HYPRLAND_INSTANCE_SIGNATURE', 'DISPLAY'):
        env.pop(key, None)
    env.update({
        'OMARCHY_TEST_SHORTCUTS_FILE': str(shortcuts_file),
        'OMARCHY_TEST_RESULT': str(result_file),
        'OMARCHY_TEST_CONFIRM_MS': str(confirm_ms),
        'XDG_RUNTIME_DIR': str(tmp / 'runtime'),
        'HOME': str(tmp / 'home'),
        'XDG_CONFIG_HOME': str(tmp / 'home/.config'),
        'XDG_CACHE_HOME': str(tmp / 'cache'),
        'XDG_STATE_HOME': str(tmp / 'state'),
        'QT_QPA_PLATFORM': 'offscreen',
        'QT_QPA_PLATFORMTHEME': '',
        'QT_STYLE_OVERRIDE': 'Fusion',
        'QT_QUICK_BACKEND': 'software',
    })

    log = log_file.open('w')
    proc = subprocess.Popen(['quickshell', '--no-color', '-p', str(config)],
                            env=env, stdout=log, stderr=subprocess.STDOUT)
    return td, shortcuts_dir, shortcuts_file, result_file, log_file, log, proc

def wait_for(proc, result_file, log_file, predicate, label):
    deadline = time.monotonic() + 5
    latest = None
    while time.monotonic() < deadline:
        if result_file.exists():
            try:
                latest = json.loads(result_file.read_text())
            except (OSError, ValueError):
                pass
            if latest and predicate(latest):
                return latest
        if proc.poll() is not None:
            break
        time.sleep(0.01)
    raise AssertionError(f'{label}: latest={latest!r}\n{log_file.read_text()}')

def write_atomic(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    staged = path.with_name(path.name + '.tmp')
    staged.write_text(text, encoding='utf-8')
    os.replace(staged, path)

def stop_probe(td, log, proc):
    try:
        if proc.poll() is None:
            proc.terminate()
            try:
                proc.wait(timeout=3)
            except subprocess.TimeoutExpired:
                proc.kill()
                proc.wait()
    finally:
        log.close()
        td.cleanup()

# Scenario 1: Parent directory and shortcuts file are deleted and atomically recreated
# (as pacman does during omarchy-dev -> omarchy). Wait explicitly for recovering=True
# after delete and recovering=False after recreate so the final edit proves the
# filesystem watcher itself re-armed with polling stopped. Use a 60s confirm window
# here so the transient-empty step never races cross-process scheduling.
initial_text = "menu root\nmenu apps\npanel omarchy.audio\n"
td, shortcuts_dir, shortcuts_file, result_file, log_file, log, proc = run_probe(initial_text, confirm_ms=60000)
try:
    initial = wait_for(proc, result_file, log_file,
                       lambda r: r['names'] == ['menu.root', 'menu.apps', 'panel.omarchy.audio'] and r['recovering'] is False,
                       'initial load')
    initial_changes = initial['changes']

    shutil.rmtree(shortcuts_dir)
    during_rm = wait_for(proc, result_file, log_file,
                         lambda r: r['recovering'] is True,
                         'enter recovery after directory delete')
    assert during_rm['names'] == ['menu.root', 'menu.apps', 'panel.omarchy.audio'], during_rm
    assert during_rm['minAfterLoad'] == 3, during_rm
    assert during_rm['changes'] == initial_changes, during_rm

    write_atomic(shortcuts_file, initial_text)
    recovered = wait_for(proc, result_file, log_file,
                         lambda r: r['recovering'] is False,
                         'exit recovery after atomic recreate')
    assert recovered['names'] == ['menu.root', 'menu.apps', 'panel.omarchy.audio'], recovered
    assert recovered['minAfterLoad'] == 3, recovered
    assert recovered['changes'] == initial_changes, recovered

    four_entry_text = initial_text + "panel omarchy.network\n"
    write_atomic(shortcuts_file, four_entry_text)
    after_edit = wait_for(proc, result_file, log_file,
                          lambda r: r['names'] == ['menu.root', 'menu.apps', 'panel.omarchy.audio', 'panel.omarchy.network'] and r['recovering'] is False,
                          'live update after directory recreate with polling stopped')
    assert after_edit['minAfterLoad'] == 3, after_edit
    assert after_edit['changes'] == initial_changes + 1, after_edit
    pre_transient_changes = after_edit['changes']

    # Verify directory delete, recovery, atomic recreate, and watcher re-arm
    # completed with zero warnings before exercising the chmod 000 inode case
    # (where Linux inotify_add_watch itself rejects a 000 file with EACCES).
    pre_chmod_log = log_file.read_text()
    assert not any(bad in pre_chmod_log for bad in ('Binding loop', 'TypeError', 'ReferenceError', 'WARN')), pre_chmod_log

    # Existing but unreadable file (chmod 000) must enter recovery rather than clearing.
    if os.geteuid() != 0:
        try:
            unreadable_stage = shortcuts_dir / 'shortcuts.unreadable'
            unreadable_stage.write_text(four_entry_text)
            os.chmod(unreadable_stage, 0)
            os.replace(unreadable_stage, shortcuts_file)
            unreadable_state = wait_for(proc, result_file, log_file,
                                        lambda r: r['recovering'] is True,
                                        'enter recovery for existing unreadable file')
            assert unreadable_state['names'] == ['menu.root', 'menu.apps', 'panel.omarchy.audio', 'panel.omarchy.network'], unreadable_state
            assert unreadable_state['changes'] == pre_transient_changes, unreadable_state
        finally:
            os.chmod(shortcuts_file, 0o644)
        after_unreadable = wait_for(proc, result_file, log_file,
                                    lambda r: r['recovering'] is False,
                                    'recover once unreadable file becomes readable again')
        assert after_unreadable['changes'] == pre_transient_changes, after_unreadable
        assert after_unreadable['confirmingShrink'] is False, after_unreadable

    # Transient empty replacement: wait deterministically for confirmingShrink=True,
    # then populate before confirmation fires; registrations must never drop.
    write_atomic(shortcuts_file, "")
    holding_empty = wait_for(proc, result_file, log_file,
                             lambda r: r['confirmingShrink'] is True,
                             'hold registrations while confirming transient empty file')
    assert holding_empty['names'] == ['menu.root', 'menu.apps', 'panel.omarchy.audio', 'panel.omarchy.network'], holding_empty
    assert holding_empty['changes'] == pre_transient_changes, holding_empty

    write_atomic(shortcuts_file, initial_text + "panel omarchy.network\npanel omarchy.power\n")
    after_transient_empty = wait_for(proc, result_file, log_file,
                                     lambda r: r['names'] == ['menu.root', 'menu.apps', 'panel.omarchy.audio', 'panel.omarchy.network', 'panel.omarchy.power'] and r['confirmingShrink'] is False,
                                     'transient empty followed by populated content')
    assert after_transient_empty['minAfterLoad'] == 3, after_transient_empty
    assert after_transient_empty['changes'] == pre_transient_changes + 1, after_transient_empty
    assert after_transient_empty['confirmCount'] == 1, after_transient_empty

    log_text = log_file.read_text()
    unexpected_lines = [
        line for line in log_text.splitlines()
        if any(bad in line for bad in ('Binding loop', 'TypeError', 'ReferenceError', 'WARN'))
        and not (f'inotify_add_watch({shortcuts_file}) failed: (Permission denied)' in line)
    ]
    assert not unexpected_lines, '\n'.join(unexpected_lines)
finally:
    stop_probe(td, log, proc)

# Scenario 2: An intentionally emptied file passes through shrink confirmation
# (recorded synchronously by the fixture as confirmCount >= 1) and then clears
# once confirmed, with no cross-process timing race.
td, shortcuts_dir, shortcuts_file, result_file, log_file, log, proc = run_probe(initial_text, confirm_ms=50)
try:
    wait_for(proc, result_file, log_file,
             lambda r: r['names'] == ['menu.root', 'menu.apps', 'panel.omarchy.audio'] and r['recovering'] is False,
             'initial load for intentional empty')
    write_atomic(shortcuts_file, "")
    after_intentional_empty = wait_for(proc, result_file, log_file,
                                       lambda r: r['names'] == [] and r['confirmingShrink'] is False and r['recovering'] is False and r['confirmCount'] >= 1,
                                       'intentional empty file confirms then clears')
    assert after_intentional_empty['names'] == [], after_intentional_empty

    log_text = log_file.read_text()
    assert not any(bad in log_text for bad in ('Binding loop', 'TypeError', 'ReferenceError', 'WARN')), log_text
finally:
    stop_probe(td, log, proc)

# Scenario 3: Shortcuts file is absent at startup, crosses fastRetryLimit into slow
# backoff (asserted via activeRetryInterval), arrives atomically, and live edits follow.
td, shortcuts_dir, shortcuts_file, result_file, log_file, log, proc = run_probe(None)
try:
    wait_for(proc, result_file, log_file,
             lambda r: r['names'] == [] and r['recovering'] is True and r['activeRetryInterval'] == 80,
             'transition to slow backoff while file is absent at startup')
    write_atomic(shortcuts_file, initial_text)
    loaded = wait_for(proc, result_file, log_file,
                      lambda r: r['names'] == ['menu.root', 'menu.apps', 'panel.omarchy.audio'] and r['recovering'] is False and r['activeRetryInterval'] == 40,
                      'delayed initial arrival resets backoff and stops recovery')
    assert loaded['minAfterLoad'] == 3, loaded

    write_atomic(shortcuts_file, initial_text + "panel omarchy.power\n")
    wait_for(proc, result_file, log_file,
             lambda r: r['names'] == ['menu.root', 'menu.apps', 'panel.omarchy.audio', 'panel.omarchy.power'] and r['recovering'] is False,
             'live update after delayed arrival')

    log_text = log_file.read_text()
    assert not any(bad in log_text for bad in ('Binding loop', 'TypeError', 'ReferenceError', 'WARN')), log_text
finally:
    stop_probe(td, log, proc)
PY
  pass "ShortcutList preserves global shortcuts across directory/file removal and re-arms watching"
else
  skip "quickshell not installed; skipping ShortcutList runtime watcher test"
fi

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const qml = fs.readFileSync(path.join(root, 'shell/services/ShortcutList.qml'), 'utf8')
const start = qml.indexOf('function reregister()')
if (start < 0) throw new Error('Missing reregister() in ShortcutList.qml')
const open = qml.indexOf('{', start)
let depth = 1, end = open + 1
for (; depth && end < qml.length; end++) {
  if (qml[end] === '{') depth++
  if (qml[end] === '}') depth--
}
const body = qml.slice(open + 1, end - 1)
let queued = null
let clearedConfirm = 0
const state = {
  path: '/tmp/shortcuts',
  _lastRaw: 'menu theme\n',
  shortcuts: [{ kind: 'menu', target: 'theme', name: 'menu.theme' }],
  _clearConfirm() { clearedConfirm += 1 },
  _syncPath() { state._lastRaw = 'menu theme\n'; state.shortcuts = [{ kind: 'menu', target: 'theme', name: 'menu.theme' }] }
}
state.root = state
const context = vm.createContext({ root: state, Qt: { callLater(fn) { queued = fn } } })
vm.runInContext('function reregister() {' + body + '}', context)
context.reregister()
assertEqual(clearedConfirm, 1, 'reregister clears any pending shrink confirmation')
assertEqual(state._lastRaw, '', 'reregister clears cached raw shortcuts text')
assertEqual(state.shortcuts.length, 0, 'reregister clears shortcuts before resync')
assert(typeof queued === 'function', 'reregister schedules _syncPath via Qt.callLater')
queued()
assertEqual(state.shortcuts.length, 1, 'scheduled _syncPath restores published shortcuts')

state.path = ''
queued = null
context.reregister()
assert(queued === null, 'reregister is a no-op without a path')
JS

grep -q 'function reregisterShortcuts(): string' "$ROOT/shell/shell.qml" || fail "shell.qml exposes reregisterShortcuts IPC"
grep -q 'omarchy-shell -q shell reregisterShortcuts' "$ROOT/bin/omarchy-system-lid-open" || fail "omarchy-system-lid-open re-registers global shortcuts on wake"
pass "reregisterShortcuts IPC is exposed and called on lid-open wake"

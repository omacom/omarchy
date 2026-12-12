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

# Fire a clipboard binding in a fake window and print what it hands to Hyprland.
# "o.universal_paste" fires the scripted paste.
fire_clipboard() {
  OMARCHY_PATH="$ROOT" TEST_KEYS="$1" TEST_CLASS="$2" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local binds = {}
o = {
  bind_expressions = {},
  bind = function(keys, description, dispatcher)
    binds[keys] = dispatcher
  end,
}

hl = {
  dsp = {
    send_key_state = function(key)
      return ("send %s %s %s"):format(key.mods, key.key, key.state)
    end,
    global = function(name) return "global " .. name end,
  },
  dispatch = function(action) print(action) end,
  timer = function(callback) callback() end,
  get_active_window = function() return { class = os.getenv("TEST_CLASS"), tags = {} } end,
}

require("default.hypr.bindings.clipboard")

local keys = os.getenv("TEST_KEYS")
if keys == "o.universal_paste" then
  o.universal_paste()
else
  binds[keys]()
end
LUA
}

expect_clipboard() {
  local message="$1" expected="$2"
  shift 2
  local actual

  actual=$(fire_clipboard "$@") || fail "$message" "$actual"
  [[ $actual == "$expected" ]] ||
    fail "$message" "expected: $expected"$'\n'"actual:   $actual"
}

expect_clipboard "Super + V pastes outside the Windows VM" \
  $'send CTRL V down\nsend CTRL V up' "SUPER + V" "chromium"
expect_clipboard "Super + V reaches the Windows VM as Win + V" \
  $'send SUPER V down\nsend SUPER V up' "SUPER + V" "xfreerdp"
expect_clipboard "the clipboard manager lets go of Win in the Windows VM first" \
  $'send  Control_L down\nsend  Control_L up\nsend  Super_L up\nsend  Super_R up\nglobal omarchy:panel.omarchy.clipboard' \
  "SUPER + CTRL + V" "xfreerdp"
expect_clipboard "the scripted paste presses a real Ctrl in the Windows VM" \
  $'send  Control_L down\nsend CTRL V down\nsend CTRL V up\nsend  Control_L up' "o.universal_paste" "xfreerdp"
pass "clipboard bindings work in the Windows VM"

#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

for newer_options in false true; do
  OMARCHY_NEWER_OPTIONS="$newer_options" lua - <<'LUA' || fail "look and feel loads before and after a Hyprland upgrade"
local supported = os.getenv("OMARCHY_NEWER_OPTIONS") == "true"
local newer = { ["misc.bell_sound"] = "default", ["misc.startup_hold_layer"] = "", ["cursor.hide_at_startup"] = false }
local set = {}
hl = {
  get_config = function(key)
    assert(newer[key] ~= nil, key)
    if supported then return newer[key] end
    return nil, "unknown config key '" .. key .. "'"
  end,
  config = function(config)
    for section, options in pairs(config) do
      for option, value in pairs(options) do
        local key = section .. "." .. option
        assert(supported or newer[key] == nil, "unknown config key '" .. key .. "'")
        set[key] = value
      end
    end
  end,
  curve = function() end,
  animation = function() end,
}
dofile(os.getenv("ROOT") .. "/default/hypr/looknfeel.lua")
assert(set["misc.bell_sound"] == (supported and "none" or nil))
assert(set["misc.startup_hold_layer"] == (supported and "overlay:omarchy-background" or nil))
assert(set["cursor.hide_at_startup"] == (supported or nil))
LUA
done
pass "look and feel mutes bells, holds the splash's frame and hides the startup cursor only when the running compositor supports them"

run_application_bindings() {
  local home="$1"
  local prelude="${2:-}"

  OMARCHY_REGION_FILE="${OMARCHY_REGION_FILE:-$tmpdir/no-region}" HOME="$home" XDG_CONFIG_HOME="$home/.config" XDG_STATE_HOME="$home/.local/state" OMARCHY_PATH="$ROOT" OMARCHY_BINDING_PRELUDE="$prelude" lua - <<'LUA'
package.path = os.getenv("HOME") .. "/.config/?.lua;" .. os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local prelude = os.getenv("OMARCHY_BINDING_PRELUDE") or ""
if prelude ~= "" then
  assert(load(prelude))()
end

hl = {
  dsp = {
    exec_cmd = function(command)
      return { kind = "exec", arg = command }
    end,
  },
  bind = function(keys, dispatcher, opts)
    opts = opts or {}
    if opts.description then
      print(keys .. "\t" .. opts.description)
    end
  end,
}

require("default.hypr.helpers")
require("default.hypr.bindings.applications")
LUA
}

run_omarchy_bindings() {
  local home="$1"
  local prelude="${2:-}"

  OMARCHY_REGION_FILE="${OMARCHY_REGION_FILE:-$tmpdir/no-region}" HOME="$home" XDG_CONFIG_HOME="$home/.config" XDG_STATE_HOME="$home/.local/state" OMARCHY_PATH="$ROOT" OMARCHY_BINDING_PRELUDE="$prelude" lua - <<'LUA'
package.path = os.getenv("HOME") .. "/.config/?.lua;" .. os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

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

local prelude = os.getenv("OMARCHY_BINDING_PRELUDE") or ""
if prelude ~= "" then
  assert(load(prelude))()
end

hl = setmetatable({
  dsp = proxy(),
  bind = function(keys, dispatcher, opts)
    opts = opts or {}
    if opts.description then
      print(keys .. "\t" .. opts.description)
    end
  end,
  config = function() end,
  env = function() end,
  monitor = function() end,
  window_rule = function() end,
  workspace_rule = function() end,
  layer_rule = function() end,
  gesture = function() end,
  animation = function() end,
  curve = function() end,
  exec_cmd = function() end,
  dispatch = function() end,
  on = function() end,
  timer = function() end,
  get_config = function() return nil end,
  get_active_window = function() return nil end,
}, {
  __index = function()
    return function()
      return {}
    end
  end,
})

require("default.hypr.omarchy")
LUA
}

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

fresh_home="$tmpdir/fresh-home"
mkdir -p "$fresh_home"
fresh_output=$(run_application_bindings "$fresh_home")
grep -Fq $'SUPER + RETURN	Terminal' <<<"$fresh_output" || fail "default application bindings include essentials"
grep -Fq $'SUPER + SHIFT + A	ChatGPT' <<<"$fresh_output" || fail "default application bindings include preinstalled web apps"
grep -Fq $'SUPER + SHIFT + Q	Calculator' <<<"$fresh_output" || fail "default application bindings include the preinstalled calculator"
grep -Fq $'XF86Calculator	Calculator' <<<"$fresh_output" || fail "default application bindings include the calculator hardware key"
pass "default application bindings load from package defaults"

removed_home="$tmpdir/removed-home"
mkdir -p "$removed_home/.local/state/omarchy"
touch "$removed_home/.local/state/omarchy/preinstalls-removed"
removed_output=$(run_omarchy_bindings "$removed_home")
grep -Fq $'SUPER + RETURN	Terminal' <<<"$removed_output" || fail "preinstall removal keeps essential bindings"
if grep -Fq $'SUPER + SHIFT + A	ChatGPT' <<<"$removed_output"; then
  fail "preinstall removal skips preinstalled web app bindings"
fi
if grep -Fq $'	Calculator' <<<"$removed_output"; then
  fail "preinstall removal skips calculator bindings"
fi
pass "preinstall removal flag skips optional application bindings"

variable_home="$tmpdir/variable-home"
mkdir -p "$variable_home"
variable_output=$(run_omarchy_bindings "$variable_home" 'omarchy_preinstalled_bindings = false')
grep -Fq $'SUPER + RETURN	Terminal' <<<"$variable_output" || fail "preinstalled binding variable keeps essential bindings"
if grep -Fq $'SUPER + SHIFT + A	ChatGPT' <<<"$variable_output"; then
  fail "preinstalled binding variable skips optional application bindings"
fi
if grep -Fq $'	Calculator' <<<"$variable_output"; then
  fail "preinstalled binding variable skips calculator bindings"
fi
pass "preinstalled binding variable skips optional application bindings"

echo cn >"$tmpdir/region-cn"
region_output=$(OMARCHY_REGION_FILE="$tmpdir/region-cn" run_application_bindings "$fresh_home")
grep -Fq $'SUPER + SHIFT + Q	Calculator' <<<"$region_output" || fail "a region keeps the hotkeys that aren't web apps"
grep -Fq $'SUPER + SHIFT + Y	Bilibili' <<<"$region_output" || fail "China binds its own web apps"
for binding in $'SUPER + SHIFT + A	ChatGPT' $'SUPER + SHIFT + E	Email' $'SUPER + SHIFT + Y	YouTube' $'SUPER + SHIFT + M	Music' $'SUPER + SHIFT + G	Signal'; do
  if grep -Fq "$binding" <<<"$region_output"; then fail "China binds none of the global web app hotkeys" "$binding"; fi
done
pass "the region picks its web app hotkeys file"

no_bindings_home="$tmpdir/no-bindings-home"
mkdir -p "$no_bindings_home"
no_bindings_output=$(run_omarchy_bindings "$no_bindings_home" 'omarchy_default_bindings = false') ||
  fail "default binding variable disables all Omarchy bindings"
[[ -z $no_bindings_output ]] || fail "default binding variable disables all Omarchy bindings" "$no_bindings_output"
pass "default binding variable disables all Omarchy bindings"

dictation_home="$tmpdir/dictation-home"
missing_bin="$tmpdir/missing-bin"
mkdir -p "$dictation_home/.config/omarchy/defaults" "$missing_bin"
ln -s "$(command -v lua)" "$missing_bin/lua"
ln -s "$(command -v lspci)" "$missing_bin/lspci"
ln -s "$(command -v sort)" "$missing_bin/sort"
dictation_output=$(PATH="$missing_bin" run_omarchy_bindings "$dictation_home") ||
  fail "unconfigured dictation leaves application shortcuts available"
if grep -Fq 'dictation' <<<"$dictation_output"; then fail "unconfigured dictation leaves application shortcuts available"; fi
printf 'future-backend\n' > "$dictation_home/.config/omarchy/defaults/dictation"
dictation_output=$(PATH="$missing_bin" run_omarchy_bindings "$dictation_home") ||
  fail "a selected backend that is not installed leaves application shortcuts available"
if grep -Fq 'dictation' <<<"$dictation_output"; then fail "a selected backend that is not installed leaves application shortcuts available"; fi
printf '#!/bin/bash\nexit 0\n' > "$missing_bin/future-backend"
chmod +x "$missing_bin/future-backend"
dictation_output=$(PATH="$missing_bin" run_omarchy_bindings "$dictation_home")
for binding in \
  $'ALT + SPACE\tToggle dictation' \
  $'ALT + Alt_R\tStart dictation (push-to-talk)' \
  $'ALT + Alt_R\tStop dictation (push-to-talk)'; do
  grep -Fq "$binding" <<<"$dictation_output" || fail "dictation bindings load for any selected backend" "$binding"
done
pass "dictation bindings require an installed selection without hardcoding backends"

# Lazydocker is optional on new installs, while existing installs keep the hotkey.
lazydocker_bin="$tmpdir/lazydocker-bin"
mkdir -p "$lazydocker_bin"
touch "$lazydocker_bin/lazydocker"
chmod +x "$lazydocker_bin/lazydocker"
lazydocker_output=$(PATH="$lazydocker_bin:$PATH" run_application_bindings "$fresh_home")
grep -Fqx $'SUPER + SHIFT + D\tDocker' <<<"$lazydocker_output" ||
  fail "installed Lazydocker keeps its Docker shortcut"
pass "installed Lazydocker keeps its Docker shortcut"

missing_lazydocker_output=$(PATH="$missing_bin" run_application_bindings "$fresh_home") ||
  fail "missing Lazydocker skips its Docker shortcut"
if grep -Fq $'SUPER + SHIFT + D\tDocker' <<<"$missing_lazydocker_output"; then
  fail "missing Lazydocker skips its Docker shortcut"
fi
pass "missing Lazydocker skips its Docker shortcut"

# The original scratchpad stays separate from the Quake console.
scratchpad_home="$tmpdir/scratchpad-home"
mkdir -p "$scratchpad_home"
scratchpad_output=$(run_omarchy_bindings "$scratchpad_home")
grep -Fqx $'SUPER + S	Toggle scratchpad' <<<"$scratchpad_output" ||
  fail "scratchpad keeps its existing toggle binding"
grep -Fqx $'SUPER + code:49	Toggle Quake console' <<<"$scratchpad_output" ||
  fail "Quake console has its own toggle binding"
grep -Fqx $'SUPER + ALT + S	Move window to scratchpad' <<<"$scratchpad_output" ||
  fail "scratchpad keeps its existing move binding"
grep -Fqx $'SUPER + SHIFT + code:49	Move window to Quake console' <<<"$scratchpad_output" ||
  fail "Quake console has its own move binding"
pass "scratchpad and Quake console have separate bindings"

# Hyprland matches a keysym bind against what a key types without Shift, so a
# bind on / moves to the key US types / on where / needs Shift, unless that key
# types a letter there instead: F on bépo, where it would take Super + F.
passwords_key() {
  local home="$tmpdir/layout-$1-$2"
  mkdir -p "$home/.config/omarchy"
  printf 'XKBLAYOUT=%s\nXKBVARIANT=%s\n' "$1" "$2" >"$home/.config/omarchy/keyboard-layouts"
  run_omarchy_bindings "$home" | awk -F '\t' '$2 == "Passwords" { print $1 }'
}
[[ $(passwords_key us "") == "SUPER + SHIFT + SLASH" ]] || fail "/ binds stay on / where it types without Shift" "$(passwords_key us "")"
[[ $(passwords_key dk "") == "SUPER + SHIFT + code:61" ]] || fail "/ binds move to the key left of right Shift where / needs Shift" "$(passwords_key dk "")"
[[ $(passwords_key fr bepo) == "SUPER + SHIFT + SLASH" ]] || fail "/ binds never move onto a letter" "$(passwords_key fr bepo)"
[[ $(passwords_key rs latin) == "SUPER + SHIFT + code:61" ]] || fail "/ binds move to the key left of right Shift on Serbian Latin" "$(passwords_key rs latin)"
[[ $(passwords_key "rs,us" ",dvorak") == "SUPER + SHIFT + SLASH" ]] || fail "/ binds stay on / when Serbian Cyrillic promotes US Dvorak" "$(passwords_key "rs,us" ",dvorak")"
pass "/ binds follow the leading keyboard layout"

# The panel hotkeys claim a row of keys that workspace switching already uses
# under other modifiers, so the count matters as much as the bindings: a tenth
# claim on SUPER + CTRL + a number is a collision with one of these.
panels_home="$tmpdir/panels-home"
mkdir -p "$panels_home"
panels_output=$(run_omarchy_bindings "$panels_home")
for panel in 1 2 3 4 5 6 7 8 9; do
  grep -Fqx "SUPER + CTRL + code:$((panel + 9))"$'\t'"Bar panel $panel" <<<"$panels_output" ||
    fail "bar panel hotkeys count the right section" "$panel"
done
number_claims=$(cut -f1 <<<"$panels_output" | grep -cE '^SUPER \+ CTRL \+ code:1[0-9]$' || true)
(( number_claims == 9 )) ||
  fail "only the bar panel hotkeys bind SUPER + CTRL + a number" "$number_claims"
pass "bar panel hotkeys bind SUPER + CTRL + a number without a collision"

# Native Linux Steam games keep their own window class instead of
# steam_app_<appid>, so steam.lua detects them from SteamGameId in
# /proc/<pid>/environ on window.open and starts them fullscreen.
# Use Lua's own PID (with SteamGameId set) and this shell's PID (without it)
# so we read real /proc/<pid>/environ files with no background processes.
unset SteamGameId SteamAppId
HOME="$fresh_home" OMARCHY_PATH="$ROOT" SteamGameId=239820 PLAIN_APP_PID="$$" lua - <<'LUA' || fail "native Steam games fullscreen on open while dialogs and non-Steam apps do not"
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
local handlers, dispatches = {}, {}
hl = {
  window_rule = function() end,
  on = function(event, fn) handlers[event] = fn end,
  dispatch = function(cmd) table.insert(dispatches, cmd) end,
  dsp = {
    window = {
      tag = function(spec) return { kind = "tag", tag = spec.tag, window = spec.window } end,
      fullscreen = function(spec) return { kind = "fullscreen", mode = spec.mode, action = spec.action, window = spec.window } end,
    },
  },
}
require("default.hypr.helpers")
require("default.hypr.apps.steam")
local on_open = assert(handlers["window.open"], "steam.lua did not subscribe to window.open")
local stat = assert(io.open("/proc/self/stat", "r"))
local game_pid = tonumber(stat:read("*a"):match("^(%d+)"))
stat:close()
local plain_pid = tonumber(os.getenv("PLAIN_APP_PID"))

local function check(win)
  dispatches = {}
  on_open(win)
  return dispatches
end

local native = check({ class = "Gamedevtycoon64-bin", pid = game_pid, floating = false, fullscreen = 0, tags = {} })
assert(#native == 3 and native[1].kind == "tag" and native[1].tag == "+steam-game", "native game not tagged")
assert(native[2].kind == "tag" and native[2].tag == "+game", "native game not tagged as a game")
assert(native[3].kind == "fullscreen" and native[3].mode == "fullscreen" and native[3].action == "set", "native game not fullscreened")

local on_float_ws = check({ class = "Gamedevtycoon64-bin", pid = game_pid, floating = true, fullscreen = 0, tags = { "omarchy-mode-opened*" } })
assert(#on_float_ws == 3 and on_float_ws[3].kind == "fullscreen", "native game on floating workspace not fullscreened")

assert(#check({ class = "Gamedevtycoon64-bin", pid = game_pid, floating = true, fullscreen = 0, tags = {} }) == 0, "floating game dialog should stay floating")
assert(#check({ class = "google-chrome", pid = game_pid, floating = false, fullscreen = 0, tags = { "chromium-based-browser*" } }) == 0, "browser launched from a game should be ignored")
assert(#check({ class = "foot", pid = game_pid, floating = false, fullscreen = 0, tags = { "terminal*" } }) == 0, "terminal launched from a game should be ignored")
assert(#check({ class = "steam", pid = game_pid, floating = false, fullscreen = 0, tags = {} }) == 0, "steam client should be ignored")
assert(#check({ class = "steam_app_battlenet", pid = game_pid, floating = false, fullscreen = 0, tags = {} }) == 0, "battle.net should be ignored")
assert(#check({ class = "foot", pid = plain_pid, floating = false, fullscreen = 0, tags = {} }) == 0, "non-Steam window should be ignored")
LUA
pass "native Linux Steam games fullscreen on open without affecting dialogs or other apps"

# games.lua keeps the touchpad live while typing only while a game window has
# focus, and puts back the configured value, including a user's own false.
OMARCHY_PATH="$ROOT" lua - <<'LUA' || fail "touchpad stays live while typing only in games"
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
local handlers, typing = {}, true
hl = {
  window_rule = function() end,
  on = function(event, fn) handlers[event] = fn end,
  get_config = function() return typing end,
  config = function(c) typing = c.input.touchpad.disable_while_typing end,
}
require("default.hypr.helpers")
require("default.hypr.apps.games")
local focus = assert(handlers["window.active"], "games.lua did not subscribe to window.active")
local game, other = { tags = { "game*" } }, { tags = {} }

focus(game)
assert(typing == false, "touchpad should stay live while typing in a game")
focus(game)
focus(other)
assert(typing == true, "leaving a game should restore the configured value")
focus(nil)
assert(typing == true, "an empty workspace is not a game")

typing = false
focus(game)
focus(other)
assert(typing == false, "a user's own disable_while_typing = false should survive leaving a game")
LUA
pass "touchpad stays live while typing only while a game has focus"

# apps.lua loads windows-vm.lua to tag the Windows VM RDP window with
# +passthrough, and passthrough.lua enters the passthrough submap on focus,
# releases cleanly via Super + Ctrl + Escape or o.passthrough, resets on focus
# loss or window close, and never clobbers an unrelated custom submap.
OMARCHY_PATH="$ROOT" lua - <<'LUA' || fail "keyboard passthrough follows Windows VM focus and manual toggles safely"
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
local handlers, rules, submap_binds, default_binds, notifications = {}, {}, {}, {}, {}
local current_submap, active_window, active_submap_def = "", nil, nil

hl = setmetatable({
  window_rule = function(rule) table.insert(rules, rule) end,
  layer_rule = function() end,
  on = function(event, fn)
    handlers[event] = handlers[event] or {}
    table.insert(handlers[event], fn)
  end,
  get_current_submap = function() return current_submap end,
  get_active_window = function() return active_window end,
  get_config = function() return nil end,
  config = function() end,
  exec_cmd = function(cmd) table.insert(notifications, cmd) end,
  dsp = {
    exec_cmd = function(cmd) return { kind = "exec", arg = cmd } end,
    submap = function(name) return { kind = "submap", name = name } end,
  },
  dispatch = function(cmd)
    if cmd.kind == "submap" then
      current_submap = cmd.name == "reset" and "" or cmd.name
    end
  end,
  bind = function(keys, fn, opts)
    local entry = { keys = keys, fn = fn, opts = opts or {} }
    if active_submap_def then
      submap_binds[active_submap_def] = submap_binds[active_submap_def] or {}
      table.insert(submap_binds[active_submap_def], entry)
    else
      table.insert(default_binds, entry)
    end
  end,
  define_submap = function(name, fn)
    active_submap_def = name
    fn()
    active_submap_def = nil
  end,
}, {
  __index = function()
    return function() return {} end
  end,
})

require("default.hypr.helpers")
require("default.hypr.apps")
require("default.hypr.bindings.passthrough")

local vm_rule = nil
for _, rule in ipairs(rules) do
  if rule.match and rule.match.title == "^Windows VM - Omarchy$" and rule.tag == "+passthrough" then
    vm_rule = rule
    break
  end
end
assert(vm_rule ~= nil, "default.hypr.apps should load windows-vm.lua and tag the Windows VM window with +passthrough")
assert(#default_binds == 1 and default_binds[1].keys == "SUPER + CTRL + ESCAPE" and default_binds[1].opts.description == "Toggle keyboard passthrough",
  "default submap should expose the passthrough toggle binding")
assert(submap_binds.passthrough and #submap_binds.passthrough == 1 and submap_binds.passthrough[1].keys == "SUPER + CTRL + ESCAPE" and submap_binds.passthrough[1].opts.description == nil,
  "passthrough submap should bind only the unnamed escape chord")

local function emit(event, ...)
  for _, fn in ipairs(handlers[event] or {}) do
    fn(...)
  end
end

local toggle_in_default = default_binds[1].fn
local escape_in_submap = submap_binds.passthrough[1].fn

local vm = { address = "0xvm", title = "Windows VM - Omarchy", tags = { "passthrough*" } }
local browser = { address = "0xbr", title = "Browser", tags = {} }
local other_vm = { address = "0xqm", title = "QEMU", tags = {} }

-- Focusing the Windows VM enters passthrough automatically.
active_window = vm
emit("window.active", vm)
assert(current_submap == "passthrough", "focusing Windows VM should enter passthrough")
assert(notifications[#notifications] == "omarchy-hyprland-keyboard-passthrough notify on", "entering passthrough should notify")

-- Pressing Super + Ctrl + Escape releases passthrough and stays released even
-- if focus or rule events re-fire for the same VM window.
escape_in_submap()
assert(current_submap == "", "escape chord should reset passthrough")
assert(notifications[#notifications] == "omarchy-hyprland-keyboard-passthrough notify off", "manual exit should notify")
emit("window.active", vm)
emit("window.update_rules", vm)
assert(current_submap == "", "released VM window should not immediately recapture focus")

-- Re-entering manually while still on the VM works.
toggle_in_default()
assert(current_submap == "passthrough", "manual toggle should re-enter passthrough")

-- CLI disable/enable/toggle route through o.passthrough and survive window.update_rules.
o.passthrough.disable()
assert(current_submap == "", "o.passthrough.disable should reset passthrough")
emit("window.update_rules", vm)
assert(current_submap == "", "CLI disable on VM should survive window.update_rules")
o.passthrough.enable()
assert(current_submap == "passthrough", "o.passthrough.enable should enter passthrough")

-- Leaving the VM resets passthrough and clears the release flag so returning re-enters.
active_window = browser
emit("window.active", browser)
assert(current_submap == "", "focusing another window should exit passthrough")
active_window = vm
emit("window.active", vm)
assert(current_submap == "passthrough", "returning to Windows VM should re-enter passthrough")

-- Closing the VM resets passthrough so the user is never trapped.
active_window = nil
emit("window.close", vm)
assert(current_submap == "", "closing Windows VM should reset passthrough")

-- Manual passthrough on an untagged window (via hotkey or CLI) survives
-- window.active and window.update_rules until focus leaves.
active_window = other_vm
o.passthrough.enable()
assert(current_submap == "passthrough", "CLI enable should work on any window")
emit("window.active", other_vm)
emit("window.update_rules", other_vm)
assert(current_submap == "passthrough", "manual passthrough should survive window.update_rules")
o.passthrough.toggle()
assert(current_submap == "", "o.passthrough.toggle should exit passthrough")
o.passthrough.toggle()
assert(current_submap == "passthrough", "o.passthrough.toggle should enter passthrough")
active_window = browser
emit("window.active", browser)
assert(current_submap == "", "switching away from a manually passed-through window should reset")

-- An unrelated custom submap is never clobbered by focus changes.
current_submap = "resize"
active_window = vm
emit("window.active", vm)
assert(current_submap == "resize", "custom submap should not be overwritten by VM focus")
active_window = browser
emit("window.active", browser)
assert(current_submap == "resize", "custom submap should not be reset on focus change")

-- Config reload re-evaluates focus cleanly.
current_submap = ""
active_window = vm
emit("config.reloaded")
assert(current_submap == "passthrough", "reload with VM focused should enter passthrough")
LUA
pass "keyboard passthrough follows Windows VM focus and manual toggles safely"

passthrough_bin="$tmpdir/passthrough-bin"
passthrough_state="$tmpdir/passthrough-state"
mkdir -p "$passthrough_bin" "$passthrough_state"
cat >"$passthrough_bin/hyprctl" <<'EOF'
#!/bin/bash
if [[ $1 == "eval" ]]; then
  printf '%s\n' "$2" >>"$PASSTHROUGH_EVAL_LOG"
  exit 0
fi
exit 1
EOF
cat >"$passthrough_bin/omarchy-notification-send" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$PASSTHROUGH_NOTIFY_LOG"
printf '42\n'
EOF
chmod +x "$passthrough_bin/hyprctl" "$passthrough_bin/omarchy-notification-send"

PASSTHROUGH_EVAL_LOG="$tmpdir/eval.log" \
PASSTHROUGH_NOTIFY_LOG="$tmpdir/notify.log" \
XDG_STATE_HOME="$passthrough_state" \
OMARCHY_PATH="$ROOT" \
PATH="$passthrough_bin:$ROOT/bin:$PATH" \
  bash -c '
    omarchy-hyprland-keyboard-passthrough on
    omarchy-hyprland-keyboard-passthrough off
    omarchy-hyprland-keyboard-passthrough toggle
    omarchy-hyprland-keyboard-passthrough notify on
    omarchy-hyprland-keyboard-passthrough notify off
  ' || fail "omarchy-hyprland-keyboard-passthrough routes commands through Hyprland Lua"

grep -Fqx 'assert(o and o.passthrough and o.passthrough.enable)()' "$tmpdir/eval.log" || fail "passthrough on calls o.passthrough.enable"
grep -Fqx 'assert(o and o.passthrough and o.passthrough.disable)()' "$tmpdir/eval.log" || fail "passthrough off calls o.passthrough.disable"
grep -Fqx 'assert(o and o.passthrough and o.passthrough.toggle)()' "$tmpdir/eval.log" || fail "passthrough toggle calls o.passthrough.toggle"
grep -Fq 'Keyboard passthrough on' "$tmpdir/notify.log" || fail "passthrough notify on shows enabled message"
grep -Fq 'Press Super + Ctrl + Esc to return to Omarchy.' "$tmpdir/notify.log" || fail "passthrough notify on includes escape hint"
grep -Fq -- '-r 42' "$tmpdir/notify.log" || fail "passthrough notifications reuse the previous notification ID"
grep -Fq 'Keyboard passthrough off' "$tmpdir/notify.log" || fail "passthrough notify off shows disabled message"
pass "omarchy-hyprland-keyboard-passthrough routes commands through Hyprland Lua and replaces notifications"

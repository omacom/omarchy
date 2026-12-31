#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

# Load every default binding and print one normalized line per bind:
# signature, keys as written, description. The signature sorts modifiers and
# resolves code:N to the keysym it produces, so "SUPER + code:10" and
# "SUPER + 1" collide the way they do on a real keyboard.
list_bindings() {
  local home="$1"
  local epilogue="${2:-}"

  HOME="$home" XDG_CONFIG_HOME="$home/.config" XDG_STATE_HOME="$home/.local/state" OMARCHY_PATH="$ROOT" OMARCHY_BINDING_EPILOGUE="$epilogue" lua - <<'LUA'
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

local bindings = {}

hl = setmetatable({
  dsp = proxy(),
  plugin = { load = function() end },
  bind = function(keys, dispatcher, opts)
    opts = opts or {}
    table.insert(bindings, {
      keys = keys,
      description = opts.description or "(no description)",
      release = opts.release == true,
    })
  end,
  unbind = function(keys)
    for index = #bindings, 1, -1 do
      if bindings[index].keys == keys then
        table.remove(bindings, index)
      end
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

local epilogue = os.getenv("OMARCHY_BINDING_EPILOGUE") or ""
if epilogue ~= "" then
  assert(load(epilogue))()
end

-- X11 keycodes are evdev codes plus 8. Only the rows Omarchy binds by code
-- need naming; anything else keeps its code: form and still compares exactly.
local keycode_keysyms = {
  [10] = "1", [11] = "2", [12] = "3", [13] = "4", [14] = "5",
  [15] = "6", [16] = "7", [17] = "8", [18] = "9", [19] = "0",
  [20] = "MINUS", [21] = "EQUAL",
  [34] = "BRACKETLEFT", [35] = "BRACKETRIGHT",
  [47] = "SEMICOLON", [48] = "APOSTROPHE", [49] = "GRAVE", [51] = "BACKSLASH",
  [59] = "COMMA", [60] = "PERIOD", [61] = "SLASH",
}

local function signature(binding)
  local parts = {}
  for raw in (binding.keys .. "+"):gmatch("([^+]*)%+") do
    local part = raw:match("^%s*(.-)%s*$")
    if part ~= "" then
      table.insert(parts, part)
    end
  end

  local key = table.remove(parts) or ""
  local code = tonumber(key:match("^[Cc][Oo][Dd][Ee]:(%d+)$") or "")
  if code and keycode_keysyms[code] then
    key = keycode_keysyms[code]
  end

  for index, modifier in ipairs(parts) do
    parts[index] = modifier:upper()
  end
  table.sort(parts)
  table.insert(parts, key:upper())

  return table.concat(parts, "+") .. (binding.release and " (release)" or "")
end

for _, binding in ipairs(bindings) do
  print(signature(binding) .. "\t" .. binding.keys .. "\t" .. binding.description)
end
LUA
}

duplicate_signatures() {
  cut -f1 | sort | uniq -d
}

# Deliberate stacking: Hyprland runs both dispatchers, so cycling to the next
# window also raises it. Anything else sharing a chord is a collision.
allowed_duplicates=(
  "ALT+SHIFT+TAB"
  "ALT+TAB"
)

is_allowed_duplicate() {
  local signature="$1" allowed

  for allowed in "${allowed_duplicates[@]}"; do
    [[ $signature == "$allowed" ]] && return 0
  done

  return 1
}

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

# A fresh home keeps the preinstalled app bindings on, and a stub Hex adds
# its conditional ones, so the check covers the largest set a user can get.
home="$tmpdir/home"
stub_bin="$tmpdir/bin"
mkdir -p "$home/.config/omarchy/defaults" "$stub_bin"
printf 'hex\n' > "$home/.config/omarchy/defaults/dictation"
# The dictation keys are bound only once the selected backend is installed.
printf '#!/bin/bash\nexit 0\n' > "$stub_bin/hex"
chmod +x "$stub_bin/hex"

bindings=$(PATH="$stub_bin:$PATH" list_bindings "$home")
[[ -n $bindings ]] || fail "default bindings load for the conflict check"

grep -Fq $'SUPER + RETURN\tTerminal' <<<"$bindings" || fail "conflict check sees the essential bindings"
grep -Fq $'SUPER + SHIFT + ALT + A\tGrok' <<<"$bindings" || fail "conflict check sees the preinstalled bindings"
grep -Fq $'ALT + SPACE\tToggle dictation' <<<"$bindings" || fail "conflict check sees the dictation bindings"
pass "conflict check covers the full default binding set"

duplicates=$(duplicate_signatures <<<"$bindings")

while read -r signature; do
  [[ -n $signature ]] || continue
  is_allowed_duplicate "$signature" && continue
  fail "no two default bindings claim the same chord" \
    "$(awk -F'\t' -v signature="$signature" '$1 == signature { print $2 " -> " $3 }' <<<"$bindings")"
done <<<"$duplicates"
pass "no two default bindings claim the same chord"

for allowed in "${allowed_duplicates[@]}"; do
  grep -Fqx "$allowed" <<<"$duplicates" ||
    fail "every allowed duplicate chord is still stacked on purpose" "$allowed"
done
pass "allowed duplicate chords are still stacked on purpose"

# The press and release halves of a push-to-talk key are separate binds, not a
# collision.
(( $(grep -c $'^ALT+ALT_R\t' <<<"$bindings") == 1 )) ||
  fail "press and release bindings on one key do not read as a conflict"
(( $(grep -c $'^ALT+ALT_R (release)\t' <<<"$bindings") == 1 )) ||
  fail "release bindings keep their own signature"
pass "press and release bindings on one key do not read as a conflict"

# Guard the guard: a keysym that lands on an already bound keycode has to be
# caught, or the check above passes by simply not looking.
probe=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("SUPER + 1", "Conflict probe", "true")' | duplicate_signatures)
grep -Fqx "SUPER+1" <<<"$probe" ||
  fail "the conflict check catches a keysym colliding with a bound keycode"

# Modifier order is cosmetic; Hyprland binds the same chord either way.
probe=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("SUPER + ALT + SHIFT + RIGHT", "Conflict probe", "true")' | duplicate_signatures)
grep -Fqx "ALT+SHIFT+SUPER+RIGHT" <<<"$probe" ||
  fail "the conflict check ignores modifier order"
pass "the conflict check catches collisions across keycodes and modifier order"

rebound=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.rebind("SUPER + SHIFT + F", "Flea", { launch = "flea" })' | \
  awk -F'\t' '$1 == "SHIFT+SUPER+F"')
[[ $rebound == $'SHIFT+SUPER+F\tSUPER + SHIFT + F\tFlea' ]] ||
  fail "rebinding replaces the default file manager without stacking actions" "$rebound"
pass "rebinding replaces the default file manager without stacking actions"

rebound=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.rebind("ALT + SPACE", "Dictation on release", "omarchy dictation toggle", { release = true })' | \
  awk -F'\t' '$2 == "ALT + SPACE"')
[[ $rebound == $'ALT+SPACE (release)\tALT + SPACE\tDictation on release' ]] ||
  fail "rebinding replaces all bindings for a key and preserves binding options" "$rebound"
pass "rebinding replaces all bindings for a key and preserves binding options"

OMARCHY_PATH="$ROOT" HOME="$home" XDG_CONFIG_HOME="$home/.config" lua - <<'LUA' || fail "window swap bindings preserve layout-specific behavior"
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local bindings, dispatched = {}, {}
local active_workspace, active_window, workspace_windows
local move_column = false

local function proxy()
  return setmetatable({}, {
    __index = function(self, key)
      local value = proxy()
      rawset(self, key, value)
      return value
    end,
    __call = function()
      return { kind = "other" }
    end,
  })
end

local dsp = proxy()
dsp.layout = function(command) return { kind = "layout", command = command } end
dsp.window.swap = function(options) return { kind = "window.swap", options = options } end

hl = {
  dsp = dsp,
  dispatch = function(command)
    table.insert(dispatched, command)
    if command.kind == "layout" and move_column then
      active_window.at.x = active_window.at.x + 600
    end
  end,
  get_active_workspace = function() return active_workspace end,
  get_active_window = function() return active_window end,
  get_workspace_windows = function(id)
    assert(id == "3", "the active workspace is queried")
    return workspace_windows
  end,
  get_window = function(address)
    assert(address == "address:0x1", "the active window is re-read after swapcol")
    return active_window
  end,
}

o = {
  bind = function(keys, _, dispatcher)
    bindings[keys] = dispatcher
  end,
  workspaces = proxy(),
}

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bindings/tiling.lua")

local function setup(layout, has_maximized, column_moves)
  active_workspace = { id = 3, tiled_layout = layout }
  active_window = { address = "0x1", floating = false, fullscreen = 0, at = { x = 100 } }
  workspace_windows = { active_window }
  if has_maximized then
    table.insert(workspace_windows, { address = "0x2", floating = false, fullscreen = 2 })
  end
  dispatched = {}
  move_column = column_moves
end

setup("scrolling", true, true)
bindings["SUPER + SHIFT + RIGHT"]()
assert(#dispatched == 1 and dispatched[1].kind == "layout" and dispatched[1].command == "swapcol r",
  "a scrolling horizontal swap moves the column when a maximized tiled window is present")
assert(active_window.at.x == 700, "a successful column swap moves the active window")

setup("scrolling", true, false)
bindings["SUPER + SHIFT + LEFT"]()
assert(#dispatched == 2 and dispatched[1].kind == "layout" and dispatched[1].command == "swapcol l",
  "the scrolling swap is tried first when a maximized tiled window is present")
assert(dispatched[2].kind == "window.swap" and dispatched[2].options.direction == "l",
  "a no-op column swap falls back to the existing window swap")

setup("scrolling", false, true)
bindings["SUPER + SHIFT + RIGHT"]()
assert(#dispatched == 1 and dispatched[1].kind == "window.swap",
  "ordinary scrolling swaps retain the existing window behavior")

setup("dwindle", true, true)
bindings["SUPER + SHIFT + RIGHT"]()
assert(#dispatched == 1 and dispatched[1].kind == "window.swap",
  "maximized windows in other layouts retain the existing swap behavior")

setup("scrolling", true, true)
bindings["SUPER + SHIFT + UP"]()
assert(#dispatched == 1 and dispatched[1].kind == "window.swap",
  "vertical scrolling swaps retain the existing window behavior")

setup("scrolling", true, true)
active_window.floating = true
bindings["SUPER + SHIFT + RIGHT"]()
assert(#dispatched == 1 and dispatched[1].kind == "window.swap",
  "floating windows retain the existing swap behavior")
LUA
pass "scrolling swaps preserve widths without changing other swap behavior"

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
    local binding = {
      keys = keys,
      description = opts.description or "(no description)",
      release = opts.release == true,
      active = true,
      enabled = true,
    }
    table.insert(bindings, binding)
    return setmetatable({
      is_enabled = function()
        assert(binding.active, "expired handles must not be queried on Hyprland 0.56.2")
        return binding.enabled
      end,
      set_enabled = function(_, enabled) binding.enabled = enabled end,
    }, {
      __tostring = function()
        return binding.active and "HL.Keybind(mock)" or "HL.Keybind(expired)"
      end,
    })
  end,
  unbind = function(keys)
    for index = #bindings, 1, -1 do
      if bindings[index].keys == keys then
        bindings[index].active = false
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

# A fresh home keeps the preinstalled app bindings on, and a stub `dictate` adds
# its conditional ones, so the check covers the largest set a user can get.
home="$tmpdir/home"
stub_bin="$tmpdir/bin"
mkdir -p "$home/.config/omarchy/defaults" "$stub_bin"
printf 'dictate\n' > "$home/.config/omarchy/defaults/dictation"
# The dictation keys are bound only once the selected backend is installed.
printf '#!/bin/bash\nexit 0\n' > "$stub_bin/dictate"
chmod +x "$stub_bin/dictate"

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
# caught, or the check above passes by simply not looking. Add it with hl.bind
# directly, since o.bind replaces the keycode default rather than stacking.
probe=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'hl.bind("SUPER + 1", "true")' | duplicate_signatures)
grep -Fqx "SUPER+1" <<<"$probe" ||
  fail "the conflict check catches a keysym colliding with a bound keycode"

# Modifier order is cosmetic; Hyprland binds the same chord either way. Add the
# reordered chord with hl.bind directly, so this checks the signature
# normalization rather than o.bind's override behavior.
probe=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'hl.bind("SUPER + ALT + SHIFT + RIGHT", "true")' | duplicate_signatures)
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

# Hyprland treats modifier order as cosmetic, so an override written in another
# order still has to find and replace the default it means to.
probe=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("SHIFT + SUPER + F", "Flea", "flea")' | \
  awk -F'\t' '$1 == "SHIFT+SUPER+F"')
[[ $probe == $'SHIFT+SUPER+F\tSHIFT + SUPER + F\tFlea' ]] ||
  fail "an override in another modifier order replaces the default" "$probe"
pass "an override replaces a default regardless of modifier order"

# The workspace defaults are bound by keycode, so an override written as the
# digit printed on that key has to find them: otherwise both actions run. The
# override is then bound by that keycode too, since a keysym bind only fires
# where the layout types the digit without Shift, and the French-derived ones
# do not.
probe=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("SUPER + 1", "First workspace", "true")' | \
  awk -F'\t' '$1 == "SUPER+1"')
[[ $probe == $'SUPER+1\tSUPER + code:10\tFirst workspace' ]] ||
  fail "an override named by its keysym replaces the keycode default" "$probe"
pass "an override named by its keysym replaces the keycode default"

# Overriding only the release half of the push-to-talk key (Right Alt) must keep
# the press half, which a key-wide unbind would take with it.
probe=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("ALT + Alt_R", "Dictation off", "omarchy-dictation stop", { release = true })' | \
  awk -F'\t' '$2 == "ALT + Alt_R"')
expected=$'ALT+ALT_R\tALT + Alt_R\tStart dictation (push-to-talk)\n'
expected+=$'ALT+ALT_R (release)\tALT + Alt_R\tDictation off'
[[ $probe == "$expected" ]] ||
  fail "overriding the release half keeps the press half" "$probe"
pass "overriding one event keeps the other event on the same key"

# A callback override replaces the default callback binding instead of stacking
# both actions on the key.
probe=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("SUPER + RETURN", "Kitty", function() hl.exec_cmd("kitty") end)' | \
  awk -F'\t' '$1 == "SUPER+RETURN"')
[[ $probe == $'SUPER+RETURN\tSUPER + RETURN\tKitty' ]] ||
  fail "a callback override replaces the default callback binding" "$probe"
pass "a callback override replaces a default callback binding"

# o.bind replaces only the event a new binding targets, so overriding a release
# half keeps the press half and a deliberate stack keeps every action on it. The
# mock unbinds the whole chord the way Hyprland 0.56.2 does, and refuses to read
# or modify an expired handle, so an override that leaned on the Keybind API
# instead of rebuilding the surviving events fails here as it would on the
# desktop; it also refuses `append`, which is an Omarchy option, not a Hyprland
# one.
lua - <<'LUA' || fail "an override replaces the event it targets and rebuilds the rest of the chord"
local root = os.getenv("ROOT")
package.loaded["default.hypr.paths"] = { omarchy_path = root }
local bindings

local function reset()
  bindings = {}
  o = {}
  hl = {
    dsp = { exec_cmd = function(command) return { command = command } end },
    bind = function(keys, dispatcher, opts)
      assert(opts.append == nil, "append is an Omarchy option, not a Hyprland option")
      local binding = { keys = keys, dispatcher = dispatcher, active = true, enabled = true }
      for key, value in pairs(opts) do binding[key] = value end
      bindings[#bindings + 1] = binding
      local handle = setmetatable({
        is_enabled = function()
          assert(binding.active, "Hyprland 0.56.2 crashes when an expired handle is queried")
          return binding.enabled
        end,
        set_enabled = function(_, enabled)
          assert(binding.active, "an expired handle must not be modified")
          binding.enabled = enabled
        end,
        unbind = function() error("per-handle unbind is key-wide on Hyprland 0.56.2") end,
      }, {
        __tostring = function()
          return binding.active and "HL.Keybind(mock)" or "HL.Keybind(expired)"
        end,
      })
      binding.handle = handle
      return handle
    end,
    unbind = function(keys)
      for _, binding in ipairs(bindings) do
        if binding.keys:gsub("%s", ""):lower() == keys:gsub("%s", ""):lower() then
          binding.active = false
        end
      end
    end,
  }
  dofile(root .. "/default/hypr/helpers.lua")
end

local function active()
  local result = {}
  for _, binding in ipairs(bindings) do
    if binding.active then result[#result + 1] = binding end
  end
  return result
end

reset()
hl.bind("SUPER + F12", hl.dsp.exec_cmd("old"), { description = "raw" })
o.rebind("SUPER + F12", "replacement", "new")
assert(#active() == 1 and active()[1].description == "replacement",
  "o.rebind replaces a direct hl.bind call")

reset()
o.bind("F9", "press", "start")
o.bind("F9", "release", "stop", { release = true })
hl.unbind("F9")
o.bind("F9", "custom release", "custom", { release = true })
assert(#active() == 1 and active()[1].description == "custom release",
  "an explicit hl.unbind leaves no event behind to resurrect")

reset()
o.bind("ALT + TAB", "cycle", { native = "cycle" })
o.bind("ALT + TAB", "raise", { native = "raise" }, { append = true })
o.bind("ALT + TAB", "release", "old", { release = true })
o.bind("ALT + TAB", "new release", "new", { release = true })
assert(#active() == 3, "a stacked press keeps both of its actions")
assert(active()[1].description == "cycle" and active()[2].description == "raise",
  "a release override preserves every stacked press action in order")
assert(active()[3].description == "new release", "the release override is the event that replaced")
o.bind("ALT + TAB", "replacement", { native = "new" })
assert(#active() == 2, "a native dispatcher override replaces the entire matching stack")
assert(active()[1].description == "new release" and active()[2].description == "replacement",
  "a native dispatcher override takes both stacked presses with it")

reset()
o.bind("F10", "press", function() end)
o.bind("F10", "long press", function() end, { long_press = true })
o.bind("F10", "release", function() end, { release = true })
o.bind("F10", "new long press", function() end, { long_press = true })
assert(#active() == 3, "press, release and long press remain independent events")
assert(active()[1].description == "press" and active()[2].description == "release",
  "a long press override leaves the press and release events alone")
assert(active()[3].description == "new long press", "a long press override replaces only itself")

reset()
o.bind("F11", "press", "press")
bindings[1].handle:set_enabled(false)
o.bind("F11", "release", "release", { release = true })
o.bind("F11", "new release", "new", { release = true })
assert(#active() == 2 and not active()[1].enabled,
  "rebuilding a surviving event preserves its disabled state")
assert(active()[2].description == "new release", "the override is the event that was rebuilt")

reset()
local options = { locked = true }
o.bind("F9", "press", "press", options)
options.release = true
o.bind("F9", "release", "release", options)
o.bind("F9", "new release", "new", { release = true })
assert(options.description == nil and options.append == nil,
  "caller options are not mutated")
assert(#active() == 2 and not active()[1].release and active()[1].locked,
  "survivors keep their original options")
assert(active()[1].description == "press", "the event that was not targeted survives")

reset()
o.bind("SUPER + SHIFT + F", "old", "old")
hl.unbind("SUPER + SHIFT + F")
hl.bind("SHIFT + SUPER + F", hl.dsp.exec_cmd("raw"), { description = "raw" })
o.rebind("SHIFT + SUPER + F", "new", "new")
assert(#active() == 1 and active()[1].description == "new",
  "o.rebind removes direct bindings even when a recorded spelling has expired")

reset()
o.bind("SUPER + code:10", "Switch to workspace 1", "old")
o.bind("SUPER + 1", "my action", "mine")
assert(#active() == 1 and active()[1].description == "my action",
  "a keysym override replaces the default bound by the same keycode")
assert(active()[1].keys == "SUPER + code:10",
  "the override is bound by that keycode, so it fires whatever the layout types")

reset()
o.bind("SUPER + 0", "my action", "mine")
assert(active()[1].keys == "SUPER + code:19", "zero binds the keycode the top row keeps it on")

reset()
o.bind("F12", "first", "first")
o.bind("F12", "second", function() end, { append = true })
assert(#active() == 2, "append stacks a callback on a command")
o.bind("F12", "third", "third")
assert(#active() == 1 and active()[1].description == "third",
  "commands and callbacks only stack when append is explicit")
LUA
pass "an override replaces the event it targets and rebuilds the rest of the chord"

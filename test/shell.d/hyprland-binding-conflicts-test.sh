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
  bind = function(keys, dispatcher, opts)
    opts = opts or {}
    local binding = {
      keys = keys,
      description = opts.description or "(no description)",
      release = opts.release == true,
      enabled = true,
    }
    table.insert(bindings, binding)
    return { set_enabled = function(_, enabled) binding.enabled = enabled end }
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
local keycode_keysyms = require("default.hypr.keyboard").keycode_keysyms("us", "")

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
  if binding.enabled then
    print(signature(binding) .. "\t" .. binding.keys .. "\t" .. binding.description)
  end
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

# A fresh home keeps the preinstalled app bindings on, and a stub Voxtype adds
# its conditional ones, so the check covers the largest set a user can get.
home="$tmpdir/home"
stub_bin="$tmpdir/bin"
mkdir -p "$home/.config/omarchy/defaults" "$stub_bin"
printf 'XKBLAYOUT=us\nXKBVARIANT=\n' > "$home/.config/omarchy/keyboard-layouts"
printf 'voxtype\n' > "$home/.config/omarchy/defaults/dictation"
# The dictation keys are bound only once the selected backend is installed.
printf '#!/bin/bash\nexit 0\n' > "$stub_bin/voxtype"
chmod +x "$stub_bin/voxtype"

bindings=$(PATH="$stub_bin:$PATH" list_bindings "$home")
[[ -n $bindings ]] || fail "default bindings load for the conflict check"

grep -Fq $'SUPER + RETURN\tTerminal' <<<"$bindings" || fail "conflict check sees the essential bindings"
grep -Fq $'SUPER + SHIFT + ALT + A\tGrok' <<<"$bindings" || fail "conflict check sees the preinstalled bindings"
grep -Fq $'ALT + SPACE\tToggle dictation' <<<"$bindings" || fail "conflict check sees the Voxtype bindings"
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
  'o.with_default_bindings(function() o.bind("SUPER + 1", "Conflict probe", "true") end)' | duplicate_signatures)
grep -Fqx "SUPER+1" <<<"$probe" ||
  fail "the conflict check catches a keysym colliding with a bound keycode"

# Modifier order is cosmetic; Hyprland binds the same chord either way.
probe=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.with_default_bindings(function() o.bind("SUPER + ALT + SHIFT + RIGHT", "Conflict probe", "true") end)' | duplicate_signatures)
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
  'o.rebind("ALT + SPACE", "Dictation on release", "voxtype record toggle", { release = true })' | \
  awk -F'\t' '$2 == "ALT + SPACE"')
[[ $rebound == $'ALT+SPACE (release)\tALT + SPACE\tDictation on release' ]] ||
  fail "rebinding replaces all bindings for a key and preserves binding options" "$rebound"
pass "rebinding replaces all bindings for a key and preserves binding options"

# A personal o.bind after Omarchy's defaults replaces a default on the same
# chord instead of stacking under it, so new defaults never hijack user keys.
personal=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("SUPER + SHIFT + T", "Teams", { launch = "teams-for-linux" })' | \
  awk -F'\t' '$1 == "SHIFT+SUPER+T"')
[[ $personal == $'SHIFT+SUPER+T\tSUPER + SHIFT + T\tTeams' ]] ||
  fail "personal o.bind replaces a default binding on the same chord" "$personal"

personal=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("SHIFT + SUPER + t", "Teams", { launch = "teams-for-linux" })' | \
  awk -F'\t' '$1 == "SHIFT+SUPER+T"')
[[ $personal == $'SHIFT+SUPER+T\tSHIFT + SUPER + t\tTeams' ]] ||
  fail "personal o.bind replaces a default regardless of modifier order or case" "$personal"

personal=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("SUPER + 1", "Custom workspace", "true")' | \
  awk -F'\t' '$1 == "SUPER+1"')
[[ $personal == $'SUPER+1\tSUPER + 1\tCustom workspace' ]] ||
  fail "personal o.bind replaces a default bound by matching keycode" "$personal"

personal=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("SUPER + SHIFT + code:61", "Custom slash", "true")' | \
  awk -F'\t' '$1 == "SHIFT+SUPER+SLASH"')
[[ $personal == $'SHIFT+SUPER+SLASH\tSUPER + SHIFT + code:61\tCustom slash' ]] ||
  fail "personal o.bind by keycode replaces a default bound by matching US keysym" "$personal"
pass "personal o.bind replaces matching default bindings instead of stacking"

stacked=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind("SUPER + SHIFT + T", "First", "true"); o.bind("SUPER + SHIFT + T", "Second", "true")' | \
  awk -F'\t' '$1 == "SHIFT+SUPER+T"')
[[ $stacked == $'SHIFT+SUPER+T\tSUPER + SHIFT + T\tFirst\nSHIFT+SUPER+T\tSUPER + SHIFT + T\tSecond' ]] ||
  fail "multiple personal o.bind calls on a formerly default chord still stack" "$stacked"

held=$(PATH="$stub_bin:$PATH" list_bindings "$home" \
  'o.bind_hold("SUPER + SHIFT + T", "Start", "true", "Stop", "true")' | \
  awk -F'\t' '$1 == "SHIFT+SUPER+T" || $1 == "SHIFT+SUPER+T (release)"')
[[ $held == $'SHIFT+SUPER+T\tSUPER + SHIFT + T\tStart\nSHIFT+SUPER+T (release)\tSUPER + SHIFT + T\tStop' ]] ||
  fail "personal o.bind_hold replaces a default and keeps both press and release" "$held"
pass "personal bindings still stack with each other after replacing a default"

# On non-US layouts, physical keycodes resolve against the active layout: on
# German, minus is on code:61 (scaling) while code:20 is ssharp (resize), so a
# personal SUPER + minus replaces code:61 and leaves code:20 intact.
de_home="$tmpdir/de-home"
mkdir -p "$de_home/.config/omarchy"
printf 'XKBLAYOUT=de\nXKBVARIANT=\n' > "$de_home/.config/omarchy/keyboard-layouts"
de_minus=$(PATH="$stub_bin:$PATH" list_bindings "$de_home" \
  'o.bind("SUPER + minus", "Custom minus", "true")' | \
  awk -F'\t' '$2 == "SUPER + code:20" || $2 == "SUPER + code:61" || $2 == "SUPER + minus"')
grep -Fq $'\tSUPER + code:20\t' <<<"$de_minus" ||
  fail "on a German layout, personal SUPER + minus keeps the default SUPER + code:20 bind" "$de_minus"
if grep -Fq $'\tSUPER + code:61\t' <<<"$de_minus"; then
  fail "on a German layout, personal SUPER + minus replaces the default SUPER + code:61 bind" "$de_minus"
fi
grep -Fq $'\tSUPER + minus\tCustom minus' <<<"$de_minus" ||
  fail "on a German layout, personal SUPER + minus is registered" "$de_minus"
pass "non-US layouts resolve physical keycodes against the active keyboard layout"

letter=$(PATH="$stub_bin:$PATH" list_bindings "$home" 'o.bind("SUPER + code:41", "Custom F", "true")' | awk -F'\t' '$1 == "SUPER+F"')
[[ $letter == $'SUPER+F\tSUPER + code:41\tCustom F' ]] || fail "letter keycodes replace named defaults" "$letter"
alias=$(PATH="$stub_bin:$PATH" list_bindings "$home" 'o.bind("WIN + F", "Custom alias", "true")' | awk -F'\t' '$2 == "SUPER + F" || $2 == "WIN + F"')
[[ $alias == $'WIN+F\tWIN + F\tCustom alias' ]] || fail "equivalent modifier names replace the same default" "$alias"
preserved=$(PATH="$stub_bin:$PATH" list_bindings "$home" 'hl.bind("SUPER + F", {}, {description = "Personal resize"}); o.bind("SUPER + F", "Custom global", "true")' | awk -F'\t' '$1 == "SUPER+F"')
[[ $preserved == *"Personal resize"* && $preserved == *"Custom global"* && $preserved != *"Fullscreen"* ]] || fail "replacing a default preserves independent personal bindings" "$preserved"
pass "physical letters, modifier aliases, and unrelated personal bindings retain their intended actions"

options_home="$tmpdir/options-home"
mkdir -p "$options_home/.config/omarchy"
printf 'XKBLAYOUT=us\nXKBOPTIONS=caps:escape\n' >"$options_home/.config/omarchy/keyboard-layouts"
remapped=$(PATH="$stub_bin:$PATH" list_bindings "$options_home" 'o.bind("SUPER + code:66", "Remapped escape", "true")' | awk -F'\t' '$2 == "SUPER + ESCAPE"')
[[ -z $remapped ]] || fail "effective XKB options replace the remapped Escape default" "$remapped"
pass "keycode overrides use the effective XKB options"

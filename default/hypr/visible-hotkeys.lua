-- Tells the shell which hotkey is being pressed, to show it in a screencast
-- (omarchy-toggle-visible-hotkeys). Only keys pressed with Super, Ctrl or Alt are ever
-- passed on, so what is typed, a password say, stays out of the picture.
local hotkeys = {}

-- Right Alt is left out: it is AltGr on many layouts, and types.
local MODIFIERS = {
  Super_L = "Super", Super_R = "Super", Control_L = "Ctrl", Control_R = "Ctrl",
  Alt_L = "Alt", Meta_L = "Alt", Shift_L = "Shift", Shift_R = "Shift",
}

-- What is on each key without Shift, per layout, out of a compiled XKB keymap.
function hotkeys.parse(keymap)
  local codes, keys = {}, {}
  for name, code in keymap:gmatch("<([^>]+)>%s*=%s*(%d+);") do
    codes[name] = tonumber(code)
  end
  for name, body in keymap:gmatch("key%s*<([^>]+)>%s*(%b{})") do
    local layouts = {}
    for symbol in body:gmatch("symbols%[%w+%]%s*=%s*%[%s*([%w_]+)") do
      layouts[#layouts + 1] = symbol
    end
    layouts[1] = layouts[1] or body:match("{%s*%[%s*([%w_]+)")
    if codes[name] then keys[codes[name]] = layouts end
  end
  return keys
end

-- The hotkey that pressing this symbol completes, if it is one.
function hotkeys.chord(symbol, held)
  if not (held.Super or held.Ctrl or held.Alt) or not symbol or MODIFIERS[symbol] or symbol:match("^Alt_") or symbol:match("^Meta_") or symbol:match("^XF86") or symbol:match("^ISO_") then
    return nil
  end
  local chord = {}
  for _, modifier in ipairs({ "Super", "Ctrl", "Alt", "Shift" }) do
    if held[modifier] then chord[#chord + 1] = modifier end
  end
  chord[#chord + 1] = symbol
  return table.concat(chord, " ")
end

local function compiled_keymap()
  local command = "xkbcli compile-keymap"
  for _, part in ipairs({ "rules", "model", "layout", "variant", "options" }) do
    local value = hl.get_config("input.kb_" .. part)
    if type(value) == "string" and value ~= "" and value:match("^[%w_:,()+-]+$") then
      command = command .. " --" .. part .. " '" .. value .. "'"
    end
  end
  local pipe = io.popen(command .. " </dev/null 2>/dev/null", "r")
  local keymap = pipe and pipe:read("a") or ""
  if pipe then pipe:close() end
  return keymap
end

function hotkeys.watch()
  local keys = hotkeys.parse(compiled_keymap())
  local modifiers, showing = {}, nil
  for code, layouts in pairs(keys) do
    modifiers[code] = MODIFIERS[layouts[1]]
    for _, symbol in ipairs(layouts) do
      if MODIFIERS[symbol] ~= modifiers[code] then modifiers[code] = nil end -- types in another layout
    end
  end

  local function symbol_on(code)
    local layouts = keys[code] or {}
    for _, device in ipairs(#layouts > 1 and hl.get_devices() or {}) do
      if device.type == "keyboard" and device.main then
        local symbol = layouts[(device.active_layout_index or 0) + 1]
        -- Hotkeys go by the Latin letter where the layout has another script, such as Cyrillic_a.
        return symbol and not symbol:find("_") and symbol or layouts[1]
      end
    end
    return layouts[1]
  end

  hl.on("input.keyboard.key", function(code, _, state)
    if state == 0 then
      if code == showing then
        showing = nil
        hl.dispatch(hl.dsp.event("omarchy-visible-hotkey"))
      end
      return
    end

    local held = {}
    for modifier_code, name in pairs(modifiers) do
      held[name] = held[name] or hl.is_key_down(modifier_code)
    end
    local chord = hotkeys.chord(symbol_on(code), held)
    if chord then
      showing = code
      hl.dispatch(hl.dsp.event("omarchy-visible-hotkey " .. chord))
    end
  end)
end

return hotkeys

-- Tells the shell which hotkey is being pressed, to show it in a screencast
-- (omarchy-toggle-visible-hotkeys). Only keys pressed with Super, Ctrl or Alt are ever
-- passed on, so what is typed, a password say, stays out of the picture.

-- Right Alt is left out: it is AltGr on many layouts, and types.
local MODIFIERS = {
  { "Super", "Super_L", "Super_R" },
  { "Ctrl", "Control_L", "Control_R" },
  { "Alt", "Alt_L", "Meta_L" },
  { "Shift", "Shift_L", "Shift_R" },
}

local KEYS = {}
for key in ([[
  a b c d e f g h i j k l m n o p q r s t u v w x y z
  F1 F2 F3 F4 F5 F6 F7 F8 F9 F10 F11 F12 Left Right Up Down Home End Prior Next Insert Delete
  Return Escape Tab BackSpace space Print
  minus equal comma period slash backslash semicolon apostrophe grave bracketleft bracketright less plus numbersign
  colon exclam dollar asterisk parenright
  ae oslash aring adiaeresis odiaeresis udiaeresis ssharp eacute egrave agrave ugrave ccedilla ntilde
]]):gmatch("%S+") do
  KEYS[#KEYS + 1] = key
end

local function held_modifiers()
  local held = {}
  for _, modifier in ipairs(MODIFIERS) do
    if hl.is_key_down(modifier[2]) or hl.is_key_down(modifier[3]) then held[#held + 1] = modifier[1] end
  end
  return held
end

local function keys_down()
  local down = {}
  for _, key in ipairs(KEYS) do
    down[key] = hl.is_key_down(key)
  end
  return down
end

-- Hyprland counts a key as down or up once the event about it is over.
local function after_event(run)
  hl.timer(run, { timeout = 1, type = "oneshot" })
end

local showing = nil

local function show(modifiers, key, code)
  showing = { modifiers = modifiers, code = code }
  hl.dispatch(hl.dsp.event("omarchy-visible-hotkey " .. modifiers .. " " .. key))
end

hl.on("input.keyboard.key", function(code, _, state)
  local modifiers = table.concat(held_modifiers(), " ")

  if state == 0 then
    after_event(function()
      if showing and not (hl.is_key_down(showing.code) and table.concat(held_modifiers(), " ") == showing.modifiers) then
        showing = nil
        hl.dispatch(hl.dsp.event("omarchy-visible-hotkey"))
      end
    end)
  elseif modifiers ~= "" and modifiers ~= "Shift" then
    -- The number row goes by its digits on every layout, as Omarchy's hotkeys do.
    if code >= 10 and code <= 19 then return show(modifiers, tostring((code - 9) % 10), code) end

    local before = keys_down()
    after_event(function()
      for key, down in pairs(keys_down()) do
        if down and not before[key] then return show(modifiers, key, code) end
      end
    end)
  end
end)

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
  a b c d e f g h i j k l m n o p q r s t u v w x y z 0 1 2 3 4 5 6 7 8 9
  F1 F2 F3 F4 F5 F6 F7 F8 F9 F10 F11 F12 Left Right Up Down Home End Prior Next Insert Delete
  Return Escape Tab BackSpace space Print
  minus equal comma period slash backslash semicolon apostrophe grave bracketleft bracketright less plus numbersign
  ae oslash aring adiaeresis odiaeresis udiaeresis ssharp eacute egrave agrave ccedilla ntilde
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

local showing = false

hl.on("input.keyboard.key", function(_, _, state)
  if state == 0 then
    if showing then hl.dispatch(hl.dsp.event("omarchy-visible-hotkey")) end
    showing = false
    return
  end

  local chord = held_modifiers()
  if not chord[1] or chord[1] == "Shift" then return end

  -- Hyprland counts the key as down, and knows it by name, once this event is over.
  local before = keys_down()
  hl.timer(function()
    for key, down in pairs(keys_down()) do
      if down and not before[key] then
        chord[#chord + 1] = key
        showing = true
        hl.dispatch(hl.dsp.event("omarchy-visible-hotkey " .. table.concat(chord, " ")))
        return
      end
    end
  end, { timeout = 1, type = "oneshot" })
end)

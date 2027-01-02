-- Send with explicit mods to the focused surface by omitting the window target,
-- so universal clipboard shortcuts reach both normal windows and focused
-- layer-shell surfaces such as Omarchy panels. A virtual keyboard (wtype) won't
-- do: the physically held SUPER merges into the injected chord at the seat.
-- The down/up split works around Hyprland send_shortcut sometimes leaving
-- synthetic key state stuck/repeating.
-- https://github.com/hyprwm/Hyprland/discussions/14099
local function send_shortcut_once(mods, key)
  return function()
    hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "down" }))

    hl.timer(function()
      hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "up" }))
    end, { timeout = 50, type = "oneshot" })
  end
end

-- Lean on the terminal tag from default/hypr/apps/terminals.lua so there's one
-- definition of what counts as a terminal. Dynamic tags carry a trailing "*".
local function active_window_is_terminal()
  local window = hl.get_active_window()
  if not window then
    return false
  end

  for _, tag in ipairs(window.tags or {}) do
    if tag:gsub("%*$", "") == "terminal" then
      return true
    end
  end

  return false
end

local function universal_clipboard_shortcut(default_mods, default_key, terminal_mods, terminal_key)
  return function()
    local window = hl.get_active_window()
    if active_window_is_terminal() then
      send_shortcut_once(terminal_mods, terminal_key)()
    elseif default_key == "V" and window and window.class == "chatgpt" then
      -- Codex's embedded terminal and composer both accept Shift+Insert.
      send_shortcut_once("SHIFT", "Insert")()
    else
      send_shortcut_once(default_mods, default_key)()
    end
  end
end

-- Focuses a window for a shortcut meant for it, which goes nowhere else: with
-- the window gone, or without the focus, nothing is sent.
o.in_window = function(address, send)
  local function focused()
    local window = hl.get_active_window()
    return window ~= nil and window.address == address
  end

  return function()
    if not focused() and hl.get_window("address:" .. address) then
      hl.dispatch(hl.dsp.focus({ window = "address:" .. address }))
    end
    if focused() then
      send()
    end
  end
end

-- The menu bar's undo, cut and select all. A terminal has none of them, and
-- would suspend the program in it for Ctrl+Z.
o.send_app_shortcut = function(mods, key)
  return function()
    if not active_window_is_terminal() then
      send_shortcut_once(mods, key)()
    end
  end
end

-- Scripts and the menu bar copy and paste the same way, with
-- `hyprctl dispatch 'o.universal_copy'` and 'o.universal_paste'.
o.universal_copy = universal_clipboard_shortcut("CTRL", "C", "CTRL SHIFT", "C")
o.universal_paste = universal_clipboard_shortcut("CTRL", "V", "CTRL SHIFT", "V")

if _G.omarchy_default_bindings ~= false then
  o.bind("SUPER + A", "Select all", send_shortcut_once("CTRL", "A"))
  o.bind("SUPER + C", "Universal copy", o.universal_copy)
  o.bind("SUPER + V", "Universal paste", o.universal_paste)
  o.bind("SUPER + X", "Universal cut", send_shortcut_once("CTRL", "X"))
  o.bind("SUPER + CTRL + V", "Clipboard manager", { panel = "omarchy.clipboard" })
end

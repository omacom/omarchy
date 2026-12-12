-- The Windows VM's RDP client forwards Super before Hyprland takes the chord,
-- so Win can stay held in Windows. Release it there first.
local function active_window_is_rdp()
  local window = hl.get_active_window()
  return window ~= nil and (window.class or ""):lower():find("freerdp", 1, true) ~= nil
end

local function release_super_in_rdp()
  if not active_window_is_rdp() then
    return
  end

  -- Tap Ctrl first so Windows doesn't open Start.
  hl.dispatch(hl.dsp.send_key_state({ mods = "", key = "Control_L", state = "down" }))
  hl.dispatch(hl.dsp.send_key_state({ mods = "", key = "Control_L", state = "up" }))
  for _, key in ipairs({ "Super_L", "Super_R" }) do
    hl.dispatch(hl.dsp.send_key_state({ mods = "", key = key, state = "up" }))
  end
end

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
    if active_window_is_terminal() then
      send_shortcut_once(terminal_mods, terminal_key)()
    else
      send_shortcut_once(default_mods, default_key)()
    end
  end
end

-- In the VM, Super chords go to Windows (Win+V is its clipboard history).
local function or_win_chord_in_rdp(key, action)
  return function()
    if active_window_is_rdp() then
      send_shortcut_once("SUPER", key)()
    else
      action()
    end
  end
end

o.bind("SUPER + A", "Select all", or_win_chord_in_rdp("A", send_shortcut_once("CTRL", "A")))
o.bind("SUPER + C", "Universal copy", or_win_chord_in_rdp("C", universal_clipboard_shortcut("CTRL", "C", "CTRL SHIFT", "C")))
-- Scripts paste the same way with `hyprctl dispatch 'o.universal_paste'`.
local paste_elsewhere = universal_clipboard_shortcut("CTRL", "V", "CTRL SHIFT", "V")
o.universal_paste = function()
  if not active_window_is_rdp() then
    paste_elsewhere()
    return
  end

  -- A Ctrl modifier alone never reaches Windows.
  hl.dispatch(hl.dsp.send_key_state({ mods = "", key = "Control_L", state = "down" }))
  hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL", key = "V", state = "down" }))
  hl.timer(function()
    hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL", key = "V", state = "up" }))
    hl.dispatch(hl.dsp.send_key_state({ mods = "", key = "Control_L", state = "up" }))
  end, { timeout = 50, type = "oneshot" })
end
o.bind("SUPER + V", "Universal paste", or_win_chord_in_rdp("V", o.universal_paste))
o.bind("SUPER + X", "Universal cut", or_win_chord_in_rdp("X", send_shortcut_once("CTRL", "X")))
o.clipboard_manager = function()
  release_super_in_rdp()
  hl.dispatch(hl.dsp.global("omarchy:panel.omarchy.clipboard"))
end
o.bind_expressions[o.clipboard_manager] = "o.clipboard_manager"
o.bind("SUPER + CTRL + V", "Clipboard manager", o.clipboard_manager)

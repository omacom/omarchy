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

local function universal_clipboard_shortcut(default_mods, default_key, terminal_mods, terminal_key, embedded_mods, embedded_key)
  return function()
    local window = hl.get_active_window()
    if window and o.has_tag(window, "terminal") then
      send_shortcut_once(terminal_mods, terminal_key)()
    elseif window and o.has_tag(window, "embedded-terminal") then
      send_shortcut_once(embedded_mods, embedded_key)()
    else
      send_shortcut_once(default_mods, default_key)()
    end
  end
end

o.bind("SUPER + A", "Select all", send_shortcut_once("CTRL", "A"))
o.bind("SUPER + C", "Universal copy", universal_clipboard_shortcut("CTRL", "C", "CTRL SHIFT", "C", "CTRL", "Insert"))
-- Scripts paste the same way with `hyprctl dispatch 'o.universal_paste'`.
o.universal_paste = universal_clipboard_shortcut("CTRL", "V", "CTRL SHIFT", "V", "SHIFT", "Insert")
o.bind("SUPER + V", "Universal paste", o.universal_paste)
o.bind("SUPER + X", "Universal cut", send_shortcut_once("CTRL", "X"))
o.bind("SUPER + CTRL + V", "Clipboard manager", { panel = "omarchy.clipboard" })

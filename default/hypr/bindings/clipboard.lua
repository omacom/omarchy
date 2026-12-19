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

local paths = require("default.hypr.paths")
local cursor_clipboard_marker = paths.state_home .. "/omarchy/cursor-clipboard"
local cursor_profiles = paths.config_home .. "/Cursor/User/profiles"
local cursor_keybindings_valid = require("default.hypr.cursor-clipboard").validator(
  paths.config_home .. "/Cursor/User/keybindings.json",
  paths.omarchy_path .. "/default/cursor/clipboard-keybindings.json"
)

local function cursor_clipboard_enabled(window)
  local marker = io.open(cursor_clipboard_marker, "r")
  if marker then
    marker:close()
  else
    return false
  end

  -- Hyprland cannot identify the Profile selected inside Cursor.
  local profiles = io.open(cursor_profiles, "r")
  if profiles then
    profiles:close()
    return false
  end

  -- Explicit Profiles and user data directories can have their own keybindings.
  local process = window.pid and io.open("/proc/" .. window.pid .. "/cmdline", "rb")
  if not process then
    return false
  end

  local command_line = process:read("*a")
  process:close()
  if not command_line or command_line == "" then return false end
  for arg in command_line:gmatch("[^%z]+") do
    local flag = arg:match("^[^=]+")
    if flag == "--profile" or flag == "--user-data-dir" then
      return false
    end
  end
  return cursor_keybindings_valid()
end

local function universal_clipboard_shortcut(key, cursor_mods)
  local app = send_shortcut_once("CTRL", key)
  local terminal = send_shortcut_once("CTRL SHIFT", key)
  local cursor = send_shortcut_once(cursor_mods, "Insert")

  return function()
    local window = hl.get_active_window()
    if window and o.has_tag(window, "terminal") then
      terminal()
    elseif window and window.class == "cursor" and cursor_clipboard_enabled(window) then
      cursor()
    else
      app()
    end
  end
end

o.bind("SUPER + A", "Select all", send_shortcut_once("CTRL", "A"))
o.bind("SUPER + C", "Universal copy", universal_clipboard_shortcut("C", "CTRL"))
-- Scripts paste the same way with `hyprctl dispatch 'o.universal_paste'`.
o.universal_paste = universal_clipboard_shortcut("V", "SHIFT")
o.bind("SUPER + V", "Universal paste", o.universal_paste)
o.bind("SUPER + X", "Universal cut", send_shortcut_once("CTRL", "X"))
o.bind("SUPER + CTRL + V", "Clipboard manager", { panel = "omarchy.clipboard" })

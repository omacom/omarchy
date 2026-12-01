-- Forward Alt+Tab, Super, and other compositor shortcuts to VMs and remote
-- desktop sessions by switching to a submap whose only binding is the escape
-- chord. Windows tagged +passthrough (such as the built-in Windows VM) enter
-- passthrough automatically on focus; any window can toggle it manually with
-- Super + Ctrl + Escape.

local SUBMAP = "passthrough"
local CHORD = "SUPER + CTRL + ESCAPE"

local released_window = nil
local manual_window = nil

local function is_passthrough_window(window)
  return window ~= nil and o.has_tag(window, "passthrough")
end

local function current_submap()
  return hl.get_current_submap() or ""
end

local function notify(state)
  hl.exec_cmd("omarchy-hyprland-keyboard-passthrough notify " .. state)
end

local function enter_passthrough(manual)
  local active = hl.get_active_window()
  released_window = nil
  manual_window = manual and (active and active.address or true) or nil

  if current_submap() ~= "" then
    return
  end

  hl.dispatch(hl.dsp.submap(SUBMAP))
  notify("on")
end

local function exit_passthrough(manual)
  local active = hl.get_active_window()
  manual_window = nil
  if manual and is_passthrough_window(active) then
    released_window = active.address
  end

  if current_submap() ~= SUBMAP then
    return
  end

  hl.dispatch(hl.dsp.submap("reset"))
  if manual then
    notify("off")
  end
end

local function follow_focus(window)
  local address = window and window.address or nil

  if released_window ~= nil and address ~= released_window then
    released_window = nil
  end

  if is_passthrough_window(window) then
    manual_window = nil
    if address ~= released_window and current_submap() == "" then
      enter_passthrough(false)
    end
    return
  end

  if manual_window ~= nil and address == manual_window then
    return
  end

  manual_window = nil
  if current_submap() == SUBMAP then
    exit_passthrough(false)
  end
end

local function toggle_passthrough()
  if current_submap() == SUBMAP then
    exit_passthrough(true)
  else
    enter_passthrough(true)
  end
end

o.passthrough = {
  enable = function()
    enter_passthrough(true)
  end,
  disable = function()
    exit_passthrough(true)
  end,
  toggle = toggle_passthrough,
}

o.bind_commands[toggle_passthrough] = "omarchy-hyprland-keyboard-passthrough toggle"
o.bind(CHORD, "Toggle keyboard passthrough", toggle_passthrough)

hl.define_submap(SUBMAP, function()
  hl.bind(CHORD, function()
    exit_passthrough(true)
  end)
end)

hl.on("window.active", follow_focus)

hl.on("window.update_rules", function(window)
  local active = hl.get_active_window()
  if active and window and active.address == window.address then
    follow_focus(window)
  end
end)

local function on_window_gone(window)
  local address = window and window.address or nil
  if released_window ~= nil and address == released_window then
    released_window = nil
  end
  if manual_window ~= nil and address == manual_window then
    manual_window = nil
  end

  local active = hl.get_active_window()
  if active == nil or active.address == address or not is_passthrough_window(active) then
    if current_submap() == SUBMAP and (manual_window == nil or active == nil or active.address ~= manual_window) then
      exit_passthrough(false)
    end
  end
end

hl.on("window.close", on_window_gone)
hl.on("window.destroy", on_window_gone)

hl.on("config.reloaded", function()
  released_window = nil
  manual_window = nil
  follow_focus(hl.get_active_window())
end)

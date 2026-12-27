-- Dictation keys are bound only once the chosen backend's own program is
-- installed (Omarchy ships every adapter), so a selected backend that was
-- removed doesn't hold Right Alt (AltGr) or Alt + Space for nothing.
-- Personal bindings.lua dictation keys use the same check. Tiny starts no
-- dictation daemon, so there it is never installed.
local paths = require("default.hypr.paths")

local function default_dictation()
  local file = io.open(paths.config_home .. "/omarchy/defaults/dictation", "r")
  if not file then
    return nil
  end

  local backend = file:read("*l")
  file:close()

  if backend and backend:match("^[a-z0-9][a-z0-9-]*$") then
    return backend
  end

  return nil
end

function o.dictation_installed()
  if o.tiny() then
    return false
  end

  local backend = default_dictation()
  return backend ~= nil and not o.cmd_missing(backend)
end

if o.dictation_installed() then
  o.bind("ALT + SPACE", "Toggle dictation", "omarchy-dictation toggle")
  local keyboard = require("default.hypr.keyboard")
  local altgr, reassigned = keyboard.right_alt_roles()
  local hold = { ignore_mods = true, long_press = altgr, non_consuming = altgr }

  local function bind(key)
    return o.bind_hold(key, "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop", hold)
  end

  local function bind_symbols()
    bind("ALT + Alt_R")
    if altgr then bind("ISO_Level3_Shift") end
  end

  -- Hyprland 0.57 can miss the Right Alt keysym while another key is held.
  if reassigned then
    bind_symbols()
    return
  end

  local press, release = bind("code:108")
  if not press then return end

  -- Personal input.lua loads later and can turn Right Alt into Compose or Super.
  -- Only replace our own pair if the user hasn't already unbound it.
  hl.on("config.reloaded", function()
    if keyboard.uses_default_keymap() then return end
    if tostring(press) == "HL.Keybind(expired)" or tostring(release) == "HL.Keybind(expired)" then return end

    press:remove()
    release:remove()
    bind_symbols()
  end)
end

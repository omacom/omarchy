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
  -- Hyprland 0.57 can miss the Right Alt keysym while another key is held.
  -- Keep keysym matching where a layout assigns Right Alt another role.
  local altgr, reassigned = require("default.hypr.keyboard").right_alt_roles()
  local keys = { reassigned and "ALT + Alt_R" or "code:108" }
  local hold = { ignore_mods = true }

  -- AltGr records only once held alone and leaves typing chords to apps.
  if altgr then
    hold.long_press, hold.non_consuming = true, true
    if reassigned then
      table.insert(keys, "ISO_Level3_Shift")
    end
  end

  for _, key in ipairs(keys) do
    o.bind_hold(key, "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop", hold)
  end
end

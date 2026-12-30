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
  local bindings = {}
  local function bind_right_alt(altgr, reassigned)
    local hold = { ignore_mods = true, long_press = altgr, non_consuming = altgr }
    local function bind(key)
      local press, release = o.bind_hold(key, "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop", hold)
      bindings[#bindings + 1] = press
      bindings[#bindings + 1] = release
    end

    -- Hyprland 0.57 can miss the keysym while another key is held.
    if reassigned then
      bind("ALT + Alt_R")
      if altgr then bind("ISO_Level3_Shift") end
    else
      bind("code:108")
    end
  end

  bind_right_alt(keyboard.right_alt_roles())
  if #bindings == 0 then return end

  -- Personal input.lua loads later. Check its map off the compositor thread,
  -- and ignore replies to a previous reload.
  hl.on("config.reloaded", function()
    if keyboard.uses_default_keymap() then return end
    for _, binding in ipairs(bindings) do
      if tostring(binding) == "HL.Keybind(expired)" then return end
    end
    for _, binding in ipairs(bindings) do binding:remove() end
    local request = math.random(1, 0x7fffffff)
    o.apply_right_alt = function(id, altgr, reassigned)
      if id ~= request then return end
      o.apply_right_alt = nil
      bind_right_alt(altgr, reassigned)
    end
    hl.exec_cmd('/usr/bin/lua -E "$OMARCHY_PATH/default/hypr/right-alt.lua" ' .. request
      .. " " .. o.shell_quote(hl.get_config("input.kb_layout"))
      .. " " .. o.shell_quote(hl.get_config("input.kb_variant"))
      .. " " .. o.shell_quote(hl.get_config("input.kb_options")))
  end)
end

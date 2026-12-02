-- Dictation keys are bound only once the chosen backend's own program is
-- installed (Omarchy ships every adapter), so a selected backend that was
-- removed doesn't hold Right Alt (AltGr) or Alt + Space for nothing.
-- Personal bindings.lua dictation keys use the same check.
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
  local backend = default_dictation()
  return backend ~= nil and not o.cmd_missing(backend)
end

-- Sample dictation-submit: one backend name per line.
-- Hyprland's config names no backend, so this file lists the ones that submit.
local function submit_supported(backend)
  local file = io.open(paths.omarchy_path .. "/default/omarchy/dictation-submit", "r")
  if not file then
    return false
  end

  for name in file:lines() do
    if name == backend then
      file:close()
      return true
    end
  end
  file:close()
  return false
end

local SEND_KEY_MAX = 64

-- Sample dictation-send: "space\n"
-- One keysym, since the hold key's own modifier is already in the mask.
local function send_chord()
  local path = paths.config_home .. "/omarchy/defaults/dictation-send"
  local file = io.open(path, "r")
  if not file then
    return nil
  end

  local line = file:read(SEND_KEY_MAX + 1)
  file:close()
  local key = line and #line <= SEND_KEY_MAX and line:gsub("\n$", ""):match("^[A-Za-z0-9][A-Za-z0-9_]*$")
  local upper = key and key:upper()
  -- Hyprland also resolves numeric keysyms, so 0xff1b would be Escape and U0020 Space under another name.
  local numeric = upper and (upper:match("^0X") or upper:match("^U%x+$"))
  if not key or numeric or upper == "ALL" or upper == "CATCHALL" or upper == "ALT_R" or upper == "ISO_LEVEL3_SHIFT"
    or upper == "ESCAPE" then
    print("Ignoring " .. path .. ": expected one keysym such as space, got " .. string.format("%q", line or ""))
    return nil
  end

  return key
end

if o.dictation_installed() then
  local space_held = false
  local left_shift = "code:50"
  local function toggle_dictation()
    -- Hyprland can match both binds. While Space is armed, only submit.
    if not space_held then
      -- A Shift tap under the held Alt stops apps focusing their menu bar on its release.
      hl.dispatch(hl.dsp.send_key_state({ mods = "ALT", key = left_shift, state = "down" }))
      hl.dispatch(hl.dsp.send_key_state({ mods = "ALT", key = left_shift, state = "up" }))
      hl.exec_cmd("omarchy-dictation toggle")
    end
  end

  -- A modifier's mask changes between its press and release. Match the keysym
  -- independently of that mask.
  local hold = { ignore_mods = true }
  local keys = { "ALT + Alt_R" }

  local send_key = send_chord()
  if send_key and submit_supported(default_dictation()) then
    local submit = "omarchy-dictation submit"
    local function send_action()
      hl.exec_cmd(submit)
    end
    -- Register before hl.bind so the keybindings menu sees the command during config scan.
    o.bind_commands[send_action] = submit
    -- Hyprland reports an unknown keysym and returns no bind.
    local send_bind = hl.bind(send_key, send_action, { description = "Submit dictation", ignore_mods = true })
    if send_bind then
      send_bind:set_enabled(false)

      local sends_with_space = send_key:upper() == "SPACE"
      hold.on_hold = function(active)
        -- Personal config can unbind the send key and expire its handle.
        if tostring(send_bind) ~= "HL.Keybind(expired)" then
          send_bind:set_enabled(active)
          space_held = sends_with_space and active
        else
          space_held = false
        end
      end
    else
      o.bind_commands[send_action] = nil
    end
  end

  o.bind_commands[toggle_dictation] = "omarchy-dictation toggle"
  o.bind("ALT + SPACE", "Toggle dictation", toggle_dictation)

  -- Where Right Alt types characters as AltGr, it records only once held alone
  -- past the repeat delay, which any other key cancels. Hyprland resolves binds
  -- against the first layout, so Right Alt is ISO_Level3_Shift when an AltGr
  -- layout leads and Alt_R when one sits behind US. The press half doesn't
  -- consume the key, or AltGr + 2 would be a partial match that swallows the 2.
  if require("default.hypr.keyboard").altgr() then
    hold.long_press, hold.non_consuming = true, true
    table.insert(keys, "ISO_Level3_Shift")
  end

  for _, key in ipairs(keys) do
    o.bind_hold(key, "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop", hold)
  end

  -- Escape always reaches the app and cancels only while omarchy-dictation marks a recording.
  -- Held Shift, Ctrl, Left Alt or Super make it another shortcut, like the System menu.
  local recording = (os.getenv("XDG_RUNTIME_DIR") or "") .. "/omarchy-dictation-recording"
  local modifiers, held = { [37] = true, [50] = true, [62] = true, [64] = true, [105] = true, [133] = true, [134] = true }, {}
  hl.on("input.keyboard.key", function(code, _, state)
    if modifiers[code] then
      held[code] = state ~= 0 or nil
    end
  end)
  local function cancel()
    local marker = next(held) == nil and io.open(recording, "r")
    if marker then
      marker:close()
      hl.exec_cmd("omarchy-dictation cancel")
    end
  end
  o.bind_commands[cancel] = "omarchy-dictation cancel"
  o.bind("Escape", "Cancel dictation", cancel, { non_consuming = true, ignore_mods = true })
end

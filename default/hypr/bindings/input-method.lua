-- Same terminal tag test as clipboard.lua.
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

local function is_ctrl_space(value)
  local control, space, count = false, false, 0
  for part in value:gmatch("[^+]+") do
    local token = part:match("^%s*(.-)%s*$"):lower()
    if token ~= "" then
      count = count + 1
      if token == "control" or token == "ctrl" then
        control = true
      elseif token == "space" then
        space = true
      end
    end
  end
  return count == 2 and control and space
end

local function read_command(command)
  local pipe = io.popen(command, "r")
  if not pipe then
    return nil
  end

  local output = pipe:read("*a")
  pipe:close()
  if not output then
    return nil
  end

  return output:match("^%s*(.-)%s*$")
end

local function fcitx_owner_environment()
  local bus_address = os.getenv("DBUS_SESSION_BUS_ADDRESS")
  if not bus_address or bus_address == "" then
    return nil
  end

  -- Ask the session bus who currently owns org.fcitx.Fcitx5 without activating
  -- it; a service drop-in can move FCITX_CONFIG_HOME outside Hyprland's env.
  local reply = read_command(
    "timeout 0.3 busctl --user --timeout=300ms call"
      .. " org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus"
      .. " GetConnectionUnixProcessID s org.fcitx.Fcitx5 2>/dev/null"
  )
  local pid = reply and reply:match("^u%s+(%d+)$")
  if not pid then
    return nil
  end

  local file = io.open("/proc/" .. pid .. "/environ", "rb")
  if not file then
    return nil
  end

  local data = file:read("*a") or ""
  file:close()
  if data == "" then
    return nil
  end

  local env = {}
  local pos = 1
  while pos <= #data do
    local nul = data:find("\0", pos, true)
    local entry = data:sub(pos, nul and (nul - 1) or #data)
    local key, value = entry:match("^([^=]+)=(.*)$")
    if key then
      env[key] = value
    end
    if not nul then
      break
    end
    pos = nul + 1
  end

  return env, pid
end

local function fcitx_config_path()
  local paths = require("default.hypr.paths")
  local owner_env, pid = fcitx_owner_environment()

  if owner_env then
    local home = (owner_env.HOME and owner_env.HOME ~= "") and owner_env.HOME or paths.home
    local fcitx_home = owner_env.FCITX_CONFIG_HOME
    if fcitx_home and fcitx_home ~= "" then
      if fcitx_home:sub(1, 1) ~= "/" then
        local cwd = read_command("readlink -f /proc/" .. pid .. "/cwd 2>/dev/null")
        local base = (cwd and cwd ~= "") and cwd or home
        fcitx_home = base:gsub("/+$", "") .. "/" .. fcitx_home
      end
      return fcitx_home:gsub("/+$", "") .. "/config"
    end

    local xdg_home = owner_env.XDG_CONFIG_HOME
    if xdg_home and xdg_home ~= "" then
      if xdg_home:sub(1, 1) ~= "/" then
        xdg_home = home:gsub("/+$", "") .. "/" .. xdg_home
      end
      return xdg_home:gsub("/+$", "") .. "/fcitx5/config"
    end

    return home:gsub("/+$", "") .. "/.config/fcitx5/config"
  end

  local fcitx_home = os.getenv("FCITX_CONFIG_HOME")
  if fcitx_home and fcitx_home ~= "" then
    return fcitx_home:gsub("/+$", "") .. "/config"
  end

  return paths.config_home .. "/fcitx5/config"
end

local function is_in_group(path, group)
  return path == group or path:sub(1, #group + 1) == group .. "/"
end

-- Skip deactivating Fcitx when Fcitx itself binds Ctrl+Space to a hotkey;
-- otherwise the non-consuming keypress reaches Fcitx right after
-- `fcitx5-remote -c` and immediately triggers Fcitx's own action.
local function fcitx_triggers_on_ctrl_space()
  local file = io.open(fcitx_config_path(), "r")
  if not file then
    -- Without a config file, a running Fcitx5 loads an empty RawConfig and
    -- falls back to its built-in Control+space TriggerKeys default.
    return true
  end

  local section = nil
  local saw_trigger_keys = false
  local watched = {
    ["Hotkey/TriggerKeys"] = true,
    ["Hotkey/AltTriggerKeys"] = true,
    ["Hotkey/ActivateKeys"] = true,
    ["Hotkey/DeactivateKeys"] = true,
    ["Hotkey/EnumerateForwardKeys"] = true,
    ["Hotkey/EnumerateBackwardKeys"] = true,
    ["Hotkey/EnumerateGroupForwardKeys"] = true,
    ["Hotkey/EnumerateGroupBackwardKeys"] = true,
  }

  for line in file:lines() do
    local trimmed = line:match("^%s*(.-)%s*$")
    if trimmed ~= "" and trimmed:sub(1, 1) ~= "#" then
      local heading = trimmed:match("^%[([^%]]+)%]$")
      if heading then
        section = heading
        if is_in_group(section, "Hotkey/TriggerKeys") then
          saw_trigger_keys = true
        end
      else
        local key, value = trimmed:match("^([^=]+)=%s*(.-)%s*$")
        if key then
          key = key:match("^(.-)%s*$")
          if key ~= "" then
            local path = section and (section .. "/" .. key) or key
            if is_in_group(path, "Hotkey/TriggerKeys") then
              saw_trigger_keys = true
            end
            local parent = path:match("^(.*)/[^/]+$")
            if watched[path] or (parent and watched[parent]) then
              value = value:gsub("%s+#.*$", ""):gsub('^"(.*)"$', "%1"):gsub("^'(.*)'$", "%1")
              if is_ctrl_space(value) then
                file:close()
                return true
              end
            end
          end
        end
      end
    end
  end

  file:close()
  -- Without an explicit Hotkey/TriggerKeys entry, Fcitx5 falls back to its
  -- built-in default, which includes Control+space.
  return not saw_trigger_keys
end

-- Keep the desktop shortcut independent of Fcitx's custom switching keys.
-- Read the live Fcitx group so setup works without a compositor reload.
o.bind("SUPER + I", "Switch input language", "omarchy-input-method cycle")
o.bind("SUPER + SHIFT + I", "Switch input language back", "omarchy-input-method cycle back")

-- Pass the tmux/Herdr prefix through and return to direct input, so the next
-- key reaches the multiplexer instead of the engine's composition.
o.bind("CTRL + SPACE", "Direct input for the terminal prefix", function()
  if active_window_is_terminal() and not fcitx_triggers_on_ctrl_space() then
    -- Wait for the local controller reply before dispatching the next key.
    o.shell_succeeds("timeout 0.3 fcitx5-remote --check -c")
  end
end, { non_consuming = true })

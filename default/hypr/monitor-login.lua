-- This desktop's monitors, kept for the login screen.
--
-- The login screen is a Hyprland of its own, run by the greeter user, who can't
-- read how anyone set their monitors up. So the mode, position, scale and
-- transform each one runs at, whether chosen in the display panel or in
-- hypr/monitors.lua, are kept in a state file. omarchy-login-monitors hands
-- that over as a login screen starts, and default/splash/greeter.lua applies it.
--
-- One line per monitor: mode, position, scale and transform, then the monitor
-- as a rule names it, by its make, model and serial, or by its connector where
-- those are another's too. Hyprland goes by the last rule that fits, and a make,
-- model and serial also fit every longer one they begin, so the longer ones come
-- later and the connectors last.

local paths = require("default.hypr.paths")

-- In a folder that every account has, since the desktop would wait for one made
-- here. omarchy-login-monitors looks there too, and doesn't know XDG_STATE_HOME.
local STATE_FILE = paths.home .. "/.local/state/omarchy/login-monitors"

local saved = ""
local previous = io.open(STATE_FILE, "r")
if previous then
  saved = previous:read("a") or ""
  previous:close()
end

-- Whether the monitor lists its mode itself. One made up in hypr/monitors.lua
-- could leave the login screen dark.
local function offered(monitor)
  for _, mode in ipairs(monitor.available_modes) do
    if mode.width == monitor.width and mode.height == monitor.height
        and math.abs(mode.refresh_rate - monitor.refresh_rate) < 0.01 then
      return true
    end
  end

  return false
end

-- Whether the login screen's password field fits at the monitor's scale.
local function roomy(monitor)
  local width, height = monitor.width / monitor.scale, monitor.height / monitor.scale
  if monitor.transform % 2 == 1 then
    width, height = height, width
  end

  return width >= 360 and height >= 260
end

-- Whether a monitor is a physical display the login screen can find, not a
-- remote-desktop output or a nested Hyprland window. Hyprland 0.57 names the
-- backend directly. Version 0.56 leaves hardware_details nil, so fall back to
-- the connector prefix and EDID fields as monitor-workspaces.lua does.
local function physical(monitor)
  local hardware = monitor.hardware_details
  if hardware ~= nil then
    return hardware.backend == "drm"
  end
  local name = monitor.name or ""
  if name:match("^WL%-") or name:match("^X11%-") or name:match("^HEADLESS%-") then
    return false
  end
  return (monitor.description or "") ~= ""
    or (monitor.physical_width or 0) > 0
    or (monitor.physical_height or 0) > 0
end

local function save(started)
  local monitors = {}
  local described = {}

  -- Only what the login screen finds too: not an output that a remote session
  -- or a Hyprland in a window made. It also has those on that are off here.
  for _, monitor in ipairs(hl.get_monitors({ all = true })) do
    if physical(monitor) then
      local description = monitor.description or ""
      described[description] = (described[description] or 0) + 1
      -- Hyprland 0.56 leaves enabled nil and only returns enabled monitors.
      if monitor.enabled ~= false and not monitor.is_mirror then
        monitors[#monitors + 1] = monitor
      end
    end
  end

  if #monitors == 0 then
    return
  end

  local lines = {}
  local on = {}
  for _, monitor in ipairs(monitors) do
    local mode, position, scale = "", "", ""
    if offered(monitor) then
      mode = ("%dx%d@%.3f"):format(monitor.width, monitor.height, monitor.refresh_rate)
    end
    if roomy(monitor) then
      scale = ("%.6f"):format(monitor.scale)
    end
    -- At another size it could cover the monitor beside it.
    if mode ~= "" and scale ~= "" then
      position = ("%dx%d"):format(monitor.x, monitor.y)
    end

    -- Only the connector tells two monitors apart that report the same.
    local description = monitor.description or ""
    local name = monitor.name
    if description ~= "" and described[description] == 1 then
      name = "desc:" .. description
    end

    on[name] = true
    lines[#lines + 1] = { mode, position, scale, monitor.transform, name }
  end

  -- One that is unplugged or off keeps its line, without the position, which
  -- another may have by now. Not one named by its connector: whatever is plugged
  -- in there next may be another monitor.
  for line in saved:gmatch("[^\n]+") do
    local mode, scale, transform, name = line:match("^([^\t]*)\t[^\t]*\t([^\t]*)\t([^\t]*)\t(desc:.+)$")
    if name and not on[name] and (described[name:sub(6)] or 0) < 2 then
      lines[#lines + 1] = { mode, "", scale, transform, name }
    end
  end

  local function rank(name)
    return name:find("^desc:") and #name or math.huge
  end

  table.sort(lines, function(left, right)
    local a, b = left[5], right[5]
    return rank(a) < rank(b) or (rank(a) == rank(b) and a < b)
  end)

  for index, line in ipairs(lines) do
    lines[index] = table.concat(line, "\t") .. "\n"
  end
  local content = table.concat(lines)

  -- Every desktop writes its file as it starts, so that the newest is the last
  -- one used.
  if content == saved and not started then
    return
  end

  -- Renamed into place, as a login screen could be starting right now.
  local file = io.open(STATE_FILE .. ".new", "w")
  if file then
    local written = file:write(content)
    if file:close() and written and os.rename(STATE_FILE .. ".new", STATE_FILE) then
      saved = content
    end
  end
end

hl.on("hyprland.start", function()
  save(true)
end)

hl.on("monitor.layout_changed", function()
  save(false)
end)

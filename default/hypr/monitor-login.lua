-- This desktop's monitors, kept for the login screen.
--
-- The login screen is a Hyprland of its own, run by the greeter user, who can't
-- read how anyone set their monitors up. So the mode, position, scale and
-- transform each one runs at, whether chosen in the display panel or in
-- hypr/monitors.lua, are kept in a state file. omarchy-login-monitors hands
-- that over as a login screen starts, and default/splash/greeter.lua applies it.
--
-- One line per monitor: mode, position, scale and transform, then the monitor
-- as a rule names it, by its make, model and serial. Hyprland goes by the last
-- rule that fits, and a name also fits every longer one it begins, so the
-- longer names come later.

local paths = require("default.hypr.paths")

local STATE_FILE = paths.state_home .. "/omarchy/monitors/login"

local saved = ""
local previous = io.open(STATE_FILE, "r")
if previous then
  saved = previous:read("a") or ""
  previous:close()
end

-- Whether the monitor lists its mode itself. One made up in hypr/monitors.lua
-- could leave the login screen dark, so it isn't handed over, nor is the
-- position that goes with its size.
local function offered(monitor)
  for _, mode in ipairs(monitor.available_modes) do
    if mode.width == monitor.width and mode.height == monitor.height
        and math.abs(mode.refresh_rate - monitor.refresh_rate) < 0.01 then
      return true
    end
  end

  return false
end

local function save(started)
  local monitors = {}
  local described = {}

  -- Only what the login screen finds too: not an output that a remote session
  -- or a Hyprland in a window made.
  for _, monitor in ipairs(hl.get_monitors()) do
    local hardware = monitor.hardware_details
    if hardware and hardware.backend == "drm" and not monitor.is_mirror then
      monitors[#monitors + 1] = monitor
      described[monitor.description] = (described[monitor.description] or 0) + 1
    end
  end

  if #monitors == 0 then
    return
  end

  local lines = {}
  for _, monitor in ipairs(monitors) do
    local mode, position = "", ""
    if offered(monitor) then
      mode = ("%dx%d@%.3f"):format(monitor.width, monitor.height, monitor.refresh_rate)
      position = ("%dx%d"):format(monitor.x, monitor.y)
    end

    -- Only the connector tells two monitors apart that report the same.
    local name = monitor.name
    if monitor.description ~= "" and described[monitor.description] == 1 then
      name = "desc:" .. monitor.description
    end

    lines[#lines + 1] = { mode, position, ("%.6f"):format(monitor.scale), monitor.transform, name }
  end

  -- An unplugged monitor keeps its line, without the position, which another
  -- one may have by now.
  for line in saved:gmatch("[^\n]+") do
    local mode, scale, transform, description = line:match("^([^\t]*)\t[^\t]*\t([^\t]*)\t([^\t]*)\tdesc:(.+)$")
    if description and not described[description] then
      lines[#lines + 1] = { mode, "", scale, transform, "desc:" .. description }
    end
  end

  table.sort(lines, function(left, right)
    local a, b = left[5], right[5]
    return #a < #b or (#a == #b and a < b)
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

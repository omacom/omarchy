-- The login screen and the drive-unlock prompt turn and arrange the monitors
-- the way the desktop does, from a copy of each monitor's transform, position
-- and scale in /var/lib/omarchy/login/monitors (default/splash/greeter.lua
-- reads it, and the boot splash a copy on the ESP). Whenever a monitor may have
-- changed, this compares the running monitors with that copy, here where it
-- costs nothing, and only on a difference runs omarchy-hyprland-monitor-login
-- to bring both copies up to date.

local COPY = os.getenv("OMARCHY_LOGIN_MONITORS_PATH") or "/var/lib/omarchy/login/monitors"

local M = {}

-- The identities omarchy-system-login-monitors accepts; any other monitor
-- isn't carried over, so it never counts as out of date.
local function carried(identity)
  return type(identity) == "string" and #identity <= 128
    and identity:match("^[%w._()+/-][%w ._()+/-]*$") ~= nil
end

-- The copy's lines by identity, and whether the boot splash's copy is behind
-- it: omarchy-system-login-monitors adds a comment line when the ESP did not
-- take the lines, for the next run to write them again.
local function published()
  local layouts, count, retry = {}, 0, false
  local file = io.open(COPY, "r")
  if not file then
    return layouts, 0, false
  end
  for line in file:lines() do
    local transform, x, y, scale, identity = line:match("^([0-7])\t(%-?%d+)\t(%-?%d+)\t([%d.]+)\t(.+)$")
    if identity then
      local desc = identity:gsub(",", ""):gsub("^Unknown ", ""):gsub(" Unknown$", ""):gsub(" +$", "")
      layouts[desc] = { transform = tonumber(transform), x = tonumber(x), y = tonumber(y), scale = tonumber(scale) }
      count = count + 1
    elseif line:match("^#") then
      retry = true
    end
  end
  file:close()
  return layouts, count, retry
end

-- Whether a running monitor is turned or placed otherwise than the copy says,
-- or the boot splash's copy is behind it. A lone upright monitor drops its line
-- when no offline monitor stays saved; while offline peers remain, its docked
-- coordinates stay intact unless its rotation or scale changes.
function M.stale()
  local layouts, saved_count, retry = published()
  if retry then
    return true
  end
  local running = {}
  for _, monitor in ipairs(hl.get_monitors()) do
    if not monitor.is_mirror then
      running[#running + 1] = monitor
    end
  end
  for _, monitor in ipairs(running) do
    if carried(monitor.description) then
      local line = layouts[monitor.description]
      local transform = monitor.transform or 0
      if #running == 1 and transform == 0 then
        if line and (saved_count == 1 or line.transform ~= 0
            or not line.scale or math.abs(line.scale - (monitor.scale or 1)) > 0.000001) then
          return true
        end
      elseif not line or line.transform ~= transform or line.x ~= monitor.x or line.y ~= monitor.y
          or not line.scale or math.abs(line.scale - (monitor.scale or 1)) > 0.000001 then
        return true
      end
    end
  end
  return false
end

function M.sync()
  if M.stale() then
    hl.exec_cmd("omarchy-hyprland-monitor-login")
  end
end

for _, event in ipairs({ "hyprland.start", "config.reloaded", "monitor.added", "monitor.layout_changed" }) do
  hl.on(event, function()
    M.sync()
  end)
end

return M
